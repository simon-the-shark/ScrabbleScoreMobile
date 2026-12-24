import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/language.dart';

class Settings with ChangeNotifier {
  Settings(this._prefs);

  static const _appLanguageKey = 'appLanguage';
  static const _gameLanguageKey = 'gameLanguage';

  final SharedPreferences _prefs;

  /// Null to follow the phone.
  Language? get appLanguage =>
      Language.byCode(_prefs.getString(_appLanguageKey));

  void setAppLanguage(Language? value) {
    if (value == null) {
      _prefs.remove(_appLanguageKey);
    } else {
      _prefs.setString(_appLanguageKey, value.code);
    }
    notifyListeners();
  }

  /// False until the onboarding is done.
  bool get isGameLanguageChosen => _prefs.containsKey(_gameLanguageKey);

  /// Language of new games, only a guess until it is chosen.
  Language get gameLanguage {
    final saved = Language.byCode(_prefs.getString(_gameLanguageKey));
    if (saved != null) return saved;
    // Set by the app when it knew only Polish.
    if (_prefs.containsKey('dictionarySource')) return Language.pl;
    return appLanguage ??
        Language.firstOf(PlatformDispatcher.instance.locales) ??
        Language.en;
  }

  void setGameLanguage(Language value) {
    _prefs.setString(_gameLanguageKey, value.code);
    notifyListeners();
  }
}
