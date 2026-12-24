import 'dart:io';

import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// Points sqflite at an empty directory.
Future<Directory> useTemporaryDatabase() async {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfiNoIsolate;
  final dir = await Directory.systemTemp.createTemp('scrabble_test');
  await databaseFactory.setDatabasesPath(dir.path);
  return dir;
}

Future<void> waitFor(bool Function() condition) async {
  for (var i = 0; i < 200; i++) {
    if (condition()) return;
    await Future<void>.delayed(const Duration(milliseconds: 50));
  }
  throw StateError('Condition not met in time');
}
