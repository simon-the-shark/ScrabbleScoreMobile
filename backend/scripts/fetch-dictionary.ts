// Downloads the dictionary snapshot (zip for the app, unpacked db for the API).
import { createHash } from 'node:crypto'
import { existsSync, mkdirSync, renameSync, writeFileSync } from 'node:fs'
import { join } from 'node:path'
import { inflateRawSync } from 'node:zlib'
import { DICTIONARY } from '../src/dictionary.ts'

const URL = `https://media.githubusercontent.com/media/simon-the-shark/ScrabbleScoreBackend/master/dbs/${DICTIONARY}.zip`
const SHA256 = '940f0714d76ad475df1dff544cf04607a798fb51fe5c8e62df57e19b2d486af1'

const dataDir = process.env.DATA_DIR ?? 'data'
const zipPath = join(dataDir, `${DICTIONARY}.zip`)
const dbPath = join(dataDir, `${DICTIONARY}.db`)

if (existsSync(zipPath) && existsSync(dbPath)) {
  console.log('Dictionary already downloaded')
} else {
  console.log(`Downloading ${URL}`)
  const response = await fetch(URL)
  if (!response.ok) throw new Error(`Download failed: ${response.status}`)
  const zip = Buffer.from(await response.arrayBuffer())
  const hash = createHash('sha256').update(zip).digest('hex')
  if (hash !== SHA256) throw new Error(`Unexpected checksum ${hash}`)

  // The archive (pinned by the checksum) holds a single deflated file, so
  // skipping its local header is all the unzipping needed.
  const start = 30 + zip.readUInt16LE(26) + zip.readUInt16LE(28)
  const db = inflateRawSync(zip.subarray(start, start + zip.readUInt32LE(18)))

  mkdirSync(dataDir, { recursive: true })
  for (const [path, content] of [[dbPath, db], [zipPath, zip]] as const) {
    writeFileSync(`${path}.tmp`, content)
    renameSync(`${path}.tmp`, path)
  }
  console.log(`Saved ${dbPath} and ${zipPath}`)
}
