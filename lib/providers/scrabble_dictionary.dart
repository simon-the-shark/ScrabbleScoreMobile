import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/local_dictionary_helper.dart';
import '../helpers/remote_dictionary_helper.dart';
import '../models/language.dart';

/// Names are stored in preferences.
enum DictionarySource { remote, local, none }

/// Dictionaries of all the languages, each with its own settings.
class ScrabbleDictionary with ChangeNotifier {
  ScrabbleDictionary(this._prefs) {
    unawaited(_load());
  }

  final SharedPreferences _prefs;
  final Set<Language> _downloaded = {};
  bool _isReady = false;

  bool get isReady => _isReady;
  bool isDownloaded(Language language) => _downloaded.contains(language);

  Future<void> _load() async {
    for (final language in Language.values) {
      if (await LocalDictionaryHelper.isDownloaded(language)) {
        _downloaded.add(language);
      }
    }
    _isReady = true;
    notifyListeners();
  }

  /// Polish has no suffix, as it used to be the only one.
  static String _key(String name, Language language) =>
      language == Language.pl ? name : '$name.${language.code}';

  DictionarySource sourceOf(Language language) {
    final saved = DictionarySource.values
        .asNameMap()[_prefs.getString(_key('dictionarySource', language))];
    if (saved == null) return DictionarySource.remote;
    return saved == DictionarySource.local && !isDownloaded(language)
        ? DictionarySource.remote
        : saved;
  }

  void setSource(Language language, DictionarySource value) {
    _prefs.setString(_key('dictionarySource', language), value.name);
    notifyListeners();
  }

  /// Whether not to ask about the source before every game.
  bool isRemembered(Language language) =>
      _prefs.getBool(_key('rememberedSource', language)) ?? false;

  void setRemembered(Language language, bool value) {
    _prefs.setBool(_key('rememberedSource', language), value);
    notifyListeners();
  }

  Future<bool> isApproved(Language language, String word) =>
      sourceOf(language) == DictionarySource.local
      ? LocalDictionaryHelper.isApproved(language, word)
      : RemoteDictionaryHelper.isApproved(language, word);

  Future<void> download(
    Language language,
    void Function(double) onProgress,
  ) async {
    await LocalDictionaryHelper.download(language, onProgress);
    _downloaded.add(language);
    setSource(language, DictionarySource.local);
  }
}
