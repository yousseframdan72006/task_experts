import 'dart:io';
import 'package:flutter/foundation.dart';

class ImageCacheHelper {
  static Future<File> cacheFileForUrl(String url) async {
    final dir = Directory.systemTemp;
    final hash = url.hashCode.abs().toString();
    final ext = _safeImageExtension(url);
    final path =
        '${dir.path}${Platform.pathSeparator}img_cache${Platform.pathSeparator}$hash$ext';
    return File(path);
  }

  static String _safeImageExtension(String url) {
    final lower = url.toLowerCase();
    if (lower.endsWith('.png')) return '.png';
    if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) return '.jpg';
    if (lower.endsWith('.webp')) return '.webp';
    return '.img';
  }

  static Future<void> preCacheImage(String url) async {
    final file = await cacheFileForUrl(url);
    if (await file.exists()) return;

    try {
      final client = HttpClient();
      final request = await client.getUrl(Uri.parse(url));
      final response = await request.close();
      if (response.statusCode != 200) return;

      await file.parent.create(recursive: true);
      final bytes = await consolidateHttpClientResponseBytes(response);
      await file.writeAsBytes(bytes, flush: true);
    } catch (_) {}
  }
}
