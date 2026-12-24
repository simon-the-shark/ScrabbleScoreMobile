/// Address of the backend (see `backend/`): production in release builds, a
/// local one otherwise. Override with `--dart-define=API_URL=https://...`.
const apiUrl = String.fromEnvironment(
  'API_URL',
  defaultValue: bool.fromEnvironment('dart.vm.product')
      ? 'https://scrabble.coolshark.kowalinski.dev'
      : 'http://localhost:8787',
);
