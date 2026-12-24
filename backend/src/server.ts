import { serve } from '@hono/node-server'
import { join } from 'node:path'
import { WebSocketServer } from 'ws'
import { createApp } from './app.ts'

const port = Number(process.env.PORT ?? 8787)
const dataDir = process.env.DATA_DIR ?? 'data'
const { app, sessions } = createApp({
  dataDir,
  sessionsDb: process.env.SESSIONS_DB ?? join(dataDir, 'sessions.db'),
})

sessions.prune()
setInterval(() => sessions.prune(), 24 * 60 * 60 * 1000).unref()

const wss = new WebSocketServer({ noServer: true, maxPayload: 1024 })
const server = serve({ fetch: app.fetch, port, websocket: { server: wss } }, (info) =>
  console.log(`Listening on http://localhost:${info.port}`),
)

for (const signal of ['SIGINT', 'SIGTERM'] as const) {
  process.on(signal, () => {
    for (const client of wss.clients) client.terminate()
    server.close(() => process.exit(0))
  })
}
