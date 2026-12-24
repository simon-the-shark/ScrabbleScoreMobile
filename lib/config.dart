/// Address of the backend (see `backend/`), set at build time with
/// `--dart-define=API_URL=https://...`.
const apiUrl = String.fromEnvironment(
  'API_URL',
  defaultValue: 'http://localhost:8787',
);
