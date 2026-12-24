// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get newGame => 'Nieuw spel';

  @override
  String get joinGame => 'Meedoen met spel';

  @override
  String get resumeGame => 'Spel hervatten';

  @override
  String resumeGameCount(int count) {
    return 'Spel hervatten ($count)';
  }

  @override
  String get unfinishedGames => 'Onafgemaakte spellen';

  @override
  String get sharedGame => 'gedeeld spel';

  @override
  String get history => 'Geschiedenis';

  @override
  String get settings => 'Instellingen';

  @override
  String get saving => 'Opslaan...';

  @override
  String get cancel => 'Annuleren';

  @override
  String get delete => 'Verwijderen';

  @override
  String get done => 'Klaar';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nee';

  @override
  String get addPlayers => 'Spelers toevoegen';

  @override
  String get addPlayer => 'Speler toevoegen';

  @override
  String playerNameLabel(int number) {
    return 'Naam van speler $number';
  }

  @override
  String defaultPlayerName(int number) {
    return '< Speler $number >';
  }

  @override
  String get next => 'Volgende';

  @override
  String get startGame => 'Spel starten';

  @override
  String get gameLanguage => 'Taal van het spel';

  @override
  String get chooseGameLanguage => 'In welke taal spelen jullie?';

  @override
  String get appLanguage => 'Taal van de app';

  @override
  String get systemLanguage => 'Zelfde als de telefoon';

  @override
  String get dictionary => 'Woordenboek';

  @override
  String get dictionarySource => 'Bron van het woordenboek';

  @override
  String get chooseDictionary =>
      'Kies het woordenboek waarmee je woorden worden gecontroleerd';

  @override
  String get dictionaryOnline => 'Online woordenboek';

  @override
  String get dictionaryDownloaded => 'Gedownload offline woordenboek';

  @override
  String get dictionaryDownload => 'Offline woordenboek downloaden';

  @override
  String get dictionaryOff => 'Geen woordenboek';

  @override
  String get notSureWhich => 'Weet je niet welke?';

  @override
  String get learnMore => 'Meer informatie';

  @override
  String get rememberChoice => 'Mijn keuze onthouden';

  @override
  String get changeLater => 'Je kunt dit later wijzigen in de instellingen';

  @override
  String get dictionaryInfo =>
      'Het woordenboek is optioneel en laat zien of een woord op de lijst staat. Gedownload is het het snelst en werkt het zonder internet. Kun je het niet downloaden, gebruik dan het online woordenboek, dat elk woord via internet controleert.';

  @override
  String get dictionaryUnofficial =>
      'Het is geen officiële toernooilijst, dus de spelers hebben het laatste woord.';

  @override
  String dictionaryCredits(String source, String license) {
    return 'Bron van de woorden: $source. Licentie: $license.';
  }

  @override
  String get openSourcePage => 'Bronpagina openen';

  @override
  String get downloadTitle => 'Woordenboek downloaden';

  @override
  String get download => 'Downloaden';

  @override
  String get downloading => 'Downloaden...';

  @override
  String get unpacking => 'Uitpakken...';

  @override
  String get downloadWarning =>
      'Als je de app sluit, begint het downloaden opnieuw';

  @override
  String get downloadFailed =>
      'Het woordenboek kon niet worden gedownload. Controleer je verbinding en vrije ruimte.';

  @override
  String get downloadSize => 'Te downloaden: ';

  @override
  String get unpackedSize => 'Na uitpakken: ~';

  @override
  String get requiredSpace => 'Benodigde vrije ruimte: ~';

  @override
  String gameTitle(int id) {
    return 'Spel #$id';
  }

  @override
  String get leaveTitle => 'Spel onderbreken?';

  @override
  String get leaveContent =>
      'Wil je het spel verlaten? Je kunt het later hervatten.';

  @override
  String get leave => 'Verlaten';

  @override
  String get keepPlaying => 'Verder spelen!';

  @override
  String get undoTitle => 'Zet ongedaan maken';

  @override
  String get undoContent => 'Wil je de laatste zet ongedaan maken?';

  @override
  String get undo => 'Ongedaan maken';

  @override
  String get undoMove => 'Zet ongedaan maken';

  @override
  String get pickPlayer => 'Kies een speler om punten toe te voegen';

  @override
  String lastMove(String move) {
    return 'Laatste zet: $move';
  }

  @override
  String get finishGame => 'Spel beëindigen';

  @override
  String get unusedTiles => 'Overgebleven letters';

  @override
  String get enterUnusedTiles => 'Voer overgebleven letters in';

  @override
  String get showResults => 'Resultaten bekijken';

  @override
  String get results => 'Resultaten';

  @override
  String get historyTitle => 'Gespeelde spellen';

  @override
  String get historyEmpty => 'Hier verschijnen je spellen!';

  @override
  String get historyError => 'De geschiedenis kon niet worden geladen';

  @override
  String deleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spellen verwijderen?',
      one: 'Spel verwijderen?',
    );
    return '$_temp0';
  }

  @override
  String get deleteContent => 'Dit kan niet ongedaan worden gemaakt.';

  @override
  String points(String points) {
    return 'Punten: $points';
  }

  @override
  String get bonusTitle => 'Bonus +50';

  @override
  String get bonusContent =>
      'Wil je 50 bonuspunten toevoegen voor het leggen van alle letters in één beurt?';

  @override
  String get enterWord => 'Voer het gelegde woord in';

  @override
  String get tapTile => 'Tik op een letter om een bonus toe te voegen';

  @override
  String get addWord => 'Woord toevoegen';

  @override
  String get keyboard => 'Toetsenbord';

  @override
  String get blank => 'Blanco';

  @override
  String multiplierTitle(String letter) {
    return 'Bonus onder de letter $letter';
  }

  @override
  String get multiplierNone => 'Geen bonus';

  @override
  String get doubleLetter => 'Dubbele letterwaarde';

  @override
  String get tripleLetter => 'Driedubbele letterwaarde';

  @override
  String get doubleWord => 'Dubbele woordwaarde';

  @override
  String get tripleWord => 'Driedubbele woordwaarde';

  @override
  String get dictionaryLoading => 'Woordenboek laden';

  @override
  String get dictionaryChecking => 'Woord controleren';

  @override
  String get dictionaryError => 'Fout in woordenboek';

  @override
  String get wordFound => 'In het woordenboek';

  @override
  String get wordMissing => 'Niet in het woordenboek';

  @override
  String get sayWord => 'Zeg het woord';

  @override
  String get speechUnavailable =>
      'Spraakherkenning is niet beschikbaar: de toestemming ontbreekt of dit apparaat ondersteunt het niet.';

  @override
  String get share => 'Delen';

  @override
  String get shareTitle => 'Op meerdere telefoons spelen';

  @override
  String get shareInfo =>
      'Deel het spel, dan kunnen anderen met een code meedoen en woorden invoeren op hun eigen telefoon. Niet iedereen hoeft mee te doen: de punten van elke speler kunnen op elke telefoon worden ingevoerd.';

  @override
  String get gameCode => 'Spelcode';

  @override
  String get copyCode => 'Code kopiëren';

  @override
  String joinHint(String joinGame) {
    return 'Kies op de andere telefoon ‘$joinGame’ en voer deze code in.';
  }

  @override
  String get join => 'Meedoen';

  @override
  String get connected => 'Verbonden';

  @override
  String get connecting => 'Verbinden...';

  @override
  String get detachPhone => 'Deze telefoon loskoppelen';

  @override
  String get sessionLost =>
      'Het gedeelde spel is verlopen. Je speelt alleen verder op deze telefoon.';

  @override
  String get errorInvalid => 'Ongeldige code of spelgegevens.';

  @override
  String get errorUnknownCode => 'Er is geen spel met deze code.';

  @override
  String get errorConflict =>
      'Iemand heeft het spel ondertussen gewijzigd. Controleer de scores en probeer het opnieuw.';

  @override
  String get errorFinished => 'Dit spel is al afgelopen.';

  @override
  String get errorOffline => 'Geen verbinding met de server.';

  @override
  String get errorServer => 'Serverfout.';
}
