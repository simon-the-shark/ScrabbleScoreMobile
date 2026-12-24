# ScrabbleScore backend

[Hono](https://hono.dev) on Node, with requests validated by Zod and data kept in SQLite. Replaces the old Flask [ScrabbleScoreBackend](https://github.com/simon-the-shark/ScrabbleScoreBackend), which still hosts the dictionary files fetched by `npm run dict` (a snapshot of https://sjp.pl/sl/growy/ from July 2020).

## API

| | |
|---|---|
| `GET /api/v0/sjp/:word` | `{ "approved": boolean }` |
| `GET /download/sjp-20200717.zip` | zipped SQLite dictionary |
| `POST /api/v1/sessions` | share a game: `{ players: [{ name, points }], moves? }` |
| `GET /api/v1/sessions/:code` | current state |
| `POST /api/v1/sessions/:code/moves` | `{ id: uuid, player: 1-4, points, word? }`, safe to retry with the same `id` |
| `DELETE /api/v1/sessions/:code/moves/:id` | undo the latest move |
| `POST /api/v1/sessions/:code/finish` | `{ adjustments: number[] }`, points for unused tiles |
| `GET /api/v1/sessions/:code/ws` | WebSocket sending the state on connect and after every change |

There are no accounts: whoever knows the code can edit the game. Games untouched for 30 days are deleted.

## Deployment

```sh
docker build -t scrabble-score-backend .
docker run -p 8787:8787 -v scrabble-sessions:/sessions scrabble-score-backend
```

Run a single instance, as connected phones are tracked in memory. Environment: `PORT` (8787), `DATA_DIR` (dictionary), `SESSIONS_DB`.
