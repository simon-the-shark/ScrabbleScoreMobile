import 'dart:async';

import 'package:flutter/foundation.dart';

import '../helpers/db_helper.dart';
import '../helpers/session_api.dart';
import '../models/language.dart';
import '../models/move.dart';
import '../models/player.dart';
import '../models/saved_game.dart';
import '../models/session_state.dart';

/// The current game. It is local until it gets shared (or joined); from then
/// on the backend owns the state and this class only mirrors it.
class Game with ChangeNotifier {
  Game({SessionApi? api, this.onSessionLost}) : _api = api ?? SessionApi();

  final SessionApi _api;
  final VoidCallback? onSessionLost;

  Language _language = Language.pl;
  List<String> _names = [];
  List<int> _points = [];
  List<Move> _moves = [];
  bool _finished = false;

  Future<int>? _rowId;
  int? _dbId;

  String? _sessionCode;
  int _sessionVersion = 0;
  bool _connected = false;
  SessionConnection? _connection;

  /// Ordered from the best score.
  List<Player> get players => Player.ranking(_names, _points);
  Language get language => _language;
  bool get finished => _finished;
  int? get dbId => _dbId;
  Move? get lastMove => _moves.lastOrNull;
  String? get sessionCode => _sessionCode;
  bool get isShared => _sessionCode != null;
  bool get isConnected => _connected;

  String nameOf(int player) => _names[player - 1];

  void startNewGame(Language language, List<String> names) {
    _open(
      language: language,
      names: names,
      points: List.filled(names.length, 0),
    );
    _insertRow();
    notifyListeners();
  }

  void loadGame(SavedGame game) {
    _open(
      language: game.language,
      names: game.names,
      points: game.points.sublist(0, game.names.length),
    );
    _dbId = game.id;
    _rowId = Future.value(game.id);
    _sessionCode = game.sessionCode;
    _save();
    if (isShared) _connect();
    notifyListeners();
  }

  /// Safe to retry with the same [move] after an error.
  Future<void> addMove(Move move) async {
    final code = _sessionCode;
    if (code != null) return _apply(await _api.addMove(code, move));
    _points[move.player - 1] += move.points;
    _moves.add(move);
    _save();
    notifyListeners();
  }

  /// Takes the [move] the user agreed to undo, as in a shared game somebody
  /// could have added another one in the meantime.
  Future<void> undoMove(Move move) async {
    final code = _sessionCode;
    if (code != null) return _apply(await _api.undoMove(code, move.id));
    if (_moves.lastOrNull?.id != move.id) return;
    _moves.removeLast();
    _points[move.player - 1] -= move.points;
    _save();
    notifyListeners();
  }

  /// [unusedTiles] are keyed by player number.
  Future<void> finish(Map<int, List<String>> unusedTiles) async {
    final adjustments = _language.finalAdjustments([
      for (var i = 1; i <= _names.length; i++) unusedTiles[i] ?? [],
    ]);
    final code = _sessionCode;
    if (code != null) return _apply(await _api.finish(code, adjustments));
    for (final (i, adjustment) in adjustments.indexed) {
      _points[i] += adjustment;
    }
    _finished = true;
    _save();
    notifyListeners();
  }

  /// Turns the current game into a shared one.
  Future<void> share() async {
    final game = _rowId;
    final state = await _api.create(_language, _names, _points, _moves);
    if (_rowId != game) return; // the user has switched to another game
    _sessionCode = state.code;
    _sessionVersion = 0;
    _apply(state);
    _connect();
  }

  Future<void> join(String code) async {
    final state = await _api.get(code.trim().toUpperCase());
    if (state.finished) {
      throw const SessionException(SessionProblem.finished);
    }
    final saved = await DatabaseHelper.findBySession(state.code);
    _open(language: state.language, names: state.names, points: state.points);
    _sessionCode = state.code;
    if (saved == null) {
      _insertRow();
    } else {
      _dbId = saved.id;
      _rowId = Future.value(saved.id);
    }
    _apply(state);
    _connect();
  }

  /// Keeps playing on this phone only; others are not affected.
  void unshare() {
    _disconnect();
    _sessionCode = null;
    _save();
    notifyListeners();
  }

  /// Call when the app comes back to the foreground.
  void refreshConnection() => _connection?.reconnect();

  /// Call when the user leaves the game.
  void close() => _disconnect();

  void _open({
    required Language language,
    required List<String> names,
    required List<int> points,
  }) {
    _disconnect();
    _language = language;
    _names = [...names];
    _points = [...points];
    _moves = [];
    _finished = false;
    _rowId = null;
    _dbId = null;
    _sessionCode = null;
    _sessionVersion = 0;
  }

  void _apply(SessionState state) {
    // HTTP responses and socket messages may arrive out of order.
    if (state.code != _sessionCode || state.version <= _sessionVersion) return;
    _sessionVersion = state.version;
    _names = state.names;
    _points = state.points;
    _moves = state.moves;
    _finished = state.finished;
    if (_finished) _disconnect();
    _save();
    notifyListeners();
  }

  void _connect() {
    _disconnect();
    _connection = SessionConnection(
      _api,
      _sessionCode!,
      onState: _apply,
      onConnected: (connected) {
        _connected = connected;
        notifyListeners();
      },
      onGone: () {
        unshare();
        onSessionLost?.call();
      },
    );
  }

  void _disconnect() {
    _connection?.close();
    _connection = null;
    _connected = false;
  }

  Map<String, Object?> get _row => SavedGame.toRow(
    language: _language,
    names: _names,
    points: _points,
    finished: _finished,
    sessionCode: _sessionCode,
  );

  void _insertRow() {
    final rowId = _rowId = DatabaseHelper.insert(_row);
    unawaited(
      rowId.then((id) {
        if (_rowId != rowId) return;
        _dbId = id;
        notifyListeners();
      }),
    );
  }

  void _save() {
    final row = _row;
    unawaited(_rowId?.then((id) => DatabaseHelper.update(id, row)));
  }

  @override
  void dispose() {
    _disconnect();
    super.dispose();
  }
}
