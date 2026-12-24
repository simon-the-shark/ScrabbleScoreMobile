// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get newGame => 'Nytt spel';

  @override
  String get joinGame => 'Gå med i ett spel';

  @override
  String get resumeGame => 'Fortsätt spelet';

  @override
  String resumeGameCount(int count) {
    return 'Fortsätt spelet ($count)';
  }

  @override
  String get unfinishedGames => 'Oavslutade spel';

  @override
  String get sharedGame => 'delat spel';

  @override
  String get history => 'Historik';

  @override
  String get settings => 'Inställningar';

  @override
  String get saving => 'Sparar';

  @override
  String get cancel => 'Avbryt';

  @override
  String get delete => 'Ta bort';

  @override
  String get done => 'Klar';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nej';

  @override
  String get addPlayers => 'Lägg till spelare';

  @override
  String get addPlayer => 'Lägg till en spelare';

  @override
  String playerNameLabel(int number) {
    return 'Namn på spelare $number';
  }

  @override
  String defaultPlayerName(int number) {
    return '< Spelare $number >';
  }

  @override
  String get next => 'Nästa';

  @override
  String get startGame => 'Starta spelet';

  @override
  String get gameLanguage => 'Spelspråk';

  @override
  String get chooseGameLanguage => 'Vilket språk spelar ni på?';

  @override
  String get appLanguage => 'Appens språk';

  @override
  String get systemLanguage => 'Samma som telefonen';

  @override
  String get dictionary => 'Ordlista';

  @override
  String get dictionarySource => 'Källa för ordlistan';

  @override
  String get chooseDictionary => 'Välj ordlistan som dina ord kontrolleras mot';

  @override
  String get dictionaryOnline => 'Ordlista online';

  @override
  String get dictionaryDownloaded => 'Nedladdad ordlista offline';

  @override
  String get dictionaryDownload => 'Ladda ner ordlista för offline';

  @override
  String get dictionaryOff => 'Ingen ordlista';

  @override
  String get notSureWhich => 'Osäker på vilken?';

  @override
  String get learnMore => 'Läs mer';

  @override
  String get rememberChoice => 'Kom ihåg mitt val';

  @override
  String get changeLater => 'Kan ändras senare i inställningarna';

  @override
  String get dictionaryInfo =>
      'Ordlistan är valfri och visar om ett ord finns med. En nedladdad ordlista är snabbast och fungerar utan internet. Om du inte kan ladda ner den kan du använda ordlistan online, som kontrollerar varje ord via internet.';

  @override
  String get dictionaryUnofficial =>
      'Det är ingen officiell turneringslista, så spelarna har sista ordet.';

  @override
  String dictionaryCredits(String source, String license) {
    return 'Ordkälla: $source. Licens: $license.';
  }

  @override
  String get openSourcePage => 'Öppna källans sida';

  @override
  String get downloadTitle => 'Ladda ner ordlista';

  @override
  String get download => 'Ladda ner';

  @override
  String get downloading => 'Laddar ner';

  @override
  String get unpacking => 'Packar upp';

  @override
  String get downloadWarning =>
      'Om du stänger appen måste nedladdningen börja om';

  @override
  String get downloadFailed =>
      'Ordlistan kunde inte laddas ner. Kontrollera anslutningen och ledigt utrymme.';

  @override
  String get downloadSize => 'Att ladda ner: ';

  @override
  String get unpackedSize => 'Efter uppackning: ~';

  @override
  String get requiredSpace => 'Ledigt utrymme som krävs: ~';

  @override
  String gameTitle(int id) {
    return 'Spel #$id';
  }

  @override
  String get leaveTitle => 'Avbryta spelet?';

  @override
  String get leaveContent =>
      'Vill du lämna spelet? Du kan fortsätta det senare.';

  @override
  String get leave => 'Lämna';

  @override
  String get keepPlaying => 'Spela vidare!';

  @override
  String get undoTitle => 'Ångra drag';

  @override
  String get undoContent => 'Vill du ångra det senaste draget?';

  @override
  String get undo => 'Ångra';

  @override
  String get undoMove => 'Ångra draget';

  @override
  String get pickPlayer => 'Välj en spelare för att lägga till poäng';

  @override
  String lastMove(String move) {
    return 'Senaste drag: $move';
  }

  @override
  String get finishGame => 'Avsluta spelet';

  @override
  String get unusedTiles => 'Oanvända brickor';

  @override
  String get enterUnusedTiles => 'Ange oanvända brickor';

  @override
  String get showResults => 'Visa resultatet';

  @override
  String get results => 'Resultat';

  @override
  String get historyTitle => 'Spelhistorik';

  @override
  String get historyEmpty => 'Dina spel visas här!';

  @override
  String get historyError => 'Historiken kunde inte läsas in';

  @override
  String deleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ta bort $count spel?',
      one: 'Ta bort spelet?',
    );
    return '$_temp0';
  }

  @override
  String get deleteContent => 'Det går inte att ångra.';

  @override
  String points(String points) {
    return 'Poäng: $points';
  }

  @override
  String get bonusTitle => 'Bonus +50';

  @override
  String get bonusContent =>
      'Vill du lägga till 50 bonuspoäng för att alla brickor lades i ett drag?';

  @override
  String get enterWord => 'Skriv in ordet';

  @override
  String get tapTile => 'Tryck på en bricka för att lägga till en bonus';

  @override
  String get addWord => 'Lägg till ordet';

  @override
  String get keyboard => 'Tangentbord';

  @override
  String get blank => 'Blank';

  @override
  String multiplierTitle(String letter) {
    return 'Bonus under brickan $letter';
  }

  @override
  String get multiplierNone => 'Ingen bonus';

  @override
  String get doubleLetter => 'Dubbelt bokstavsvärde';

  @override
  String get tripleLetter => 'Tredubbelt bokstavsvärde';

  @override
  String get doubleWord => 'Dubbelt ordvärde';

  @override
  String get tripleWord => 'Tredubbelt ordvärde';

  @override
  String get dictionaryLoading => 'Laddar ordlistan';

  @override
  String get dictionaryChecking => 'Kontrollerar ordlistan';

  @override
  String get dictionaryError => 'Fel på ordlistan';

  @override
  String get wordFound => 'Finns i ordlistan';

  @override
  String get wordMissing => 'Finns inte i ordlistan';

  @override
  String get sayWord => 'Säg ordet';

  @override
  String get speechUnavailable =>
      'Taligenkänning är inte tillgänglig: behörigheten saknas eller så stöds den inte av enheten.';

  @override
  String get share => 'Dela';

  @override
  String get shareTitle => 'Spela på flera telefoner';

  @override
  String get shareInfo =>
      'Dela spelet så kan andra gå med via en kod och skriva in ord på sina egna telefoner. Alla behöver inte gå med: vilken spelares poäng som helst kan anges på vilken telefon som helst.';

  @override
  String get gameCode => 'Spelkod';

  @override
  String get copyCode => 'Kopiera koden';

  @override
  String joinHint(String joinGame) {
    return 'Välj ”$joinGame” på den andra telefonen och ange koden.';
  }

  @override
  String get join => 'Gå med';

  @override
  String get connected => 'Ansluten';

  @override
  String get connecting => 'Ansluter...';

  @override
  String get detachPhone => 'Koppla från telefonen';

  @override
  String get sessionLost =>
      'Det delade spelet har gått ut. Du spelar vidare enbart på den här telefonen.';

  @override
  String get errorInvalid => 'Ogiltig kod eller speldata.';

  @override
  String get errorUnknownCode => 'Det finns inget spel med den här koden.';

  @override
  String get errorConflict =>
      'Någon har ändrat spelet under tiden. Kontrollera poängen och försök igen.';

  @override
  String get errorFinished => 'Det här spelet är redan avslutat.';

  @override
  String get errorOffline => 'Ingen anslutning till servern.';

  @override
  String get errorServer => 'Serverfel.';
}
