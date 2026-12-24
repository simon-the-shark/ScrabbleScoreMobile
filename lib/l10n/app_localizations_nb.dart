// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get newGame => 'Nytt spill';

  @override
  String get joinGame => 'Bli med i et spill';

  @override
  String get resumeGame => 'Fortsett spillet';

  @override
  String resumeGameCount(int count) {
    return 'Fortsett spillet ($count)';
  }

  @override
  String get unfinishedGames => 'Uferdige spill';

  @override
  String get sharedGame => 'delt spill';

  @override
  String get history => 'Historikk';

  @override
  String get settings => 'Innstillinger';

  @override
  String get saving => 'Lagrer';

  @override
  String get cancel => 'Avbryt';

  @override
  String get delete => 'Slett';

  @override
  String get done => 'Ferdig';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nei';

  @override
  String get addPlayers => 'Legg til spillere';

  @override
  String get addPlayer => 'Legg til spiller';

  @override
  String playerNameLabel(int number) {
    return 'Navn på spiller $number';
  }

  @override
  String defaultPlayerName(int number) {
    return '< Spiller $number >';
  }

  @override
  String get next => 'Neste';

  @override
  String get startGame => 'Start spillet';

  @override
  String get gameLanguage => 'Spillspråk';

  @override
  String get chooseGameLanguage => 'Hvilket språk spiller dere på?';

  @override
  String get appLanguage => 'Appspråk';

  @override
  String get systemLanguage => 'Samme som telefonen';

  @override
  String get dictionary => 'Ordbok';

  @override
  String get dictionarySource => 'Ordbokkilde';

  @override
  String get chooseDictionary => 'Velg ordboken som ordene dine sjekkes mot';

  @override
  String get dictionaryOnline => 'Ordbok på nett';

  @override
  String get dictionaryDownloaded => 'Nedlastet ordbok uten nett';

  @override
  String get dictionaryDownload => 'Last ned ordbok for bruk uten nett';

  @override
  String get dictionaryOff => 'Ingen ordbok';

  @override
  String get notSureWhich => 'Usikker på hvilken?';

  @override
  String get learnMore => 'Les mer';

  @override
  String get rememberChoice => 'Husk valget mitt';

  @override
  String get changeLater => 'Kan endres senere i innstillingene';

  @override
  String get dictionaryInfo =>
      'Ordboken er valgfri og viser om et ord står på listen. En nedlastet ordbok er raskest og fungerer uten nett. Hvis du ikke kan laste den ned, kan du bruke ordboken på nett, som sjekker hvert ord over internett.';

  @override
  String get dictionaryUnofficial =>
      'Dette er ikke en offisiell turneringsliste, så spillerne har siste ord.';

  @override
  String dictionaryCredits(String source, String license) {
    return 'Ordkilde: $source. Lisens: $license.';
  }

  @override
  String get openSourcePage => 'Åpne kildesiden';

  @override
  String get downloadTitle => 'Nedlasting av ordbok';

  @override
  String get download => 'Last ned';

  @override
  String get downloading => 'Laster ned';

  @override
  String get unpacking => 'Pakker ut';

  @override
  String get downloadWarning =>
      'Hvis du lukker appen, må nedlastingen starte på nytt';

  @override
  String get downloadFailed =>
      'Ordboken kunne ikke lastes ned. Sjekk tilkoblingen og ledig plass.';

  @override
  String get downloadSize => 'Nedlasting: ';

  @override
  String get unpackedSize => 'Etter utpakking: ~';

  @override
  String get requiredSpace => 'Nødvendig ledig plass: ~';

  @override
  String gameTitle(int id) {
    return 'Spill #$id';
  }

  @override
  String get leaveTitle => 'Avbryte spillet?';

  @override
  String get leaveContent => 'Vil du gå ut? Du kan fortsette spillet senere.';

  @override
  String get leave => 'Gå ut';

  @override
  String get keepPlaying => 'Spill videre!';

  @override
  String get undoTitle => 'Angre trekk';

  @override
  String get undoContent => 'Vil du angre det siste trekket?';

  @override
  String get undo => 'Angre';

  @override
  String get undoMove => 'Angre trekket';

  @override
  String get pickPlayer => 'Velg en spiller for å legge til poeng';

  @override
  String lastMove(String move) {
    return 'Siste trekk: $move';
  }

  @override
  String get finishGame => 'Avslutt spillet';

  @override
  String get unusedTiles => 'Ubrukte brikker';

  @override
  String get enterUnusedTiles => 'Skriv inn ubrukte brikker';

  @override
  String get showResults => 'Vis resultatene';

  @override
  String get results => 'Resultater';

  @override
  String get historyTitle => 'Spillhistorikk';

  @override
  String get historyEmpty => 'Spillene dine vises her!';

  @override
  String get historyError => 'Historikken kunne ikke lastes inn';

  @override
  String deleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slette $count spill?',
      one: 'Slette spillet?',
    );
    return '$_temp0';
  }

  @override
  String get deleteContent => 'Dette kan ikke angres.';

  @override
  String points(String points) {
    return 'Poeng: $points';
  }

  @override
  String get bonusTitle => 'Bonus +50';

  @override
  String get bonusContent =>
      'Vil du legge til 50 bonuspoeng for å ha lagt alle brikkene i én omgang?';

  @override
  String get enterWord => 'Skriv inn ordet';

  @override
  String get tapTile => 'Trykk på en brikke for å legge til bonus';

  @override
  String get addWord => 'Legg til ordet';

  @override
  String get keyboard => 'Tastatur';

  @override
  String get blank => 'Blank';

  @override
  String multiplierTitle(String letter) {
    return 'Bonus under brikken $letter';
  }

  @override
  String get multiplierNone => 'Ingen bonus';

  @override
  String get doubleLetter => 'Dobbel bokstavverdi';

  @override
  String get tripleLetter => 'Tredobbel bokstavverdi';

  @override
  String get doubleWord => 'Dobbel ordverdi';

  @override
  String get tripleWord => 'Tredobbel ordverdi';

  @override
  String get dictionaryLoading => 'Laster ordboken';

  @override
  String get dictionaryChecking => 'Sjekker ordboken';

  @override
  String get dictionaryError => 'Feil med ordboken';

  @override
  String get wordFound => 'Finnes i ordboken';

  @override
  String get wordMissing => 'Ikke i ordboken';

  @override
  String get sayWord => 'Si ordet';

  @override
  String get speechUnavailable =>
      'Talegjenkjenning er ikke tilgjengelig: Tillatelsen mangler, eller enheten støtter det ikke.';

  @override
  String get share => 'Del';

  @override
  String get shareTitle => 'Spill på flere telefoner';

  @override
  String get shareInfo =>
      'Del spillet, så kan andre bli med ved hjelp av en kode og skrive inn ord på sine egne telefoner. Ikke alle må bli med: Poengene til alle spillere kan legges inn fra hvilken som helst telefon.';

  @override
  String get gameCode => 'Spillkode';

  @override
  String get copyCode => 'Kopier koden';

  @override
  String joinHint(String joinGame) {
    return 'Velg «$joinGame» på den andre telefonen og skriv inn denne koden.';
  }

  @override
  String get join => 'Bli med';

  @override
  String get connected => 'Tilkoblet';

  @override
  String get connecting => 'Kobler til...';

  @override
  String get detachPhone => 'Koble fra denne telefonen';

  @override
  String get sessionLost =>
      'Det delte spillet er utløpt. Du spiller videre bare på denne telefonen.';

  @override
  String get errorInvalid => 'Ugyldig kode eller spilldata.';

  @override
  String get errorUnknownCode => 'Det finnes ikke noe spill med denne koden.';

  @override
  String get errorConflict =>
      'Noen har endret spillet i mellomtiden. Sjekk poengene og prøv igjen.';

  @override
  String get errorFinished => 'Dette spillet er allerede avsluttet.';

  @override
  String get errorOffline => 'Ingen forbindelse med serveren.';

  @override
  String get errorServer => 'Serverfeil.';
}
