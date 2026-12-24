import { randomInt } from 'node:crypto'
import { drizzle } from 'drizzle-orm/postgres-js'
import type { PostgresJsDatabase } from 'drizzle-orm/postgres-js'
import { migrate } from 'drizzle-orm/postgres-js/migrator'
import { eq, lt } from 'drizzle-orm'
import { join } from 'node:path'
import postgres from 'postgres'
import { z } from 'zod'
import { sessions } from './db/schema.ts'

// No 0/O, 1/I/L - codes are read out loud and retyped.
const CODE_ALPHABET = '23456789ABCDEFGHJKMNPQRSTUVWXYZ'
const CODE_LENGTH = 6
const MAX_AGE_MS = 30 * 24 * 60 * 60 * 1000

/** Without the characters jsonb cannot store. */
const text = z
  .string()
  .refine((s) => s.isWellFormed() && !s.includes('\0'), { error: 'Invalid characters' })

const points = z.int().min(-100_000).max(100_000)

export const codeSchema = z
  .string()
  .toUpperCase()
  .regex(new RegExp(`^[${CODE_ALPHABET}]{${CODE_LENGTH}}$`))

/** `id` comes from the client, so a retried request never counts twice. */
export const moveSchema = z.object({
  id: z.uuid(),
  /** 1-based, the same numbering as in the app. */
  player: z.int().min(1).max(4),
  points,
  word: text.max(50).default(''),
})

export const createSchema = z
  .object({
    /** `points` already include `moves`. */
    players: z
      .array(z.object({ name: text.trim().min(1).max(256), points }))
      .min(2)
      .max(4),
    moves: z.array(moveSchema).max(1000).default([]),
  })
  .refine((s) => s.moves.every((m) => m.player <= s.players.length), {
    error: 'Move of an unknown player',
  })

/** What unused tiles add to / take from each player, in player order. */
export const finishSchema = z.object({ adjustments: z.array(points).min(2).max(4) })

export type Move = z.infer<typeof moveSchema>
export type Player = z.infer<typeof createSchema>['players'][number]
export type Session = Omit<typeof sessions.$inferSelect, 'updatedAt'>

export class SessionError extends Error {
  readonly status: 400 | 404 | 409
  constructor(status: 400 | 404 | 409, message: string) {
    super(message)
    this.status = status
  }
}

const columns = {
  code: sessions.code,
  version: sessions.version,
  finished: sessions.finished,
  players: sessions.players,
  moves: sessions.moves,
}

/** Every change locks the session's row, so simultaneous moves queue up. */
export class SessionStore {
  readonly #client: postgres.Sql
  readonly #db: PostgresJsDatabase
  readonly #onChange: (session: Session) => void

  private constructor(client: postgres.Sql, onChange: (session: Session) => void) {
    this.#client = client
    this.#db = drizzle(client, { casing: 'snake_case' })
    this.#onChange = onChange
  }

  static async open(databaseUrl: string, onChange: (session: Session) => void) {
    const store = new SessionStore(postgres(databaseUrl, { onnotice: () => {} }), onChange)
    await migrate(store.#db, { migrationsFolder: join(import.meta.dirname, '../drizzle') })
    return store
  }

  close() {
    return this.#client.end({ timeout: 5 })
  }

  async create(input: z.infer<typeof createSchema>): Promise<Session> {
    while (true) {
      const code = Array.from(
        { length: CODE_LENGTH },
        () => CODE_ALPHABET[randomInt(CODE_ALPHABET.length)],
      ).join('')
      const [session] = await this.#db
        .insert(sessions)
        .values({ ...input, code })
        .onConflictDoNothing()
        .returning(columns)
      if (session) return session
    }
  }

  async get(code: string): Promise<Session> {
    const [session] = await this.#db.select(columns).from(sessions).where(eq(sessions.code, code))
    if (!session) throw new SessionError(404, 'Session not found')
    return session
  }

  addMove(code: string, move: Move): Promise<Session> {
    return this.#change(code, (session) => {
      if (session.moves.some((m) => m.id === move.id)) return false
      if (session.finished) throw new SessionError(409, 'Session is finished')
      const player = session.players[move.player - 1]
      if (!player) throw new SessionError(400, 'Unknown player')
      player.points += move.points
      session.moves.push(move)
      return true
    })
  }

  /** Only the latest move can be undone; undoing it twice is a no-op. */
  undoMove(code: string, id: string): Promise<Session> {
    return this.#change(code, (session) => {
      const index = session.moves.findIndex((m) => m.id === id)
      if (index === -1) return false
      if (session.finished) throw new SessionError(409, 'Session is finished')
      if (index !== session.moves.length - 1) throw new SessionError(409, 'Not the latest move')
      const move = session.moves.pop()!
      session.players[move.player - 1]!.points -= move.points
      return true
    })
  }

  /** The first finish wins, later ones just get the final state. */
  finish(code: string, adjustments: number[]): Promise<Session> {
    return this.#change(code, (session) => {
      if (session.finished) return false
      if (adjustments.length !== session.players.length) {
        throw new SessionError(400, 'One adjustment per player required')
      }
      session.players.forEach((player, i) => (player.points += adjustments[i]!))
      session.finished = true
      return true
    })
  }

  async prune() {
    await this.#db
      .delete(sessions)
      .where(lt(sessions.updatedAt, new Date(Date.now() - MAX_AGE_MS)))
  }

  /** `mutate` returns whether it has changed anything. */
  async #change(code: string, mutate: (session: Session) => boolean): Promise<Session> {
    const { session, changed } = await this.#db.transaction(async (tx) => {
      const [session] = await tx
        .select(columns)
        .from(sessions)
        .where(eq(sessions.code, code))
        .for('update')
      if (!session) throw new SessionError(404, 'Session not found')
      const changed = mutate(session)
      if (changed) {
        session.version++
        await tx.update(sessions).set(session).where(eq(sessions.code, code))
      }
      return { session, changed }
    })
    if (changed) this.#onChange(session)
    return session
  }
}
