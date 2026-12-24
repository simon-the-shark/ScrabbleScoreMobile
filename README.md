# Scrabble Score Mobile
Flutter mobile application for calculating and tracking score in Scrabble. Remake of [my first ever python console application from 2017](https://github.com/Simon-the-Shark/Scrable-Score). Both the app and the game work in Polish, English, German, Dutch, Norwegian, Swedish and Catalan.

 [Zobacz opis w języku polskim](#scrabble-score-mobile-1)
 
 **Note: I am not affilated with Scrabble's publishers in any way.**
 
 ## Screenshots
 <img src="ios/fastlane/screenshots/en-US/iphone-1-scores.png" width="180"> <img src="ios/fastlane/screenshots/en-US/iphone-2-word.png" width="180"> <img src="ios/fastlane/screenshots/en-US/iphone-3-bonus.png" width="180"> <img src="ios/fastlane/screenshots/en-US/iphone-4-share.png" width="180"> <img src="ios/fastlane/screenshots/en-US/iphone-5-results.png" width="180">
 
## Key features
* Calculates the value of a word, inluding letter and word multipliers.
* Seven languages, each with its own letters, points, keyboard and dictionary
* Custom scrabble keyboard
* Speech to text input
* Live scoreboard
* Saving results history
* Saving and resuming unfinished games
* Final score modification, based on unused tiles
* Custom players name (2-4)
* Moves reverting
* Online or downloadable offline dictionary which automatically checks whether a word is on the list (not an official one). (See [backend](https://github.com/simon-the-shark/ScrabbleScoreBackend))
* Optional shared games: everybody can enter words on their own phone, after joining with a 6-character code

# Scrabble Score Mobile
Aplikacja mobilna do liczenia punktów w grze Scrabble. Remake [mojej pierwszej konsolowej aplikacji z 2017 roku](https://github.com/Simon-the-Shark/Scrable-Score).
 
 **Uwaga: W żaden sposób nie jestem powiązany z wydawcami gry Scrabble**
 
## Główne funkcje
* Liczy wartość słowa, uwzględniając premie literowe i słowne.
* Siedem języków (polski, angielski, niemiecki, niderlandzki, norweski, szwedzki, kataloński), każdy z własnymi literami, punktacją, klawiaturą i słownikiem
* Dedykowana klawiatura
* Wprowadzanie słów poprzez rozpoznawanie mowy
* Żywa tablica wyników
* Zapisywanie historii wyników
* Zapisywanie i wznawianie niedokończonych gier
* Modyfikacja wyniku o niewykorzystane płytki
* Dowolne nazwy graczy (od 2 do 4)
* Cofanie ruchów
* Słownik online lub offline do pobrania, automatycznie sprawdzający, czy słowo jest na liście (nieoficjalnej) (Zobacz [backend](https://github.com/simon-the-shark/ScrabbleScoreBackend))
* Opcjonalne wspólne rozgrywki: każdy może wpisywać słowa ze swojego telefonu po dołączeniu 6-znakowym kodem

## Pobieranie
Najnowsza wersja w postaci pliku .apk aplikacji na androida jest dostępna w [sekcji releases](https://github.com/Simon-the-Shark/ScrabbleScoreMobile/releases)

Możesz również samodzielnie zbudować aplikacje na ios (>=15.0). 


## Development
Flutter version is pinned in `.fvmrc` ([fvm](https://fvm.app)). The backend lives in [its own repository](https://github.com/simon-the-shark/ScrabbleScoreBackend).

```sh
# debug builds use a backend on http://localhost:8787 (on Android run first: adb reverse tcp:8787 tcp:8787)
fvm flutter run

# release builds use the production backend; --dart-define=API_URL=https://example.com changes it in any build
fvm flutter build apk

fvm flutter test
```

Texts are in `lib/l10n/*.arb`, and everything else about a language (letters, points, keyboard, dictionary) is in [lib/models/language.dart](lib/models/language.dart), which also says how to add another one.

Tests of shared games need Node, a Postgres and the backend cloned into `backend/` (gitignored); otherwise they are skipped:

```sh
git clone -b update https://github.com/simon-the-shark/ScrabbleScoreBackend backend && npm ci --prefix backend
DATABASE_URL=postgres://user:password@localhost:5432/scrabble fvm flutter test
```

See [docs/release.md](docs/release.md) for releasing the app (in Polish).

## License
This project is licensed under the GNU Affero General Public License v3.0 - see the [LICENSE.md](LICENSE.md) file for details