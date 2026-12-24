import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/saved_game.dart';

class DatabaseHelper {
  static const databaseName = 'saves.db';

  /// Whether to show the "saving" chip.
  static final saving = ValueNotifier(false);
  static int _pendingWrites = 0;

  static Future<Database> db() async => openDatabase(
    join(await getDatabasesPath(), databaseName),
    version: 4,
    onCreate: (db, version) => db.execute('''
      CREATE TABLE games (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        player1 INTEGER, player2 INTEGER,
        player3 INTEGER, player4 INTEGER,
        player1Name VARCHAR(256), player2Name VARCHAR(256),
        player3Name VARCHAR(256), player4Name VARCHAR(256),
        finished INTEGER NOT NULL, date INTEGER,
        sessionCode TEXT,
        language TEXT NOT NULL DEFAULT 'pl')'''),
    onUpgrade: (db, oldVersion, newVersion) async {
      if (oldVersion < 3) {
        await db.execute('ALTER TABLE games ADD COLUMN sessionCode TEXT');
      }
      if (oldVersion < 4) {
        await db.execute(
          "ALTER TABLE games ADD COLUMN language TEXT NOT NULL DEFAULT 'pl'",
        );
      }
    },
  );

  static Future<T> _write<T>(Future<T> Function(Database db) action) async {
    _pendingWrites++;
    saving.value = true;
    try {
      return await action(await db());
    } finally {
      // Long enough for the chip to be noticed.
      Future.delayed(const Duration(milliseconds: 100), () {
        if (--_pendingWrites == 0) saving.value = false;
      });
    }
  }

  static Future<int> insert(Map<String, Object?> row) =>
      _write((db) => db.insert('games', row));

  static Future<void> update(int id, Map<String, Object?> row) =>
      _write((db) => db.update('games', row, where: 'id = ?', whereArgs: [id]));

  static Future<void> delete(List<int> ids) => _write(
    (db) => db.delete(
      'games',
      where: 'id IN (${List.filled(ids.length, '?').join(', ')})',
      whereArgs: ids,
    ),
  );

  static Future<List<SavedGame>> fetchAll() async {
    final rows = await (await db()).query('games', orderBy: 'date DESC');
    return rows.map(SavedGame.fromRow).toList();
  }

  /// Games that can be resumed, the latest first.
  static Future<List<SavedGame>> fetchUnfinished() async {
    final rows = await (await db()).query(
      'games',
      where: 'finished = 0',
      orderBy: 'date DESC',
    );
    return rows.map(SavedGame.fromRow).toList();
  }

  static Future<SavedGame?> findBySession(String code) async {
    final rows = await (await db()).query(
      'games',
      where: 'sessionCode = ?',
      whereArgs: [code],
      limit: 1,
    );
    return rows.isEmpty ? null : SavedGame.fromRow(rows.first);
  }
}
