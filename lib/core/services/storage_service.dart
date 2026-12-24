import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../utils/logger.dart';

// ── Provider ─────────────────────────────────────────
final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService(Supabase.instance.client);
});

/// Supabase Storage ile dosya yükleme/silme servisi.
class StorageService {
  StorageService(this._supabase);

  final SupabaseClient _supabase;
  static const _wardrobeBucket = 'wardrobe-images';
  static const _shareCardsBucket = 'share-cards';

  /// Kıyafet görselini sıkıştırıp Supabase'e yükler. Public URL döndürür.
  Future<String> uploadClothingImage({
    required File file,
    required String userId,
  }) async {
    try {
      final compressed = await _compress(file);
      final rawExt = file.path.split('.').last.toLowerCase();
      // jpg → jpeg (MIME standardı)
      final mimeExt = rawExt == 'jpg' ? 'jpeg' : rawExt;
      final fileName = '${const Uuid().v4()}.$rawExt';
      final path = '$userId/$fileName';

      AppLogger.logInfo('StorageService: yükleniyor → $path');

      await _supabase.storage.from(_wardrobeBucket).uploadBinary(
            path,
            compressed,
            fileOptions: FileOptions(
              contentType: 'image/$mimeExt',
              upsert: false,
            ),
          );

      final url = _supabase.storage.from(_wardrobeBucket).getPublicUrl(path);
      AppLogger.logInfo('StorageService: yüklendi → $url');
      // ignore: avoid_print
      debugPrint('🖼️ STORAGE URL: $url');
      return url;
    } catch (e) {
      AppLogger.logError('StorageService: yükleme hatası', error: e);
      rethrow;
    }
  }

  Future<String> uploadShareCard({
    required Uint8List pngBytes,
    required String userId,
    required String outfitId,
  }) async {
    final path = '$userId/$outfitId.png';
    await _supabase.storage.from(_shareCardsBucket).uploadBinary(
          path,
          pngBytes,
          fileOptions: const FileOptions(contentType: 'image/png', upsert: true),
        );
    return _supabase.storage.from(_shareCardsBucket).getPublicUrl(path);
  }

  Future<void> deleteClothingImage({required String imageUrl}) async {
    try {
      final uri = Uri.parse(imageUrl);
      final segments = uri.pathSegments;
      final bucketIndex = segments.indexOf(_wardrobeBucket);
      if (bucketIndex == -1) return;
      final path = segments.sublist(bucketIndex + 1).join('/');
      await _supabase.storage.from(_wardrobeBucket).remove([path]);
    } catch (e) {
      AppLogger.logWarning('StorageService: silinemedi', error: e);
    }
  }

  Future<Uint8List> _compress(File file) async {
    final result = await FlutterImageCompress.compressWithFile(
      file.path,
      quality: 80,
      minWidth: 1080,
      minHeight: 1080,
    );
    return result ?? Uint8List.fromList(await file.readAsBytes());
  }
}
