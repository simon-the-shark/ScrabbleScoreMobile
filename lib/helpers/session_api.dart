import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:dio/dio.dart';

import '../config.dart';
import '../models/move.dart';
import '../models/session_state.dart';

class SessionException implements Exception {
  const SessionException(this.message, {this.isGone = false});

  /// Ready to be shown to the user.
  final String message;

  /// The session does not exist (any more).
  final bool isGone;

  @override
  String toString() => message;
}

/// Shared games on the backend.
class SessionApi {
  SessionApi({String baseUrl = apiUrl})
    : _url = '$baseUrl/api/v1/sessions',
      _dio = Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 5),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

  final String _url;
  final Dio _dio;

  Future<SessionState> create(
    List<String> names,
    List<int> points,
    List<Move> moves,
  ) => _request('POST', '', {
    'players': [
      for (var i = 0; i < names.length; i++)
        {'name': names[i], 'points': points[i]},
    ],
    'moves': moves,
  });

  Future<SessionState> get(String code) =>
      _request('GET', '/${Uri.encodeComponent(code)}');

  Future<SessionState> addMove(String code, Move move) =>
      _request('POST', '/$code/moves', move.toJson());

  Future<SessionState> undoMove(String code, String moveId) =>
      _request('DELETE', '/$code/moves/$moveId');

  Future<SessionState> finish(String code, List<int> adjustments) =>
      _request('POST', '/$code/finish', {'adjustments': adjustments});

  Future<WebSocket> connect(String code) async {
    final socket = await WebSocket.connect(
      '${_url.replaceFirst('http', 'ws')}/$code/ws',
      customClient: HttpClient()
        ..connectionTimeout = const Duration(seconds: 5),
    );
    return socket..pingInterval = const Duration(seconds: 10);
  }

  Future<SessionState> _request(
    String method,
    String path, [
    Object? body,
  ]) async {
    try {
      final response = await _dio.request<Map<String, dynamic>>(
        '$_url$path',
        data: body == null ? null : jsonEncode(body),
        options: Options(
          method: method,
          contentType: body == null ? null : Headers.jsonContentType,
        ),
      );
      return SessionState.fromJson(response.data!);
    } on DioException catch (error) {
      throw switch (error.response?.statusCode) {
        400 => const SessionException('Nieprawidłowy kod lub dane gry.'),
        404 => const SessionException(
          'Nie ma rozgrywki o takim kodzie.',
          isGone: true,
        ),
        409 => const SessionException(
          'Ktoś w międzyczasie zmienił stan gry. Sprawdź wyniki i spróbuj ponownie.',
        ),
        null => const SessionException('Brak połączenia z serwerem.'),
        final status => SessionException('Błąd serwera ($status).'),
      };
    }
  }
}

/// Keeps listening to a session, reconnecting until [close] is called.
class SessionConnection {
  SessionConnection(
    this._api,
    this._code, {
    required this.onState,
    required this.onConnected,
    required this.onGone,
  }) {
    unawaited(_run());
  }

  final SessionApi _api;
  final String _code;
  final void Function(SessionState) onState;
  final void Function(bool) onConnected;
  final void Function() onGone;

  WebSocket? _socket;
  Completer<void> _retryNow = Completer();
  bool _closed = false;

  Future<void> _run() async {
    var failures = 0;
    while (!_closed) {
      try {
        final socket = await _api.connect(_code);
        _socket = socket;
        if (_closed) {
          unawaited(socket.close());
          return;
        }
        failures = 0;
        onConnected(true);
        await for (final message in socket) {
          if (_closed) return;
          onState(
            SessionState.fromJson(
              jsonDecode(message as String) as Map<String, dynamic>,
            ),
          );
        }
      } on Exception {
        if (!_closed && await _isGone()) {
          if (!_closed) onGone();
          return;
        }
      }
      if (_closed) return;
      onConnected(false);
      _retryNow = Completer();
      await Future.any([
        _retryNow.future,
        Future<void>.delayed(Duration(seconds: min(1 << failures++, 15))),
      ]);
    }
  }

  Future<bool> _isGone() async {
    try {
      await _api.get(_code);
      return false;
    } on SessionException catch (error) {
      return error.isGone;
    }
  }

  /// Sockets silently die when the phone sleeps, so don't trust the old one.
  void reconnect() {
    unawaited(_socket?.close());
    if (!_retryNow.isCompleted) _retryNow.complete();
  }

  void close() {
    _closed = true;
    reconnect();
  }
}
