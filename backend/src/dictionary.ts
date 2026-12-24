import { existsSync } from 'node:fs'
import { join } from 'node:path'
import { DatabaseSync } from 'node:sqlite'

export const DICTIONARY = 'sjp-20200717'

export function openDictionary(dataDir: string) {
  const path = join(dataDir, `${DICTIONARY}.db`)
  if (!existsSync(path)) {
    throw new Error(`Brak słownika ${path} - uruchom najpierw "npm run dict"`)
  }
  const query = new DatabaseSync(path, { readOnly: true }).prepare(
    'SELECT 1 FROM words WHERE word = ?',
  )
  return { has: (word: string) => query.get(word) !== undefined }
}

export type Dictionary = ReturnType<typeof openDictionary>
