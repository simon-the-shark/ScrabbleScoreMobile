// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get newGame => 'New game';

  @override
  String get joinGame => 'Join a game';

  @override
  String get resumeGame => 'Resume game';

  @override
  String resumeGameCount(int count) {
    return 'Resume game ($count)';
  }

  @override
  String get unfinishedGames => 'Unfinished games';

  @override
  String get sharedGame => 'shared game';

  @override
  String get history => 'History';

  @override
  String get settings => 'Settings';

  @override
  String get saving => 'Saving';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get done => 'Done';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get addPlayers => 'Add players';

  @override
  String get addPlayer => 'Add a player';

  @override
  String playerNameLabel(int number) {
    return 'Player $number\'s name';
  }

  @override
  String defaultPlayerName(int number) {
    return '< Player $number >';
  }

  @override
  String get next => 'Next';

  @override
  String get startGame => 'Start the game';

  @override
  String get gameLanguage => 'Game language';

  @override
  String get chooseGameLanguage => 'Which language do you play in?';

  @override
  String get appLanguage => 'App language';

  @override
  String get systemLanguage => 'Same as the phone';

  @override
  String get dictionary => 'Dictionary';

  @override
  String get dictionarySource => 'Dictionary source';

  @override
  String get chooseDictionary =>
      'Choose the dictionary used to check your words';

  @override
  String get dictionaryOnline => 'Online dictionary';

  @override
  String get dictionaryDownloaded => 'Downloaded offline dictionary';

  @override
  String get dictionaryDownload => 'Download an offline dictionary';

  @override
  String get dictionaryOff => 'No dictionary';

  @override
  String get notSureWhich => 'Not sure which one to choose?';

  @override
  String get learnMore => 'Learn more';

  @override
  String get rememberChoice => 'Remember my choice';

  @override
  String get changeLater => 'You can change it later in the settings';

  @override
  String get dictionaryInfo =>
      'The dictionary is optional and tells you whether a word is on the list. A downloaded one is the fastest and works without the internet. If you cannot download it, use the online one, which checks each word over the internet.';

  @override
  String get dictionaryUnofficial =>
      'It is not an official tournament list, so the players have the final say.';

  @override
  String dictionaryCredits(String source, String license) {
    return 'Word source: $source. License: $license.';
  }

  @override
  String get openSourcePage => 'Open the source page';

  @override
  String get downloadTitle => 'Dictionary download';

  @override
  String get download => 'Download';

  @override
  String get downloading => 'Downloading';

  @override
  String get unpacking => 'Unpacking';

  @override
  String get downloadWarning =>
      'If you close the app, the download will have to start over';

  @override
  String get downloadFailed =>
      'The dictionary could not be downloaded. Check your connection and free space.';

  @override
  String get downloadSize => 'To download: ';

  @override
  String get unpackedSize => 'After unpacking: ~';

  @override
  String get requiredSpace => 'Free space needed: ~';

  @override
  String gameTitle(int id) {
    return 'Game #$id';
  }

  @override
  String get leaveTitle => 'Leave the game?';

  @override
  String get leaveContent =>
      'Do you want to leave? You can resume the game later.';

  @override
  String get leave => 'Leave';

  @override
  String get keepPlaying => 'Keep playing!';

  @override
  String get undoTitle => 'Undo a move';

  @override
  String get undoContent => 'Do you want to undo the last move?';

  @override
  String get undo => 'Undo';

  @override
  String get undoMove => 'Undo the move';

  @override
  String get pickPlayer => 'Choose a player to add points';

  @override
  String lastMove(String move) {
    return 'Last move: $move';
  }

  @override
  String get finishGame => 'Finish the game';

  @override
  String get unusedTiles => 'Unused tiles';

  @override
  String get enterUnusedTiles => 'Enter unused tiles';

  @override
  String get showResults => 'Show the results';

  @override
  String get results => 'Results';

  @override
  String get historyTitle => 'Game history';

  @override
  String get historyEmpty => 'Your games will show up here!';

  @override
  String get historyError => 'The history could not be loaded';

  @override
  String deleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count games?',
      one: 'Delete the game?',
    );
    return '$_temp0';
  }

  @override
  String get deleteContent => 'This cannot be undone.';

  @override
  String points(String points) {
    return 'Points: $points';
  }

  @override
  String get bonusTitle => '+50 bonus';

  @override
  String get bonusContent =>
      'Do you want to add 50 points for playing all the tiles from the rack in one turn?';

  @override
  String get enterWord => 'Enter the word';

  @override
  String get tapTile => 'Tap a tile to add a bonus';

  @override
  String get addWord => 'Add the word';

  @override
  String get keyboard => 'Keyboard';

  @override
  String get blank => 'Blank';

  @override
  String multiplierTitle(String letter) {
    return 'Bonus under the tile $letter';
  }

  @override
  String get multiplierNone => 'No bonus';

  @override
  String get doubleLetter => 'Double letter score';

  @override
  String get tripleLetter => 'Triple letter score';

  @override
  String get doubleWord => 'Double word score';

  @override
  String get tripleWord => 'Triple word score';

  @override
  String get dictionaryLoading => 'Loading the dictionary';

  @override
  String get dictionaryChecking => 'Checking the dictionary';

  @override
  String get dictionaryError => 'Dictionary error';

  @override
  String get wordFound => 'In the dictionary';

  @override
  String get wordMissing => 'Not in the dictionary';

  @override
  String get sayWord => 'Say the word';

  @override
  String get speechUnavailable =>
      'Speech recognition is unavailable: the permission is missing or this device does not support it.';

  @override
  String get share => 'Share';

  @override
  String get shareTitle => 'Play on many phones';

  @override
  String get shareInfo =>
      'Share the game and others can join with a code and enter words on their own phones. Not everybody has to join: points of any player can be entered on any phone.';

  @override
  String get gameCode => 'Game code';

  @override
  String get copyCode => 'Copy the code';

  @override
  String joinHint(String joinGame) {
    return 'On the other phone choose “$joinGame” and enter this code.';
  }

  @override
  String get join => 'Join';

  @override
  String get connected => 'Connected';

  @override
  String get connecting => 'Connecting...';

  @override
  String get detachPhone => 'Disconnect this phone';

  @override
  String get sessionLost =>
      'The shared game has expired. You keep playing on this phone only.';

  @override
  String get errorInvalid => 'Invalid code or game data.';

  @override
  String get errorUnknownCode => 'There is no game with this code.';

  @override
  String get errorConflict =>
      'Somebody has changed the game in the meantime. Check the scores and try again.';

  @override
  String get errorFinished => 'This game is already finished.';

  @override
  String get errorOffline => 'No connection to the server.';

  @override
  String get errorServer => 'Server error.';
}
