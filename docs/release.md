# Wydawanie apki (Android i iOS)

Identyfikator na obu platformach: `com.scrabblescore.mobile`. Team Apple: `KWQW4NSRZ4`.

Push na `master`, który podnosi `version:` w `pubspec.yaml`, uruchamia testy, a potem wysyła apkę do Google Play (testy
wewnętrzne) i TestFlight (testerzy wewnętrzni). Każdą platformę można też odpalić ręcznie: Actions → „CD - Android” /
„CD - iOS” → Run workflow. Numer builda (`+N`) musi rosnąć przy każdym wydaniu.

Buildy release łączą się z `https://scrabble.coolshark.kowalinski.dev` (`lib/config.dart`).

## 1. Android (raz)

1. Klucz uploadu; kopię trzymaj w menedżerze haseł:
   ```bash
   cd android && keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
2. `android/key.properties` (gitignorowany, tak jak klucz):
   ```
   storeFile=upload-keystore.jks
   storePassword=…
   keyAlias=upload
   keyPassword=…
   ```
3. Play Console → Create app. Pierwszy build trzeba wgrać **ręcznie** (Testing → Internal testing):
   `flutter build appbundle --release` → `build/app/outputs/bundle/release/app-release.aab`.
   Dodaj testerów i dokończ konfigurację apki: dopóki ma status „Draft”, Play odrzuca wydania z CI.
4. Konto serwisowe do wysyłki: może być to samo co w innej apce na tym samym koncie Play. Play Console → Users and
   permissions → konto serwisowe → uprawnienia do tej apki: „Release to testing tracks” i „View app information”.

Bez `key.properties` release podpisuje się kluczem debug; Play taki odrzuci.

## 2. iOS (raz)

1. developer.apple.com → Identifiers → App ID `com.scrabblescore.mobile`. Gdy identyfikator jest zajęty przez inny team,
   trzeba go zwolnić albo zmienić w `ios/Runner.xcodeproj` i `ios/fastlane/`.
2. App Store Connect → Apps → New App z tym bundle ID. W TestFlight dodaj grupę testerów wewnętrznych z automatyczną
   dystrybucją.
3. Profil w repo match. Certyfikat dystrybucyjny jest wspólny dla teamu, więc użyj istniejącego repo i jego hasła:
   ```bash
   cd ios && bundle install
   MATCH_GIT_URL=git@github.com:<ty>/<repo-match>.git bundle exec fastlane certificates
   ```

## 3. Sekrety w GitHubie

Settings → Environments → **cd**, albo z terminala: `gh secret set NAZWA --env cd` (dla plików `… < plik`).

| Sekret | Zawartość |
| --- | --- |
| `ANDROID_KEYSTORE_B64` | `base64 -i upload-keystore.jks` |
| `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD` | z kroku 1.2 |
| `PLAY_STORE_SERVICE_ACCOUNT_JSON_B64` | `base64 -i` pliku JSON konta serwisowego |
| `MATCH_GIT_URL`, `MATCH_PASSWORD` | adres SSH i hasło repo match |
| `MATCH_GIT_PRIVATE_KEY` | prywatny klucz SSH z dostępem do repo match |
| `APP_STORE_CONNECT_API_KEY_KEY_ID`, `APP_STORE_CONNECT_API_KEY_ISSUER_ID` | klucz API App Store Connect |
| `APP_STORE_CONNECT_API_KEY_P8_B64` | `base64 -i` pliku `.p8` |
| `DISCORD_WEBHOOK_URL` | opcjonalnie: powiadomienia o wydaniach i błędach |

Sekrety Apple i konto serwisowe Play mogą mieć te same wartości co w innych apkach. GitHub ich nie pokaże, trzeba je wziąć
z menedżera haseł.

## 4. Gdy zabraknie runnera

GitHub anuluje job, na który przez 15 minut nie znalazł runnera (zwykle macOS). „CD” samo go wtedy ponawia, najwyżej 11
razy (`cd_retry.yaml`). Błędy w trakcie builda i buildy odpalone ręcznie nie są ponawiane.

## 5. Opisy i zrzuty ekranu w sklepach

Leżą w `ios/fastlane/{metadata,screenshots}` i `android/fastlane/metadata`, osobno dla każdego z siedmiu języków. Po zmianie
wyglądu apki wygeneruj wszystkie obrazy od nowa (potrzebny ImageMagick; zajmuje port lokalnego backendu):

```bash
fvm flutter test tool/store_images_test.dart
```

Napisy na obrazach są w tym samym pliku. Zmiany wyślij do sklepów poleceniem
`bundle exec fastlane metadata` w `ios/` (zmienne `APP_STORE_CONNECT_API_KEY_*`) i w `android/` (plik
`service-account-key.json`). Nic nie jest przy tym zgłaszane do recenzji. Polityka prywatności: `docs/privacy.md` (polski) i
`docs/privacy.en.md` (pozostałe języki).
