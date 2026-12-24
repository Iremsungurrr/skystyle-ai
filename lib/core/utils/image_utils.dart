// lib/core/utils/image_utils.dart
// Image compression, thumbnail generation, and validation utilities.

import 'dart:typed_data';

import 'package:flutter_image_compress/flutter_image_compress.dart';

import '../constants/app_constants.dart';
import 'logger.dart';

class ImageUtils {
  ImageUtils._();

  // ---------------------------------------------------------------------------
  // Compression
  // ---------------------------------------------------------------------------

  /// Compresses [file] to a JPEG with maximum dimensions of 800 × 800 px
  /// at 80 % quality.
  ///
  /// Returns the compressed bytes, or the original file bytes if compression
  /// fails.
  static Future<Uint8List> compressImage(XFile file) async {
    try {
      final bytes = await file.readAsBytes();
      final result = await FlutterImageCompress.compressWithList(
        bytes,
        minWidth: AppConstants.kImageTargetWidth,
        minHeight: AppConstants.kImageTargetHeight,
        quality: AppConstants.kImageQuality,
        format: CompressFormat.jpeg,
        keepExif: false,
      );
      AppLogger.logDebug(
        'ImageUtils.compressImage: '
        '${bytes.length} bytes -> ${result.length} bytes',
      );
      return Uint8List.fromList(result);
    } catch (e, st) {
      AppLogger.logError(
        'ImageUtils.compressImage failed, returning original bytes.',
        error: e,
        stackTrace: st,
      );
      return Uint8List.fromList(await file.readAsBytes());
    }
  }

  // ---------------------------------------------------------------------------
  // Thumbnail
  // ---------------------------------------------------------------------------

  /// Generates a 200 × 200 JPEG thumbnail from [bytes] at 60 % quality.
  ///
  /// Returns the thumbnail bytes, or [bytes] unchanged if generation fails.
  static Future<Uint8List> generateThumbnail(Uint8List bytes) async {
    try {
      final result = await FlutterImageCompress.compressWithList(
        bytes,
        minWidth: AppConstants.kThumbnailWidth,
        minHeight: AppConstants.kThumbnailHeight,
        quality: AppConstants.kThumbnailQuality,
        format: CompressFormat.jpeg,
        keepExif: false,
      );
      AppLogger.logDebug(
        'ImageUtils.generateThumbnail: '
        '${bytes.length} bytes -> ${result.length} bytes',
      );
      return Uint8List.fromList(result);
    } catch (e, st) {
      AppLogger.logError(
        'ImageUtils.generateThumbnail failed, returning original bytes.',
        error: e,
        stackTrace: st,
      );
      return bytes;
    }
  }

  // ---------------------------------------------------------------------------
  // Validation
  // ---------------------------------------------------------------------------

  /// Returns [true] if [file] is smaller than [maxMB] megabytes.
  static Future<bool> validateImageSize(
    XFile file, {
    double maxMB = AppConstants.kMaxImageSizeMB,
  }) async {
    try {
      final bytes = await file.readAsBytes();
      final sizeMB = bytes.length / (1024 * 1024);
      AppLogger.logDebug(
        'ImageUtils.validateImageSize: ${sizeMB.toStringAsFixed(2)} MB '
        '(limit $maxMB MB)',
      );
      return sizeMB <= maxMB;
    } catch (e, st) {
      AppLogger.logError(
        'ImageUtils.validateImageSize failed.',
        error: e,
        stackTrace: st,
      );
      return false;
    }
  }
}
