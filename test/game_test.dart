import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart';
import 'package:scrabble_score/helpers/db_helper.dart';
import 'package:scrabble_score/helpers/session_api.dart';
import 'package:scrabble_score/models/language.dart';
import 'package:scrabble_score/models/move.dart';
import 'package:scrabble_score/providers/game.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'helpers.dart';

List<(String, int)> scores(Game game) => [
  for (final player in game.players) (player.name, player.points),
];

void main() {
  late Directory dir;

  setUpAll(() async => dir = await useTemporaryDatabase());

  test('database of the previous app version is migrated', () async {
    final old = await openDatabase(
      join(dir.path, DatabaseHelper.databaseName),
      version: 2,
      onCreate: (db, _) => db.execute('''CREATE TABLE games (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        player1 INTEGER, player2 INTEGER, player3 INTEGER, player4 INTEGER,
        player1Name VARCHAR(256), player2Name VARCHAR(256),
        player3Name VARCHAR(256), player4Name VARCHAR(256),
        finished INTEGER NOT NULL, date INTEGER);'''),
    );
    await old.insert('games', {
      'player1': 7,
      'player2': 9,
      'player3': 0,
      'player4': 0,
      'player1Name': 'Ala',
      'player2Name': 'Ola',
      'finished': 0,
      'date': 1595000000000,
    });
    await old.close();

    final game = Game()..loadGame((await DatabaseHelper.fetchAll()).first);
    expect(scores(game), [('Ola', 9), ('Ala', 7)]);
    expect(game.language, Language.pl);
  });

  test('local game', () async {
    final game = Game()..startNewGame(Language.pl, ['Ala', 'Ela', 'Ola']);
    await game.addMove(Move(player: 1, points: 10));
    await game.addMove(Move(player: 2, points: 30));
    await game.undoMove(game.lastMove!);
    await game.addMove(Move(player: 3, points: 12));
    expect(scores(game), [('Ola', 12), ('Ala', 10), ('Ela', 0)]);

    await game.finish({
      2: ['A', 'B'],
    });
    expect(game.finished, isTrue);
    expect(scores(game), [('Ola', 16), ('Ala', 14), ('Ela', -4)]);

    await waitFor(() => game.dbId != null);
    final saved = (await DatabaseHelper.fetchAll()).first;
    expect(saved.finished, isTrue);
    expect(saved.points, [14, -4, 16, 0]);
  });

  group(
    'shared game',
    () {
      late Process backend;
      late SessionApi api;

      setUpAll(() async {
        final data = await Directory(join(dir.path, 'data')).create();
        for (final language in Language.values) {
          final dictionary = await openDatabase(
            join(data.path, '${language.dictionary.file}.db'),
          );
          await dictionary.execute(
            'CREATE TABLE words (word TEXT PRIMARY KEY)',
          );
          await dictionary.close();
        }
        final socket = await ServerSocket.bind('localhost', 0);
        final port = socket.port;
        await socket.close();
        // Version managers put a wrapper on PATH, and killing it would leave the
        // actual server running.
        final node = await Process.run('node', ['-p', 'process.execPath']);
        backend = await Process.start(
          (node.stdout as String).trim(),
          ['src/server.ts'],
          workingDirectory: 'backend',
          environment: {'PORT': '$port', 'DATA_DIR': data.path},
        );
        final output = await backend.stdout.first;
        expect(String.fromCharCodes(output), contains('Listening'));
        api = SessionApi(baseUrl: 'http://localhost:$port');
      });
      tearDownAll(() => backend.kill());

      test('is kept in sync on every phone', () async {
        final host = Game(api: api)..startNewGame(Language.pl, ['Ala', 'Ola']);
        addTearDown(host.dispose);
        await host.addMove(Move(player: 1, points: 10, word: 'kot'));
        await host.share();

        final guest = Game(api: api);
        addTearDown(guest.dispose);
        await guest.join(host.sessionCode!.toLowerCase());
        expect(scores(guest), [('Ala', 10), ('Ola', 0)]);
        await waitFor(() => host.isConnected && guest.isConnected);

        final move = Move(player: 2, points: 20);
        await guest.addMove(move);
        await guest.addMove(move); // a retry
        await waitFor(() => host.lastMove?.id == move.id);
        expect(scores(host), [('Ola', 20), ('Ala', 10)]);

        // Moves made before sharing can be undone too, from any phone.
        await host.undoMove(move);
        await waitFor(() => guest.lastMove?.word == 'kot');
        await guest.undoMove(guest.lastMove!);
        await waitFor(() => host.lastMove == null);

        await host.finish({
          1: ['B'],
        });
        await waitFor(() => guest.finished);
        expect(scores(guest), [('Ola', 3), ('Ala', -3)]);
        await expectLater(
          Game(api: api).join(host.sessionCode!),
          throwsA(isA<SessionException>()),
        );
      });

      test('catches up after a break', () async {
        final host = Game(api: api)..startNewGame(Language.pl, ['Ala', 'Ola']);
        final guest = Game(api: api);
        addTearDown(host.dispose);
        addTearDown(guest.dispose);
        await host.share();
        await guest.join(host.sessionCode!);
        await waitFor(() => guest.dbId != null);
        guest.close();

        await host.addMove(Move(player: 1, points: 5));
        final saved = (await DatabaseHelper.fetchAll()).firstWhere(
          (game) => game.id == guest.dbId,
        );
        expect(saved.sessionCode, host.sessionCode);
        guest.loadGame(saved);
        await waitFor(() => guest.lastMove != null);
        expect(scores(guest), [('Ala', 5), ('Ola', 0)]);

        guest.refreshConnection();
        await waitFor(() => !guest.isConnected);
        await waitFor(() => guest.isConnected);
      });

      test('unshared phone keeps playing on its own', () async {
        final host = Game(api: api)..startNewGame(Language.pl, ['Ala', 'Ola']);
        final guest = Game(api: api);
        addTearDown(host.dispose);
        addTearDown(guest.dispose);
        await host.share();
        await guest.join(host.sessionCode!);
        guest.unshare();
        await guest.addMove(Move(player: 1, points: 5));
        expect(scores(guest).first, ('Ala', 5));
        expect(scores(host).first, ('Ala', 0));
      });

      test('is joined in its own language', () async {
        final host = Game(api: api)..startNewGame(Language.de, ['Ala', 'Ola']);
        final guest = Game(api: api);
        addTearDown(host.dispose);
        addTearDown(guest.dispose);
        await host.share();
        await guest.join(host.sessionCode!);
        expect(guest.language, Language.de);
        await waitFor(() => guest.dbId != null);
        final saved = (await DatabaseHelper.fetchAll()).firstWhere(
          (game) => game.id == guest.dbId,
        );
        expect(saved.language, Language.de);

        await guest.finish({
          1: ['Ä'],
        });
        expect(scores(guest), [('Ola', 6), ('Ala', -6)]);
      });

      test('unknown code', () {
        expect(
          Game(api: api).join('ZZZZZZ'),
          throwsA(
            isA<SessionException>().having(
              (e) => e.problem,
              'problem',
              SessionProblem.unknownCode,
            ),
          ),
        );
      });
    },
    skip:
        Platform.environment.containsKey('DATABASE_URL') &&
            Directory('backend/node_modules').existsSync()
        ? false
        : 'needs DATABASE_URL and the backend, see README.md',
  );
}
