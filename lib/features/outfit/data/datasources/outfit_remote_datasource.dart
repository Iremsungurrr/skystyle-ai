import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/errors/app_exceptions.dart';
import '../../../../core/utils/logger.dart';
import '../../../../shared/models/clothing_item_model.dart';
import '../../../../shared/models/location_model.dart';
import '../../../../shared/models/outfit_model.dart';
import '../../../../shared/models/weather_model.dart';

final outfitRemoteDataSourceProvider = Provider<OutfitRemoteDataSource>((ref) {
  return OutfitRemoteDataSourceImpl(Supabase.instance.client);
});

abstract interface class OutfitRemoteDataSource {
  Future<void> insertOutfit(OutfitModel outfit);
  Future<void> updateSavedStatus(String outfitId, {required bool isSaved});
  Future<List<OutfitModel>> fetchHistory(String userId, {int limit = 20});
  Future<void> deleteOutfit(String outfitId);
}

class OutfitRemoteDataSourceImpl implements OutfitRemoteDataSource {
  OutfitRemoteDataSourceImpl(this._client);

  final SupabaseClient _client;
  static const _table = 'outfits';

  @override
  Future<void> insertOutfit(OutfitModel outfit) async {
    try {
      AppLogger.logInfo('OutfitDS: insertOutfit → ${outfit.id}');
      await _client.from(_table).insert(_toRow(outfit));
    } catch (e) {
      AppLogger.logError('OutfitDS: insertOutfit hatası', error: e);
      throw UnknownException(message: 'Kombin kaydedilemedi: $e');
    }
  }

  @override
  Future<void> updateSavedStatus(String outfitId, {required bool isSaved}) async {
    try {
      await _client
          .from(_table)
          .update({'is_saved': isSaved})
          .eq('id', outfitId);
    } catch (e) {
      throw UnknownException(message: 'Kombin güncellenemedi: $e');
    }
  }

  @override
  Future<List<OutfitModel>> fetchHistory(String userId, {int limit = 20}) async {
    try {
      AppLogger.logInfo('OutfitDS: fetchHistory → $userId');
      final rows = await _client
          .from(_table)
          .select()
          .eq('user_id', userId)
          .eq('is_saved', true)
          .order('created_at', ascending: false)
          .limit(limit);
      return rows
          .map((r) => _fromRow(r))
          .toList();
    } catch (e) {
      AppLogger.logError('OutfitDS: fetchHistory hatası', error: e);
      throw UnknownException(message: 'Kombin geçmişi alınamadı: $e');
    }
  }

  @override
  Future<void> deleteOutfit(String outfitId) async {
    try {
      await _client.from(_table).delete().eq('id', outfitId);
    } catch (e) {
      throw UnknownException(message: 'Kombin silinemedi: $e');
    }
  }

  // ── Serialization ─────────────────────────────────

  Map<String, dynamic> _toRow(OutfitModel o) => {
    'id': o.id,
    'user_id': o.userId,
    'items': o.items.map((i) => i.toJson()).toList(),
    'weather': o.weather.toJson(),
    'location': o.location.toJson(),
    'match_score': o.matchScore,
    'weather_compatibility_score': o.weatherCompatibilityScore,
    'style_compatibility_score': o.styleCompatibilityScore,
    'ai_explanation': o.aiExplanation,
    'style_notes': o.styleNotes,
    'is_saved': o.isSaved,
    'created_at': o.createdAt.toIso8601String(),
  };

  OutfitModel _fromRow(Map<String, dynamic> row) {
    final itemsRaw = row['items'] as List<dynamic>? ?? [];
    final items = itemsRaw
        .map((e) => ClothingItemModel.fromJson(e as Map<String, dynamic>))
        .toList();

    final weatherRaw = row['weather'] as Map<String, dynamic>? ?? {};
    final locationRaw = row['location'] as Map<String, dynamic>? ?? {};

    return OutfitModel(
      id: row['id'] as String,
      userId: row['user_id'] as String,
      items: items,
      weather: WeatherModel.fromJson(weatherRaw),
      location: LocationModel.fromJson(locationRaw),
      matchScore: (row['match_score'] as num?)?.toDouble() ?? 0.0,
      weatherCompatibilityScore:
          (row['weather_compatibility_score'] as num?)?.toDouble() ?? 0.0,
      styleCompatibilityScore:
          (row['style_compatibility_score'] as num?)?.toDouble() ?? 0.0,
      aiExplanation: row['ai_explanation'] as String? ?? '',
      styleNotes: (row['style_notes'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      isSaved: row['is_saved'] as bool? ?? false,
      createdAt: DateTime.parse(row['created_at'] as String),
    );
  }
}
