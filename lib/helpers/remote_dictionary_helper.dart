import 'package:dio/dio.dart';

import '../config.dart';

const dictionaryName = 'sjp-20200717';

class RemoteDictionaryHelper {
  static final _dio = Dio(
    BaseOptions(
      baseUrl: apiUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );
  static final Map<String, bool> _cache = {};

  static Future<bool> isApproved(String word) async {
    final cached = _cache[word];
    if (cached != null) return cached;
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/v0/sjp/${Uri.encodeComponent(word)}',
    );
    return _cache[word] = response.data!['approved'] as bool;
  }

  static Future<void> download(String path, void Function(double) onProgress) =>
      _dio.download(
        '/download/$dictionaryName.zip',
        path,
        onReceiveProgress: (received, total) {
          if (total > 0) onProgress(received / total * 100);
        },
      );
}
