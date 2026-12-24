import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/errors/app_exceptions.dart';
import '../../../../core/services/storage_service.dart';
import '../../../../core/utils/logger.dart';
import '../../../../shared/models/clothing_item_model.dart';
import '../../domain/repositories/wardrobe_repository.dart';
import '../datasources/wardrobe_remote_datasource.dart';

// ── Provider ─────────────────────────────────────────

final wardrobeRepositoryProvider = Provider<WardrobeRepository>((ref) {
  return WardrobeRepositoryImpl(
    dataSource: ref.watch(wardrobeRemoteDataSourceProvider),
    storageService: ref.watch(storageServiceProvider),
  );
});

// ── Implementation ────────────────────────────────────

class WardrobeRepositoryImpl implements WardrobeRepository {
  WardrobeRepositoryImpl({
    required WardrobeRemoteDataSource dataSource,
    required StorageService storageService,
  })  : _dataSource = dataSource,
        _storage = storageService;

  final WardrobeRemoteDataSource _dataSource;
  final StorageService _storage;

  @override
  Future<List<ClothingItemModel>> getItems(String userId) =>
      _dataSource.fetchItems(userId);

  @override
  Future<List<ClothingItemModel>> getItemsByCategory(
    String userId,
    String category,
  ) =>
      _dataSource.fetchItemsByCategory(userId, category);

  @override
  Future<ClothingItemModel> addItem(
    ClothingItemModel item, {
    File? imageFile,
  }) async {
    try {
      String? imageUrl = item.imageUrl;

      if (imageFile != null) {
        AppLogger.logInfo('WardrobeRepo: görsel yükleniyor');
        imageUrl = await _storage.uploadClothingImage(
          file: imageFile,
          userId: item.userId,
        );
      }

      final now = DateTime.now().toIso8601String();
      final data = _toSupabaseMap(
        item.copyWith(
          id: const Uuid().v4(),
          imageUrl: imageUrl,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      );
      data['created_at'] = now;
      data['updated_at'] = now;

      return _dataSource.insertItem(data);
    } on AppException {
      rethrow;
    } catch (e) {
      throw UnknownException(message: 'Kıyafet eklenemedi: $e');
    }
  }

  @override
  Future<ClothingItemModel> updateItem(
    ClothingItemModel item, {
    File? imageFile,
  }) async {
    try {
      String? imageUrl = item.imageUrl;

      if (imageFile != null) {
        if (item.imageUrl != null) {
          await _storage.deleteClothingImage(imageUrl: item.imageUrl!);
        }
        imageUrl = await _storage.uploadClothingImage(
          file: imageFile,
          userId: item.userId,
        );
      }

      final data = _toSupabaseMap(
        item.copyWith(imageUrl: imageUrl, updatedAt: DateTime.now()),
      );
      data['updated_at'] = DateTime.now().toIso8601String();

      return _dataSource.updateItem(item.id, data);
    } on AppException {
      rethrow;
    } catch (e) {
      throw UnknownException(message: 'Kıyafet güncellenemedi: $e');
    }
  }

  @override
  Future<void> deleteItem(String itemId, {String? imageUrl}) async {
    try {
      if (imageUrl != null) {
        await _storage.deleteClothingImage(imageUrl: imageUrl);
      }
      await _dataSource.deleteItem(itemId);
    } on AppException {
      rethrow;
    } catch (e) {
      throw UnknownException(message: 'Kıyafet silinemedi: $e');
    }
  }

  // ── Helpers ───────────────────────────────────────

  Map<String, dynamic> _toSupabaseMap(ClothingItemModel item) => {
        'id': item.id,
        'user_id': item.userId,
        'name': item.name,
        'category': item.category,
        'color': item.color,
        'secondary_color': item.secondaryColor,
        'seasons': item.seasons,
        'image_url': item.imageUrl,
        'thumbnail_url': item.thumbnailUrl,
        'brand': item.brand,
        'notes': item.notes,
        'source_url': item.sourceUrl,
        'tags': item.tags,
      };
}
