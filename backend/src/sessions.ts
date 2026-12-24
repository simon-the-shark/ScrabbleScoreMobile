import { randomInt } from 'node:crypto'
import { DatabaseSync } from 'node:sqlite'
import { z } from 'zod'

// No 0/O, 1/I/L - codes are read out loud and retyped.
const CODE_ALPHABET = '23456789ABCDEFGHJKMNPQRSTUVWXYZ'
const CODE_LENGTH = 6
const MAX_AGE_MS = 30 * 24 * 60 * 60 * 1000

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
  word: z.string().max(50).default(''),
})

export const createSchema = z
  .object({
    /** `points` already include `moves`. */
    players: z
      .array(z.object({ name: z.string().trim().min(1).max(256), points }))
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
export type Session = z.infer<typeof createSchema> & {
  code: string
  /** Grows with every change; clients drop states older than the one they have. */
  version: number
  finished: boolean
}

export class SessionError extends Error {
  readonly status: 400 | 404 | 409
  constructor(status: 400 | 404 | 409, message: string) {
    super(message)
    this.status = status
  }
}

/**
 * Everything here is synchronous, so in a single Node process each
 * read-modify-write is atomic.
 */
export class SessionStore {
  readonly #db: DatabaseSync
  readonly #onChange: (session: Session) => void

  constructor(path: string, onChange: (session: Session) => void) {
    this.#onChange = onChange
    this.#db = new DatabaseSync(path)
    this.#db.exec(`
      CREATE TABLE IF NOT EXISTS sessions (
        code TEXT PRIMARY KEY,
        data TEXT NOT NULL,
        updated_at INTEGER NOT NULL
      )`)
  }

  create(input: z.infer<typeof createSchema>): Session {
    let code: string
    do {
      code = Array.from({ length: CODE_LENGTH }, () => CODE_ALPHABET[randomInt(CODE_ALPHABET.length)]).join('')
    } while (this.#find(code))
    const session: Session = { ...input, code, version: 1, finished: false }
    this.#write(session)
    return session
  }

  get(code: string): Session {
    const session = this.#find(code)
    if (!session) throw new SessionError(404, 'Session not found')
    return session
  }

  addMove(code: string, move: Move): Session {
    const session = this.get(code)
    if (session.moves.some((m) => m.id === move.id)) return session
    if (session.finished) throw new SessionError(409, 'Session is finished')
    const player = session.players[move.player - 1]
    if (!player) throw new SessionError(400, 'Unknown player')
    player.points += move.points
    session.moves.push(move)
    return this.#commit(session)
  }

  /** Only the latest move can be undone; undoing it twice is a no-op. */
  undoMove(code: string, id: string): Session {
    const session = this.get(code)
    const index = session.moves.findIndex((m) => m.id === id)
    if (index === -1) return session
    if (session.finished) throw new SessionError(409, 'Session is finished')
    if (index !== session.moves.length - 1) throw new SessionError(409, 'Not the latest move')
    const move = session.moves.pop()!
    session.players[move.player - 1]!.points -= move.points
    return this.#commit(session)
  }

  /** The first finish wins, later ones just get the final state. */
  finish(code: string, adjustments: number[]): Session {
    const session = this.get(code)
    if (session.finished) return session
    if (adjustments.length !== session.players.length) {
      throw new SessionError(400, 'One adjustment per player required')
    }
    session.players.forEach((player, i) => (player.points += adjustments[i]!))
    session.finished = true
    return this.#commit(session)
  }

  prune(now = Date.now()) {
    this.#db.prepare('DELETE FROM sessions WHERE updated_at < ?').run(now - MAX_AGE_MS)
  }

  #find(code: string): Session | undefined {
    const row = this.#db.prepare('SELECT data FROM sessions WHERE code = ?').get(code)
    return row && JSON.parse(row.data as string)
  }

  #commit(session: Session): Session {
    session.version++
    this.#write(session)
    this.#onChange(session)
    return session
  }

  #write(session: Session) {
    this.#db
      .prepare('INSERT OR REPLACE INTO sessions (code, data, updated_at) VALUES (?, ?, ?)')
      .run(session.code, JSON.stringify(session), Date.now())
  }
}
