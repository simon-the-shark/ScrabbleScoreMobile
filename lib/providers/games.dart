import 'package:flutter/foundation.dart';

import '../helpers/db_helper.dart';
import '../models/saved_game.dart';

/// History of games.
class Games with ChangeNotifier {
  List<SavedGame>? _games;
  List<SavedGame>? get games => _games;

  Future<void> fetch() async {
    _games = await DatabaseHelper.fetchAll();
    notifyListeners();
  }

  Future<void> delete(Set<int> ids) async {
    await DatabaseHelper.delete(ids.toList());
    _games = _games?.where((game) => !ids.contains(game.id)).toList();
    notifyListeners();
  }
}
