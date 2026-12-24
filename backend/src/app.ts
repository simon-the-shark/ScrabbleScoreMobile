import { upgradeWebSocket } from '@hono/node-server'
import { serveStatic } from '@hono/node-server/serve-static'
import { zValidator } from '@hono/zod-validator'
import { Hono } from 'hono'
import type { ValidationTargets } from 'hono'
import { bodyLimit } from 'hono/body-limit'
import { HTTPException } from 'hono/http-exception'
import type { WSContext } from 'hono/ws'
import { z } from 'zod'
import { DICTIONARY, openDictionary } from './dictionary.ts'
import {
  codeSchema,
  createSchema,
  finishSchema,
  moveSchema,
  SessionError,
  SessionStore,
} from './sessions.ts'

const validate = <Target extends keyof ValidationTargets, Schema extends z.ZodType>(
  target: Target,
  schema: Schema,
) =>
  zValidator(target, schema, (result, c) => {
    if (!result.success) return c.json({ error: z.prettifyError(result.error) }, 400)
  })

const codeParam = validate('param', z.object({ code: codeSchema }))
const moveParam = validate('param', z.object({ code: codeSchema, id: z.uuid() }))

export async function createApp({ dataDir, databaseUrl }: { dataDir: string; databaseUrl: string }) {
  const dictionary = openDictionary(dataDir)
  const sockets = new Map<string, Set<WSContext>>()
  const sessions = await SessionStore.open(databaseUrl, (session) => {
    const message = JSON.stringify(session)
    for (const ws of sockets.get(session.code) ?? []) ws.send(message)
  })

  const app = new Hono()

  app.notFound((c) => c.json({ error: 'Not found' }, 404))
  app.onError((error, c) => {
    if (error instanceof SessionError) return c.json({ error: error.message }, error.status)
    if (error instanceof HTTPException) return c.json({ error: error.message }, error.status)
    console.error(error)
    return c.json({ error: 'Internal server error' }, 500)
  })

  // Same contract as the old Flask backend.
  app.get('/api/v0/sjp/:word', (c) =>
    c.json({ approved: dictionary.has(c.req.param('word').toLowerCase()) }),
  )
  app.get(
    `/download/${DICTIONARY}.zip`,
    serveStatic({ root: dataDir, rewriteRequestPath: () => `${DICTIONARY}.zip` }),
  )

  // Shared games. Knowing the code is all it takes to take part.
  const api = new Hono()
    .use(bodyLimit({ maxSize: 256 * 1024 }))
    .post('/', validate('json', createSchema), async (c) =>
      c.json(await sessions.create(c.req.valid('json')), 201),
    )
    .get('/:code', codeParam, async (c) => c.json(await sessions.get(c.req.valid('param').code)))
    .post('/:code/moves', codeParam, validate('json', moveSchema), async (c) =>
      c.json(await sessions.addMove(c.req.valid('param').code, c.req.valid('json'))),
    )
    .delete('/:code/moves/:id', moveParam, async (c) => {
      const { code, id } = c.req.valid('param')
      return c.json(await sessions.undoMove(code, id))
    })
    .post('/:code/finish', codeParam, validate('json', finishSchema), async (c) =>
      c.json(await sessions.finish(c.req.valid('param').code, c.req.valid('json').adjustments)),
    )
    // Server -> client only: the full state on connect and after every change.
    .get(
      '/:code/ws',
      codeParam,
      async (c, next) => {
        await sessions.get(c.req.valid('param').code) // 404 instead of an upgrade
        await next()
      },
      upgradeWebSocket((c) => {
        const code = codeSchema.parse(c.req.param('code'))
        return {
          async onOpen(_, ws) {
            // Subscribed first, so that no change slips through while reading.
            if (!sockets.has(code)) sockets.set(code, new Set())
            sockets.get(code)!.add(ws)
            try {
              ws.send(JSON.stringify(await sessions.get(code)))
            } catch (error) {
              console.error(error)
              ws.close() // the app reconnects
            }
          },
          onClose(_, ws) {
            const group = sockets.get(code)
            group?.delete(ws)
            if (group?.size === 0) sockets.delete(code)
          },
        }
      }),
    )
  app.route('/api/v1/sessions', api)

  return { app, sessions }
}
