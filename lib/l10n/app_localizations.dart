import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ca.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_sv.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ca'),
    Locale('de'),
    Locale('en'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('sv'),
  ];

  /// No description provided for @newGame.
  ///
  /// In en, this message translates to:
  /// **'New game'**
  String get newGame;

  /// No description provided for @joinGame.
  ///
  /// In en, this message translates to:
  /// **'Join a game'**
  String get joinGame;

  /// No description provided for @resumeGame.
  ///
  /// In en, this message translates to:
  /// **'Resume game'**
  String get resumeGame;

  /// No description provided for @resumeGameCount.
  ///
  /// In en, this message translates to:
  /// **'Resume game ({count})'**
  String resumeGameCount(int count);

  /// No description provided for @unfinishedGames.
  ///
  /// In en, this message translates to:
  /// **'Unfinished games'**
  String get unfinishedGames;

  /// No description provided for @sharedGame.
  ///
  /// In en, this message translates to:
  /// **'shared game'**
  String get sharedGame;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving'**
  String get saving;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @addPlayers.
  ///
  /// In en, this message translates to:
  /// **'Add players'**
  String get addPlayers;

  /// No description provided for @addPlayer.
  ///
  /// In en, this message translates to:
  /// **'Add a player'**
  String get addPlayer;

  /// No description provided for @playerNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Player {number}\'s name'**
  String playerNameLabel(int number);

  /// No description provided for @defaultPlayerName.
  ///
  /// In en, this message translates to:
  /// **'< Player {number} >'**
  String defaultPlayerName(int number);

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @startGame.
  ///
  /// In en, this message translates to:
  /// **'Start the game'**
  String get startGame;

  /// No description provided for @gameLanguage.
  ///
  /// In en, this message translates to:
  /// **'Game language'**
  String get gameLanguage;

  /// No description provided for @chooseGameLanguage.
  ///
  /// In en, this message translates to:
  /// **'Which language do you play in?'**
  String get chooseGameLanguage;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get appLanguage;

  /// No description provided for @systemLanguage.
  ///
  /// In en, this message translates to:
  /// **'Same as the phone'**
  String get systemLanguage;

  /// No description provided for @dictionary.
  ///
  /// In en, this message translates to:
  /// **'Dictionary'**
  String get dictionary;

  /// No description provided for @dictionarySource.
  ///
  /// In en, this message translates to:
  /// **'Dictionary source'**
  String get dictionarySource;

  /// No description provided for @chooseDictionary.
  ///
  /// In en, this message translates to:
  /// **'Choose the dictionary used to check your words'**
  String get chooseDictionary;

  /// No description provided for @dictionaryOnline.
  ///
  /// In en, this message translates to:
  /// **'Online dictionary'**
  String get dictionaryOnline;

  /// No description provided for @dictionaryDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded offline dictionary'**
  String get dictionaryDownloaded;

  /// No description provided for @dictionaryDownload.
  ///
  /// In en, this message translates to:
  /// **'Download an offline dictionary'**
  String get dictionaryDownload;

  /// No description provided for @dictionaryOff.
  ///
  /// In en, this message translates to:
  /// **'No dictionary'**
  String get dictionaryOff;

  /// No description provided for @notSureWhich.
  ///
  /// In en, this message translates to:
  /// **'Not sure which one to choose?'**
  String get notSureWhich;

  /// No description provided for @learnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get learnMore;

  /// No description provided for @rememberChoice.
  ///
  /// In en, this message translates to:
  /// **'Remember my choice'**
  String get rememberChoice;

  /// No description provided for @changeLater.
  ///
  /// In en, this message translates to:
  /// **'You can change it later in the settings'**
  String get changeLater;

  /// No description provided for @dictionaryInfo.
  ///
  /// In en, this message translates to:
  /// **'The dictionary is optional and tells you whether a word is on the list. A downloaded one is the fastest and works without the internet. If you cannot download it, use the online one, which checks each word over the internet.'**
  String get dictionaryInfo;

  /// No description provided for @dictionaryUnofficial.
  ///
  /// In en, this message translates to:
  /// **'It is not an official tournament list, so the players have the final say.'**
  String get dictionaryUnofficial;

  /// No description provided for @dictionaryCredits.
  ///
  /// In en, this message translates to:
  /// **'Word source: {source}. License: {license}.'**
  String dictionaryCredits(String source, String license);

  /// No description provided for @openSourcePage.
  ///
  /// In en, this message translates to:
  /// **'Open the source page'**
  String get openSourcePage;

  /// No description provided for @downloadTitle.
  ///
  /// In en, this message translates to:
  /// **'Dictionary download'**
  String get downloadTitle;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @downloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get downloading;

  /// No description provided for @unpacking.
  ///
  /// In en, this message translates to:
  /// **'Unpacking'**
  String get unpacking;

  /// No description provided for @downloadWarning.
  ///
  /// In en, this message translates to:
  /// **'If you close the app, the download will have to start over'**
  String get downloadWarning;

  /// No description provided for @downloadFailed.
  ///
  /// In en, this message translates to:
  /// **'The dictionary could not be downloaded. Check your connection and free space.'**
  String get downloadFailed;

  /// No description provided for @downloadSize.
  ///
  /// In en, this message translates to:
  /// **'To download: '**
  String get downloadSize;

  /// No description provided for @unpackedSize.
  ///
  /// In en, this message translates to:
  /// **'After unpacking: ~'**
  String get unpackedSize;

  /// No description provided for @requiredSpace.
  ///
  /// In en, this message translates to:
  /// **'Free space needed: ~'**
  String get requiredSpace;

  /// No description provided for @gameTitle.
  ///
  /// In en, this message translates to:
  /// **'Game #{id}'**
  String gameTitle(int id);

  /// No description provided for @leaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave the game?'**
  String get leaveTitle;

  /// No description provided for @leaveContent.
  ///
  /// In en, this message translates to:
  /// **'Do you want to leave? You can resume the game later.'**
  String get leaveContent;

  /// No description provided for @leave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get leave;

  /// No description provided for @keepPlaying.
  ///
  /// In en, this message translates to:
  /// **'Keep playing!'**
  String get keepPlaying;

  /// No description provided for @undoTitle.
  ///
  /// In en, this message translates to:
  /// **'Undo a move'**
  String get undoTitle;

  /// No description provided for @undoContent.
  ///
  /// In en, this message translates to:
  /// **'Do you want to undo the last move?'**
  String get undoContent;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @undoMove.
  ///
  /// In en, this message translates to:
  /// **'Undo the move'**
  String get undoMove;

  /// No description provided for @pickPlayer.
  ///
  /// In en, this message translates to:
  /// **'Choose a player to add points'**
  String get pickPlayer;

  /// No description provided for @lastMove.
  ///
  /// In en, this message translates to:
  /// **'Last move: {move}'**
  String lastMove(String move);

  /// No description provided for @finishGame.
  ///
  /// In en, this message translates to:
  /// **'Finish the game'**
  String get finishGame;

  /// No description provided for @unusedTiles.
  ///
  /// In en, this message translates to:
  /// **'Unused tiles'**
  String get unusedTiles;

  /// No description provided for @enterUnusedTiles.
  ///
  /// In en, this message translates to:
  /// **'Enter unused tiles'**
  String get enterUnusedTiles;

  /// No description provided for @showResults.
  ///
  /// In en, this message translates to:
  /// **'Show the results'**
  String get showResults;

  /// No description provided for @results.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get results;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Game history'**
  String get historyTitle;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your games will show up here!'**
  String get historyEmpty;

  /// No description provided for @historyError.
  ///
  /// In en, this message translates to:
  /// **'The history could not be loaded'**
  String get historyError;

  /// No description provided for @deleteTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Delete the game?} other{Delete {count} games?}}'**
  String deleteTitle(int count);

  /// No description provided for @deleteContent.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get deleteContent;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'Points: {points}'**
  String points(String points);

  /// No description provided for @bonusTitle.
  ///
  /// In en, this message translates to:
  /// **'+50 bonus'**
  String get bonusTitle;

  /// No description provided for @bonusContent.
  ///
  /// In en, this message translates to:
  /// **'Do you want to add 50 points for playing all the tiles from the rack in one turn?'**
  String get bonusContent;

  /// No description provided for @enterWord.
  ///
  /// In en, this message translates to:
  /// **'Enter the word'**
  String get enterWord;

  /// No description provided for @tapTile.
  ///
  /// In en, this message translates to:
  /// **'Tap a tile to add a bonus'**
  String get tapTile;

  /// No description provided for @addWord.
  ///
  /// In en, this message translates to:
  /// **'Add the word'**
  String get addWord;

  /// No description provided for @keyboard.
  ///
  /// In en, this message translates to:
  /// **'Keyboard'**
  String get keyboard;

  /// No description provided for @blank.
  ///
  /// In en, this message translates to:
  /// **'Blank'**
  String get blank;

  /// No description provided for @multiplierTitle.
  ///
  /// In en, this message translates to:
  /// **'Bonus under the tile {letter}'**
  String multiplierTitle(String letter);

  /// No description provided for @multiplierNone.
  ///
  /// In en, this message translates to:
  /// **'No bonus'**
  String get multiplierNone;

  /// No description provided for @doubleLetter.
  ///
  /// In en, this message translates to:
  /// **'Double letter score'**
  String get doubleLetter;

  /// No description provided for @tripleLetter.
  ///
  /// In en, this message translates to:
  /// **'Triple letter score'**
  String get tripleLetter;

  /// No description provided for @doubleWord.
  ///
  /// In en, this message translates to:
  /// **'Double word score'**
  String get doubleWord;

  /// No description provided for @tripleWord.
  ///
  /// In en, this message translates to:
  /// **'Triple word score'**
  String get tripleWord;

  /// No description provided for @dictionaryLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading the dictionary'**
  String get dictionaryLoading;

  /// No description provided for @dictionaryChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking the dictionary'**
  String get dictionaryChecking;

  /// No description provided for @dictionaryError.
  ///
  /// In en, this message translates to:
  /// **'Dictionary error'**
  String get dictionaryError;

  /// No description provided for @wordFound.
  ///
  /// In en, this message translates to:
  /// **'In the dictionary'**
  String get wordFound;

  /// No description provided for @wordMissing.
  ///
  /// In en, this message translates to:
  /// **'Not in the dictionary'**
  String get wordMissing;

  /// No description provided for @sayWord.
  ///
  /// In en, this message translates to:
  /// **'Say the word'**
  String get sayWord;

  /// No description provided for @speechUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition is unavailable: the permission is missing or this device does not support it.'**
  String get speechUnavailable;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @shareTitle.
  ///
  /// In en, this message translates to:
  /// **'Play on many phones'**
  String get shareTitle;

  /// No description provided for @shareInfo.
  ///
  /// In en, this message translates to:
  /// **'Share the game and others can join with a code and enter words on their own phones. Not everybody has to join: points of any player can be entered on any phone.'**
  String get shareInfo;

  /// No description provided for @gameCode.
  ///
  /// In en, this message translates to:
  /// **'Game code'**
  String get gameCode;

  /// No description provided for @copyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy the code'**
  String get copyCode;

  /// No description provided for @joinHint.
  ///
  /// In en, this message translates to:
  /// **'On the other phone choose “{joinGame}” and enter this code.'**
  String joinHint(String joinGame);

  /// No description provided for @join.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get join;

  /// No description provided for @connected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connected;

  /// No description provided for @connecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting...'**
  String get connecting;

  /// No description provided for @detachPhone.
  ///
  /// In en, this message translates to:
  /// **'Disconnect this phone'**
  String get detachPhone;

  /// No description provided for @sessionLost.
  ///
  /// In en, this message translates to:
  /// **'The shared game has expired. You keep playing on this phone only.'**
  String get sessionLost;

  /// No description provided for @errorInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid code or game data.'**
  String get errorInvalid;

  /// No description provided for @errorUnknownCode.
  ///
  /// In en, this message translates to:
  /// **'There is no game with this code.'**
  String get errorUnknownCode;

  /// No description provided for @errorConflict.
  ///
  /// In en, this message translates to:
  /// **'Somebody has changed the game in the meantime. Check the scores and try again.'**
  String get errorConflict;

  /// No description provided for @errorFinished.
  ///
  /// In en, this message translates to:
  /// **'This game is already finished.'**
  String get errorFinished;

  /// No description provided for @errorOffline.
  ///
  /// In en, this message translates to:
  /// **'No connection to the server.'**
  String get errorOffline;

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'Server error.'**
  String get errorServer;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ca',
    'de',
    'en',
    'nb',
    'nl',
    'pl',
    'sv',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ca':
      return AppLocalizationsCa();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'sv':
      return AppLocalizationsSv();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
