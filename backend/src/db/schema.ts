import { boolean, index, integer, jsonb, pgTable, text, timestamp } from 'drizzle-orm/pg-core'
import type { Move, Player } from '../sessions.ts'

export const sessions = pgTable(
  'sessions',
  {
    code: text().primaryKey(),
    /** Grows with every change; clients drop states older than the one they have. */
    version: integer().notNull().default(1),
    finished: boolean().notNull().default(false),
    // Always read and written as a whole, together with the rest of the row.
    players: jsonb().$type<Player[]>().notNull(),
    moves: jsonb().$type<Move[]>().notNull(),
    updatedAt: timestamp({ withTimezone: true })
      .notNull()
      .defaultNow()
      .$onUpdate(() => new Date()),
  },
  (table) => [index().on(table.updatedAt)],
)
