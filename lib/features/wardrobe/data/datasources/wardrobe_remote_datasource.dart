import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/errors/app_exceptions.dart';
import '../../../../core/utils/logger.dart';
import '../../../../shared/models/clothing_item_model.dart';

// ── Provider ─────────────────────────────────────────

final wardrobeRemoteDataSourceProvider =
    Provider<WardrobeRemoteDataSource>((ref) {
  return WardrobeRemoteDataSourceImpl(Supabase.instance.client);
});

// ── Interface ─────────────────────────────────────────

abstract interface class WardrobeRemoteDataSource {
  Future<List<ClothingItemModel>> fetchItems(String userId);
  Future<List<ClothingItemModel>> fetchItemsByCategory(
    String userId,
    String category,
  );
  Future<ClothingItemModel> insertItem(Map<String, dynamic> data);
  Future<ClothingItemModel> updateItem(String itemId, Map<String, dynamic> data);
  Future<void> deleteItem(String itemId);
}

// ── Implementation ────────────────────────────────────

class WardrobeRemoteDataSourceImpl implements WardrobeRemoteDataSource {
  WardrobeRemoteDataSourceImpl(this._client);

  final SupabaseClient _client;
  static const _table = 'clothing_items';

  @override
  Future<List<ClothingItemModel>> fetchItems(String userId) async {
    try {
      AppLogger.logInfo('WardrobeDS: fetchItems → $userId');
      final rows = await _client
          .from(_table)
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);
      return _mapList(rows);
    } catch (e) {
      AppLogger.logError('WardrobeDS: fetchItems hatası', error: e);
      throw UnknownException(message: 'Gardrop yüklenemedi: $e');
    }
  }

  @override
  Future<List<ClothingItemModel>> fetchItemsByCategory(
    String userId,
    String category,
  ) async {
    try {
      final rows = await _client
          .from(_table)
          .select()
          .eq('user_id', userId)
          .eq('category', category)
          .order('created_at', ascending: false);
      return _mapList(rows);
    } catch (e) {
      throw UnknownException(message: 'Kategori yüklenemedi: $e');
    }
  }

  @override
  Future<ClothingItemModel> insertItem(Map<String, dynamic> data) async {
    try {
      AppLogger.logInfo('WardrobeDS: insertItem');
      final row = await _client.from(_table).insert(data).select().single();
      return ClothingItemModel.fromJson(_normalizeRow(row));
    } catch (e) {
      AppLogger.logError('WardrobeDS: insertItem hatası', error: e);
      throw UnknownException(message: 'Kıyafet eklenemedi: $e');
    }
  }

  @override
  Future<ClothingItemModel> updateItem(
    String itemId,
    Map<String, dynamic> data,
  ) async {
    try {
      AppLogger.logInfo('WardrobeDS: updateItem → $itemId');
      final row = await _client
          .from(_table)
          .update(data)
          .eq('id', itemId)
          .select()
          .single();
      return ClothingItemModel.fromJson(_normalizeRow(row));
    } catch (e) {
      AppLogger.logError('WardrobeDS: updateItem hatası', error: e);
      throw UnknownException(message: 'Kıyafet güncellenemedi: $e');
    }
  }

  @override
  Future<void> deleteItem(String itemId) async {
    try {
      AppLogger.logInfo('WardrobeDS: deleteItem → $itemId');
      await _client.from(_table).delete().eq('id', itemId);
    } catch (e) {
      AppLogger.logError('WardrobeDS: deleteItem hatası', error: e);
      throw UnknownException(message: 'Kıyafet silinemedi: $e');
    }
  }

  // ── Helpers ───────────────────────────────────────

  List<ClothingItemModel> _mapList(List<dynamic> rows) =>
      rows.map((r) => ClothingItemModel.fromJson(_normalizeRow(r as Map<String, dynamic>))).toList();

  /// Supabase snake_case → ClothingItemModel field mapping.
  Map<String, dynamic> _normalizeRow(Map<String, dynamic> row) => {
        'id': row['id'],
        'userId': row['user_id'],
        'name': row['name'],
        'category': row['category'],
        'color': row['color'],
        'secondaryColor': row['secondary_color'],
        'seasons': (row['seasons'] as List?)?.cast<String>() ?? [],
        'imageUrl': row['image_url'],
        'thumbnailUrl': row['thumbnail_url'],
        'brand': row['brand'],
        'notes': row['notes'],
        'sourceUrl': row['source_url'],
        'tags': (row['tags'] as List?)?.cast<String>() ?? [],
        'createdAt': row['created_at'],
        'updatedAt': row['updated_at'],
      };
}
