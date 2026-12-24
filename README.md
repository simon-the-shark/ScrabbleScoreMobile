# Scrabble Score Mobile
Flutter mobile application for calculating and tracking score in Polish version of Scrabble game. Remake of [my first ever python console application from 2017](https://github.com/Simon-the-Shark/Scrable-Score). Currently app supports only Polish lagunge and the polish edition of Scrabble. 

 [Zobacz opis w języku polskim](#scrabble-score-mobile-1)
 
 **Note: I am not affilated with Scrabble's publishers in any way.**
 
 ## Screenshots
 <img src="docs/1.jpg" width="250"> <img src="docs/2.jpg" width="250"> <img src="docs/3.jpg" width="250"> <img src="docs/6.jpg" width="250"> <img src="docs/4.jpg" width="250"> <img src="docs/5.jpg" width="250">
 
## Key features
* Calculates the value of a word, inluding letter and word multipliers.
* Custom scrabble keyboard
* Speech to text input
* Live scoreboard
* Saving results history
* Saving and resuming unfinished games
* Final score modification, based on unused tiles
* Custom players name (2-4)
* Moves reverting
* Online or downloadable offline dictionary which automatically check whether a word is allowed in Scrabble. (See [backend](backend))
* Optional shared games: everybody can enter words on their own phone, after joining with a 6-character code

# Scrabble Score Mobile
Aplikacja mobilna do liczenia punktów w grze Scrabble. Remake [mojej pierwszej konsolowej aplikacji z 2017 roku](https://github.com/Simon-the-Shark/Scrable-Score).
 
 **Uwaga: W żaden sposób nie jestem powiązany z wydawcami gry Scrabble**
 
## Główne funkcje
* Liczy wartość słowa, uwzględniając premie literowe i słowne.
* Dedykowana klawiatura
* Wprowadzanie słów poprzez rozpoznawanie mowy
* Żywa tablica wyników
* Zapisywanie historii wyników
* Zapisywanie i wznawianie niedokończonych gier
* Modyfikacja wyniku o niewykorzystane płytki
* Dowolne nazwy graczy (od 2 do 4)
* Cofanie ruchów
* Słownik online lub offline do pobrania, automatycznie sprawdzający dopusczalność słów (Zobacz [backend](backend))
* Opcjonalne wspólne rozgrywki: każdy może wpisywać słowa ze swojego telefonu po dołączeniu 6-znakowym kodem

## Pobieranie
Najnowsza wersja w postaci pliku .apk aplikacji na androida jest dostępna w [sekcji releases](https://github.com/Simon-the-Shark/ScrabbleScoreMobile/releases)

Możesz również samodzielnie zbudować aplikacje na ios (>=15.0). 


## Development
Flutter version is pinned in `.fvmrc` ([fvm](https://fvm.app)); the backend needs Node >= 22.18.

```sh
# backend on http://localhost:8787, needs a Postgres
export DATABASE_URL=postgres://user:password@localhost:5432/scrabble
cd backend && npm ci && npm run dict && npm run dev

# app (on Android first run: adb reverse tcp:8787 tcp:8787)
fvm flutter run

# release builds use the production backend, unless given --dart-define=API_URL=https://example.com
fvm flutter build apk

# tests; with DATABASE_URL set, shared games are tested against the real backend
fvm flutter test
cd backend && npm test
```

See [backend/README.md](backend/README.md) for the API and deployment, and [docs/release.md](docs/release.md) for releasing the app (in Polish).

## License
This project is licensed under the GNU Affero General Public License v3.0 - see the [LICENSE.md](LICENSE.md) file for details