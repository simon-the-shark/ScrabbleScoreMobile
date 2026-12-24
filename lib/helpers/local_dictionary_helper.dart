import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../models/language.dart';
import 'remote_dictionary_helper.dart';

class LocalDictionaryHelper {
  static Future<File> _file(Language language, String extension) async {
    final dir = (await getApplicationDocumentsDirectory()).path;
    return File('$dir/${language.dictionary.file}.$extension');
  }

  static Future<bool> isDownloaded(Language language) async =>
      (await _file(language, 'db')).exists();

  static Future<void> download(
    Language language,
    void Function(double) onProgress,
  ) async {
    final zip = await _file(language, 'zip');
    final db = await _file(language, 'db');
    final unpackDir = Directory('${zip.path}-unpacked');
    try {
      await RemoteDictionaryHelper.download(language, zip.path, onProgress);
      await compute(_unzip, (zip.path, unpackDir.path));
      // The db shows up under its final name only once it is complete.
      await File('${unpackDir.path}/${language.dictionary.file}.db')
          .rename(db.path);
    } finally {
      if (await zip.exists()) await zip.delete();
      if (await unpackDir.exists()) await unpackDir.delete(recursive: true);
    }
  }

  static Future<void> _unzip((String, String) paths) =>
      extractFileToDisk(paths.$1, paths.$2);

  static Future<bool> isApproved(Language language, String word) async {
    final db = await openReadOnlyDatabase((await _file(language, 'db')).path);
    final rows = await db.query('words', where: 'word = ?', whereArgs: [word]);
    return rows.isNotEmpty;
  }
}
