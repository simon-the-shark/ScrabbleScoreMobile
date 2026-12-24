import { serve } from '@hono/node-server'
import assert from 'node:assert/strict'
import { randomUUID } from 'node:crypto'
import { once } from 'node:events'
import { mkdtempSync, rmSync, writeFileSync } from 'node:fs'
import type { AddressInfo } from 'node:net'
import { tmpdir } from 'node:os'
import { join } from 'node:path'
import { DatabaseSync } from 'node:sqlite'
import { after, before, test } from 'node:test'
import postgres from 'postgres'
import { WebSocket, WebSocketServer } from 'ws'
import { createApp } from '../src/app.ts'
import type { Session } from '../src/sessions.ts'

const databaseUrl = process.env.DATABASE_URL
if (!databaseUrl) throw new Error('Tests need a Postgres, set DATABASE_URL')

const dataDir = mkdtempSync(join(tmpdir(), 'scrabble-'))
let server: ReturnType<typeof serve>
let sessions: Awaited<ReturnType<typeof createApp>>['sessions']
let base: string

before(async () => {
  const db = new DatabaseSync(join(dataDir, 'sjp-20200717.db'))
  db.exec("CREATE TABLE words (word CHAR(15) NOT NULL PRIMARY KEY); INSERT INTO words VALUES ('kot'), ('żółć')")
  db.close()
  writeFileSync(join(dataDir, 'sjp-20200717.zip'), 'zip!')
  const created = await createApp({ dataDir, databaseUrl })
  sessions = created.sessions
  server = serve({
    fetch: created.app.fetch,
    port: 0,
    websocket: { server: new WebSocketServer({ noServer: true }) },
  })
  await once(server, 'listening')
  base = `http://localhost:${(server.address() as AddressInfo).port}`
})

after(async () => {
  server.close()
  await sessions.close()
  rmSync(dataDir, { recursive: true })
})

async function request(method: string, path: string, body?: unknown) {
  const response = await fetch(base + path, {
    method,
    headers: { 'content-type': 'application/json' },
    body: body === undefined ? undefined : JSON.stringify(body),
  })
  return { status: response.status, body: (await response.json()) as Session & { error?: string } }
}

const players = [{ name: 'Ala', points: 0 }, { name: 'Ola', points: 10 }]
const create = async () => (await request('POST', '/api/v1/sessions', { players })).body
const move = (player: number, points: number) => ({ id: randomUUID(), player, points, word: 'kot' })
const scores = (s: Session) => s.players.map((p) => p.points)

test('dictionary keeps the old API', async () => {
  const check = async (word: string) =>
    (await fetch(`${base}/api/v0/sjp/${encodeURIComponent(word)}`)).json()
  assert.deepEqual(await check('kot'), { approved: true })
  assert.deepEqual(await check('żółć'), { approved: true })
  assert.deepEqual(await check('qwe'), { approved: false })
  assert.deepEqual(await check("' OR '1'='1"), { approved: false })
})

test('dictionary zip is served with its length', async () => {
  const response = await fetch(`${base}/download/sjp-20200717.zip`)
  assert.equal(response.status, 200)
  assert.equal(response.headers.get('content-length'), '4')
  assert.equal(await response.text(), 'zip!')
  assert.equal((await fetch(`${base}/download/sessions.db`)).status, 404)
})

test('moves are idempotent and only the latest one can be undone', async () => {
  const { code } = await create()
  const path = `/api/v1/sessions/${code}`
  const first = move(1, 12)
  const second = move(2, 5)
  await request('POST', `${path}/moves`, first)
  await request('POST', `${path}/moves`, first)
  assert.deepEqual(scores((await request('POST', `${path}/moves`, second)).body), [12, 15])

  assert.equal((await request('DELETE', `${path}/moves/${first.id}`)).status, 409)
  await request('DELETE', `${path}/moves/${second.id}`)
  assert.deepEqual(scores((await request('DELETE', `${path}/moves/${second.id}`)).body), [12, 10])
  // codes are case-insensitive
  assert.deepEqual(scores((await request('GET', path.replace(code, code.toLowerCase()))).body), [12, 10])
})

test('finish applies adjustments once and closes the session', async () => {
  const { code } = await create()
  const path = `/api/v1/sessions/${code}`
  await request('POST', `${path}/finish`, { adjustments: [3, -3] })
  const again = await request('POST', `${path}/finish`, { adjustments: [50, 50] })
  assert.equal(again.body.finished, true)
  assert.deepEqual(scores(again.body), [3, 7])
  assert.equal((await request('POST', `${path}/moves`, move(1, 1))).status, 409)
})

test('invalid input is rejected', async () => {
  const { code } = await create()
  const post = async (path: string, body: unknown) => (await request('POST', path, body)).status
  assert.equal(await post('/api/v1/sessions', { players: players.slice(1) }), 400)
  assert.equal(await post('/api/v1/sessions', { players, moves: [move(3, 1)] }), 400)
  assert.equal(await post(`/api/v1/sessions/${code}/moves`, { ...move(1, 1), word: 'a\0' }), 400)
  assert.equal(await post(`/api/v1/sessions/${code}/moves`, move(3, 1)), 400)
  assert.equal(await post(`/api/v1/sessions/${code}/moves`, move(1, 1.5)), 400)
  assert.equal(await post(`/api/v1/sessions/${code}/finish`, { adjustments: [1, 2, 3] }), 400)
  assert.equal((await request('GET', '/api/v1/sessions/nope')).status, 400)
  assert.equal((await request('GET', '/api/v1/sessions/ZZZZZZ')).status, 404)
})

test('every connected phone gets every change', async () => {
  const { code } = await create()
  const url = `${base.replace('http', 'ws')}/api/v1/sessions/${code}/ws`
  const phones = await Promise.all(
    [1, 2].map(async () => {
      const ws = new WebSocket(url)
      const [data] = await once(ws, 'message')
      assert.equal(JSON.parse(String(data)).version, 1)
      return ws
    }),
  )
  const updates = phones.map((ws) => once(ws, 'message'))
  await request('POST', `/api/v1/sessions/${code}/moves`, move(1, 7))
  for (const [data] of await Promise.all(updates)) {
    assert.deepEqual(scores(JSON.parse(String(data))), [7, 10])
  }
  phones.forEach((ws) => ws.terminate())

  const missing = new WebSocket(url.replace(code, 'ZZZZZZ'))
  const [error] = await once(missing, 'error')
  assert.match(String(error), /404/)
})

test('simultaneous moves are all counted', async () => {
  const { code } = await create()
  const path = `/api/v1/sessions/${code}`
  await Promise.all(Array.from({ length: 20 }, () => request('POST', `${path}/moves`, move(1, 1))))
  const { body } = await request('GET', path)
  assert.deepEqual(scores(body), [20, 10])
  assert.equal(body.version, 21)
})

test('abandoned sessions are pruned', async () => {
  const { code } = await create()
  await sessions.prune()
  assert.equal((await request('GET', `/api/v1/sessions/${code}`)).status, 200)
  const sql = postgres(databaseUrl)
  await sql`UPDATE sessions SET updated_at = now() - interval '31 days' WHERE code = ${code}`
  await sql.end()
  await sessions.prune()
  assert.equal((await request('GET', `/api/v1/sessions/${code}`)).status, 404)
})
