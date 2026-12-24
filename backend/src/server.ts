import { serve } from '@hono/node-server'
import { WebSocketServer } from 'ws'
import { createApp } from './app.ts'

const databaseUrl = process.env.DATABASE_URL
if (!databaseUrl) throw new Error('DATABASE_URL is required')

const port = Number(process.env.PORT ?? 8787)
const { app, sessions } = await createApp({
  dataDir: process.env.DATA_DIR ?? 'data',
  databaseUrl,
})

const prune = () => sessions.prune().catch(console.error)
void prune()
setInterval(prune, 24 * 60 * 60 * 1000).unref()

const wss = new WebSocketServer({ noServer: true, maxPayload: 1024 })
const server = serve({ fetch: app.fetch, port, websocket: { server: wss } }, (info) =>
  console.log(`Listening on http://localhost:${info.port}`),
)

for (const signal of ['SIGINT', 'SIGTERM'] as const) {
  process.on(signal, () => {
    for (const client of wss.clients) client.terminate()
    server.close(async () => {
      await sessions.close()
      process.exit(0)
    })
  })
}
