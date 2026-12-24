// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get newGame => 'Partida nova';

  @override
  String get joinGame => 'Uneix-te a una partida';

  @override
  String get resumeGame => 'Reprèn la partida';

  @override
  String resumeGameCount(int count) {
    return 'Reprèn la partida ($count)';
  }

  @override
  String get unfinishedGames => 'Partides inacabades';

  @override
  String get sharedGame => 'partida compartida';

  @override
  String get history => 'Historial';

  @override
  String get settings => 'Configuració';

  @override
  String get saving => 'S\'està desant';

  @override
  String get cancel => 'Cancel·la';

  @override
  String get delete => 'Suprimeix';

  @override
  String get done => 'Fet';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get addPlayers => 'Afegeix jugadors';

  @override
  String get addPlayer => 'Afegeix un jugador';

  @override
  String playerNameLabel(int number) {
    return 'Nom del jugador $number';
  }

  @override
  String defaultPlayerName(int number) {
    return '< Jugador $number >';
  }

  @override
  String get next => 'Següent';

  @override
  String get startGame => 'Comença la partida';

  @override
  String get gameLanguage => 'Llengua del joc';

  @override
  String get chooseGameLanguage => 'En quina llengua jugueu?';

  @override
  String get appLanguage => 'Llengua de l\'aplicació';

  @override
  String get systemLanguage => 'La mateixa que el telèfon';

  @override
  String get dictionary => 'Diccionari';

  @override
  String get dictionarySource => 'Origen del diccionari';

  @override
  String get chooseDictionary =>
      'Tria el diccionari per comprovar les paraules';

  @override
  String get dictionaryOnline => 'Diccionari en línia';

  @override
  String get dictionaryDownloaded => 'Diccionari fora de línia baixat';

  @override
  String get dictionaryDownload => 'Baixa un diccionari fora de línia';

  @override
  String get dictionaryOff => 'Sense diccionari';

  @override
  String get notSureWhich => 'No saps quin triar?';

  @override
  String get learnMore => 'Més informació';

  @override
  String get rememberChoice => 'Recorda la meva elecció';

  @override
  String get changeLater => 'Ho pots canviar més tard a la configuració';

  @override
  String get dictionaryInfo =>
      'El diccionari és opcional i indica si una paraula és a la llista. Si el baixes, és més ràpid i funciona sense internet. Si no el pots baixar, fes servir el diccionari en línia, que comprova cada paraula per internet.';

  @override
  String get dictionaryUnofficial =>
      'No és una llista oficial de tornejos, així que els jugadors tenen l\'última paraula.';

  @override
  String dictionaryCredits(String source, String license) {
    return 'Origen de les paraules: $source. Llicència: $license.';
  }

  @override
  String get openSourcePage => 'Obre la pàgina d\'origen';

  @override
  String get downloadTitle => 'Baixada del diccionari';

  @override
  String get download => 'Baixa';

  @override
  String get downloading => 'S\'està baixant';

  @override
  String get unpacking => 'S\'està descomprimint';

  @override
  String get downloadWarning =>
      'Si tanques l\'aplicació, la baixada haurà de tornar a començar';

  @override
  String get downloadFailed =>
      'No s\'ha pogut baixar el diccionari. Comprova la connexió i l\'espai lliure.';

  @override
  String get downloadSize => 'Per baixar: ';

  @override
  String get unpackedSize => 'Un cop descomprimit: ~';

  @override
  String get requiredSpace => 'Espai lliure necessari: ~';

  @override
  String gameTitle(int id) {
    return 'Partida #$id';
  }

  @override
  String get leaveTitle => 'Vols interrompre la partida?';

  @override
  String get leaveContent =>
      'Vols sortir? Podràs reprendre la partida més tard.';

  @override
  String get leave => 'Surt';

  @override
  String get keepPlaying => 'Continuem jugant!';

  @override
  String get undoTitle => 'Desfer una jugada';

  @override
  String get undoContent => 'Vols desfer l\'última jugada?';

  @override
  String get undo => 'Desfés';

  @override
  String get undoMove => 'Desfés la jugada';

  @override
  String get pickPlayer => 'Tria un jugador per afegir-hi punts';

  @override
  String lastMove(String move) {
    return 'Última jugada: $move';
  }

  @override
  String get finishGame => 'Acaba la partida';

  @override
  String get unusedTiles => 'Fitxes sobrants';

  @override
  String get enterUnusedTiles => 'Introdueix les fitxes sobrants';

  @override
  String get showResults => 'Mostra els resultats';

  @override
  String get results => 'Resultats';

  @override
  String get historyTitle => 'Historial de partides';

  @override
  String get historyEmpty => 'Aquí hi veuràs les teves partides!';

  @override
  String get historyError => 'No s\'ha pogut carregar l\'historial';

  @override
  String deleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vols suprimir $count partides?',
      one: 'Vols suprimir la partida?',
    );
    return '$_temp0';
  }

  @override
  String get deleteContent => 'Aquesta acció no es pot desfer.';

  @override
  String points(String points) {
    return 'Punts: $points';
  }

  @override
  String get bonusTitle => 'Bonificació de +50';

  @override
  String get bonusContent =>
      'Vols afegir 50 punts per haver col·locat totes les fitxes del faristol en una sola jugada?';

  @override
  String get enterWord => 'Escriu la paraula';

  @override
  String get tapTile => 'Toca una fitxa per afegir-hi una bonificació';

  @override
  String get addWord => 'Afegeix la paraula';

  @override
  String get keyboard => 'Teclat';

  @override
  String get blank => 'Fitxa en blanc';

  @override
  String multiplierTitle(String letter) {
    return 'Bonificació sota la fitxa $letter';
  }

  @override
  String get multiplierNone => 'Sense bonificació';

  @override
  String get doubleLetter => 'Doble tant de lletra';

  @override
  String get tripleLetter => 'Triple tant de lletra';

  @override
  String get doubleWord => 'Doble tant de paraula';

  @override
  String get tripleWord => 'Triple tant de paraula';

  @override
  String get dictionaryLoading => 'S\'està carregant el diccionari';

  @override
  String get dictionaryChecking => 'S\'està comprovant';

  @override
  String get dictionaryError => 'Error del diccionari';

  @override
  String get wordFound => 'És al diccionari';

  @override
  String get wordMissing => 'No és al diccionari';

  @override
  String get sayWord => 'Digues la paraula';

  @override
  String get speechUnavailable =>
      'El reconeixement de veu no està disponible: falta el permís o el dispositiu no l\'admet.';

  @override
  String get share => 'Comparteix';

  @override
  String get shareTitle => 'Jugar en diversos telèfons';

  @override
  String get shareInfo =>
      'Comparteix la partida i els altres s\'hi podran unir amb un codi i escriure paraules des del seu telèfon. No cal que s\'hi uneixi tothom: els punts de qualsevol jugador es poden introduir des de qualsevol telèfon.';

  @override
  String get gameCode => 'Codi de la partida';

  @override
  String get copyCode => 'Copia el codi';

  @override
  String joinHint(String joinGame) {
    return 'A l\'altre telèfon, tria «$joinGame» i escriu aquest codi.';
  }

  @override
  String get join => 'Uneix-t\'hi';

  @override
  String get connected => 'Connectat';

  @override
  String get connecting => 'S\'està connectant...';

  @override
  String get detachPhone => 'Desconnecta aquest telèfon';

  @override
  String get sessionLost =>
      'La partida compartida ha caducat. Continues jugant només en aquest telèfon.';

  @override
  String get errorInvalid => 'El codi o les dades de la partida no són vàlids.';

  @override
  String get errorUnknownCode => 'No hi ha cap partida amb aquest codi.';

  @override
  String get errorConflict =>
      'Algú ha canviat la partida mentrestant. Comprova els punts i torna-ho a provar.';

  @override
  String get errorFinished => 'Aquesta partida ja s\'ha acabat.';

  @override
  String get errorOffline => 'No hi ha connexió amb el servidor.';

  @override
  String get errorServer => 'Error del servidor.';
}
