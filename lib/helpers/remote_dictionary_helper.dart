import 'package:dio/dio.dart';

import '../config.dart';
import '../models/language.dart';

class RemoteDictionaryHelper {
  static final _dio = Dio(
    BaseOptions(
      baseUrl: apiUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );
  static final Map<(Language, String), bool> _cache = {};

  static Future<bool> isApproved(Language language, String word) async {
    final cached = _cache[(language, word)];
    if (cached != null) return cached;
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/v1/dictionaries/${language.code}/${Uri.encodeComponent(word)}',
    );
    return _cache[(language, word)] = response.data!['approved'] as bool;
  }

  static Future<void> download(
    Language language,
    String path,
    void Function(double) onProgress,
  ) => _dio.download(
    '/download/${language.dictionary.file}.zip',
    path,
    onReceiveProgress: (received, total) {
      if (total > 0) onProgress(received / total * 100);
    },
  );
}
