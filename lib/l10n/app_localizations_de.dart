// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get newGame => 'Neues Spiel';

  @override
  String get joinGame => 'Spiel beitreten';

  @override
  String get resumeGame => 'Spiel fortsetzen';

  @override
  String resumeGameCount(int count) {
    return 'Spiel fortsetzen ($count)';
  }

  @override
  String get unfinishedGames => 'Unbeendete Spiele';

  @override
  String get sharedGame => 'gemeinsames Spiel';

  @override
  String get history => 'Verlauf';

  @override
  String get settings => 'Einstellungen';

  @override
  String get saving => 'Wird gespeichert';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get delete => 'Löschen';

  @override
  String get done => 'Fertig';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get addPlayers => 'Spieler hinzufügen';

  @override
  String get addPlayer => 'Spieler hinzufügen';

  @override
  String playerNameLabel(int number) {
    return 'Name von Spieler $number';
  }

  @override
  String defaultPlayerName(int number) {
    return '< Spieler $number >';
  }

  @override
  String get next => 'Weiter';

  @override
  String get startGame => 'Spiel starten';

  @override
  String get gameLanguage => 'Spielsprache';

  @override
  String get chooseGameLanguage => 'In welcher Sprache spielt ihr?';

  @override
  String get appLanguage => 'Sprache der App';

  @override
  String get systemLanguage => 'Wie auf dem Handy';

  @override
  String get dictionary => 'Wörterbuch';

  @override
  String get dictionarySource => 'Wörterbuchquelle';

  @override
  String get chooseDictionary =>
      'Wähle das Wörterbuch, mit dem deine Wörter geprüft werden';

  @override
  String get dictionaryOnline => 'Online-Wörterbuch';

  @override
  String get dictionaryDownloaded => 'Heruntergeladenes Offline-Wörterbuch';

  @override
  String get dictionaryDownload => 'Offline-Wörterbuch herunterladen';

  @override
  String get dictionaryOff => 'Kein Wörterbuch';

  @override
  String get notSureWhich => 'Nicht sicher, welches?';

  @override
  String get learnMore => 'Mehr erfahren';

  @override
  String get rememberChoice => 'Auswahl merken';

  @override
  String get changeLater => 'Lässt sich später in den Einstellungen ändern';

  @override
  String get dictionaryInfo =>
      'Das Wörterbuch ist optional und zeigt, ob ein Wort auf der Liste steht. Heruntergeladen ist es am schnellsten und funktioniert ohne Internet. Wenn du es nicht herunterladen kannst, nutze das Online-Wörterbuch, das jedes Wort über das Internet prüft.';

  @override
  String get dictionaryUnofficial =>
      'Es ist keine offizielle Turnierliste, das letzte Wort haben also die Spieler.';

  @override
  String dictionaryCredits(String source, String license) {
    return 'Wortquelle: $source. Lizenz: $license.';
  }

  @override
  String get openSourcePage => 'Seite der Quelle öffnen';

  @override
  String get downloadTitle => 'Wörterbuch herunterladen';

  @override
  String get download => 'Herunterladen';

  @override
  String get downloading => 'Wird heruntergeladen';

  @override
  String get unpacking => 'Wird entpackt';

  @override
  String get downloadWarning =>
      'Wenn du die App schließt, beginnt der Download von vorn';

  @override
  String get downloadFailed =>
      'Das Wörterbuch konnte nicht heruntergeladen werden. Prüfe die Verbindung und den freien Speicher.';

  @override
  String get downloadSize => 'Download: ';

  @override
  String get unpackedSize => 'Entpackt: ~';

  @override
  String get requiredSpace => 'Benötigter Speicher: ~';

  @override
  String gameTitle(int id) {
    return 'Spiel #$id';
  }

  @override
  String get leaveTitle => 'Spiel unterbrechen?';

  @override
  String get leaveContent =>
      'Möchtest du das Spiel verlassen? Du kannst es später fortsetzen.';

  @override
  String get leave => 'Verlassen';

  @override
  String get keepPlaying => 'Weiterspielen!';

  @override
  String get undoTitle => 'Zug rückgängig machen';

  @override
  String get undoContent => 'Möchtest du den letzten Zug rückgängig machen?';

  @override
  String get undo => 'Rückgängig';

  @override
  String get undoMove => 'Zug zurücknehmen';

  @override
  String get pickPlayer => 'Wähle einen Spieler, um Punkte einzutragen';

  @override
  String lastMove(String move) {
    return 'Letzter Zug: $move';
  }

  @override
  String get finishGame => 'Spiel beenden';

  @override
  String get unusedTiles => 'Übrige Steine';

  @override
  String get enterUnusedTiles => 'Übrige Steine eingeben';

  @override
  String get showResults => 'Ergebnisse anzeigen';

  @override
  String get results => 'Ergebnisse';

  @override
  String get historyTitle => 'Spielverlauf';

  @override
  String get historyEmpty => 'Hier erscheinen deine Spiele!';

  @override
  String get historyError => 'Der Verlauf konnte nicht geladen werden';

  @override
  String deleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Spiele löschen?',
      one: 'Spiel löschen?',
    );
    return '$_temp0';
  }

  @override
  String get deleteContent => 'Das kann nicht rückgängig gemacht werden.';

  @override
  String points(String points) {
    return 'Punkte: $points';
  }

  @override
  String get bonusTitle => 'Bonus +50';

  @override
  String get bonusContent =>
      'Möchtest du 50 Bonuspunkte dafür eintragen, dass alle Steine in einem Zug gelegt wurden?';

  @override
  String get enterWord => 'Gib das gelegte Wort ein';

  @override
  String get tapTile => 'Tippe auf einen Stein, um eine Prämie hinzuzufügen';

  @override
  String get addWord => 'Wort eintragen';

  @override
  String get keyboard => 'Tastatur';

  @override
  String get blank => 'Blankostein';

  @override
  String multiplierTitle(String letter) {
    return 'Prämie unter dem Stein $letter';
  }

  @override
  String get multiplierNone => 'Keine Prämie';

  @override
  String get doubleLetter => 'Doppelter Buchstabenwert';

  @override
  String get tripleLetter => 'Dreifacher Buchstabenwert';

  @override
  String get doubleWord => 'Doppelter Wortwert';

  @override
  String get tripleWord => 'Dreifacher Wortwert';

  @override
  String get dictionaryLoading => 'Wörterbuch wird geladen';

  @override
  String get dictionaryChecking => 'Wort wird geprüft';

  @override
  String get dictionaryError => 'Wörterbuchfehler';

  @override
  String get wordFound => 'Im Wörterbuch';

  @override
  String get wordMissing => 'Nicht im Wörterbuch';

  @override
  String get sayWord => 'Wort sagen';

  @override
  String get speechUnavailable =>
      'Spracherkennung ist nicht verfügbar: Die Berechtigung fehlt oder das Gerät unterstützt sie nicht.';

  @override
  String get share => 'Teilen';

  @override
  String get shareTitle => 'Auf mehreren Handys spielen';

  @override
  String get shareInfo =>
      'Teile das Spiel, dann können andere mit einem Code beitreten und Wörter auf ihrem eigenen Handy eingeben. Nicht alle müssen beitreten: Die Punkte jedes Spielers lassen sich auf jedem Handy eintragen.';

  @override
  String get gameCode => 'Spielcode';

  @override
  String get copyCode => 'Code kopieren';

  @override
  String joinHint(String joinGame) {
    return 'Wähle auf dem anderen Handy „$joinGame“ und gib diesen Code ein.';
  }

  @override
  String get join => 'Beitreten';

  @override
  String get connected => 'Verbunden';

  @override
  String get connecting => 'Verbinden...';

  @override
  String get detachPhone => 'Dieses Handy trennen';

  @override
  String get sessionLost =>
      'Das gemeinsame Spiel ist abgelaufen. Du spielst nur noch auf diesem Handy weiter.';

  @override
  String get errorInvalid => 'Ungültiger Code oder ungültige Spieldaten.';

  @override
  String get errorUnknownCode => 'Es gibt kein Spiel mit diesem Code.';

  @override
  String get errorConflict =>
      'Jemand hat das Spiel inzwischen geändert. Prüfe den Punktestand und versuche es erneut.';

  @override
  String get errorFinished => 'Dieses Spiel ist bereits beendet.';

  @override
  String get errorOffline => 'Keine Verbindung zum Server.';

  @override
  String get errorServer => 'Serverfehler.';
}
