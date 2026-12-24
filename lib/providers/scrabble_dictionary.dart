import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/local_dictionary_helper.dart';
import '../helpers/remote_dictionary_helper.dart';

/// Names are stored in preferences.
enum DictionarySource { remote, local, none }

class ScrabbleDictionary with ChangeNotifier {
  ScrabbleDictionary() {
    unawaited(_load());
  }

  late final SharedPreferences _prefs;
  bool _isReady = false;
  bool _isDownloaded = false;
  bool _remembered = false;
  DictionarySource _source = DictionarySource.remote;

  bool get isReady => _isReady;
  bool get isDownloaded => _isDownloaded;
  bool get remembered => _remembered;
  DictionarySource get source => _source;

  Future<void> _load() async {
    _prefs = await SharedPreferences.getInstance();
    _isDownloaded = await LocalDictionaryHelper.isDownloaded();
    _remembered = _prefs.getBool('rememberedSource') ?? false;
    final saved = DictionarySource.values
        .asNameMap()[_prefs.getString('dictionarySource')];
    if (saved != null && (saved != DictionarySource.local || _isDownloaded)) {
      _source = saved;
    }
    _isReady = true;
    notifyListeners();
  }

  String labelOf(DictionarySource source) => switch (source) {
    DictionarySource.remote => 'Słownik online',
    DictionarySource.local when _isDownloaded => 'Pobrany słownik offline',
    DictionarySource.local => 'Pobierz słownik offline',
    DictionarySource.none => 'Wyłącz słownik',
  };

  Future<bool> isApproved(String word) => _source == DictionarySource.local
      ? LocalDictionaryHelper.isApproved(word)
      : RemoteDictionaryHelper.isApproved(word);

  Future<void> download(void Function(double) onProgress) async {
    await LocalDictionaryHelper.download(onProgress);
    _isDownloaded = true;
    setSource(DictionarySource.local);
  }

  void setSource(DictionarySource value) {
    _source = value;
    _prefs.setString('dictionarySource', value.name);
    notifyListeners();
  }

  void setRemembered(bool value) {
    _remembered = value;
    _prefs.setBool('rememberedSource', value);
    notifyListeners();
  }
}
