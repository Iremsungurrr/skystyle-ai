import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/auth_provider.dart';
import '../../../../core/services/location_service.dart';
import '../../../../core/services/recommendation_service.dart';
import '../../../../core/services/weather_service.dart';
import '../../../../shared/models/clothing_item_model.dart';
import '../../../../shared/models/location_model.dart';
import '../../../../shared/models/outfit_model.dart';
import '../../../../shared/models/recommendation_request_model.dart';
import '../../../../shared/models/style_profile_model.dart';
import '../../../../shared/models/weather_model.dart';
import '../../../wardrobe/presentation/providers/wardrobe_provider.dart';
import '../../data/repositories/outfit_repository_impl.dart';
import '../../domain/repositories/outfit_repository.dart';

// ── Status ────────────────────────────────────────────

enum OutfitStatus { idle, loadingWeather, loadingAI, success, error }

// ── State ─────────────────────────────────────────────

class OutfitState {
  const OutfitState({
    this.status = OutfitStatus.idle,
    this.weather,
    this.location,
    this.currentOutfit,
    this.history = const [],
    this.isHistoryLoading = false,
    this.error,
  });

  final OutfitStatus status;
  final WeatherModel? weather;
  final LocationModel? location;
  final OutfitModel? currentOutfit;
  final List<OutfitModel> history;
  final bool isHistoryLoading;
  final String? error;

  bool get isLoading =>
      status == OutfitStatus.loadingWeather ||
      status == OutfitStatus.loadingAI;

  String get loadingMessage => status == OutfitStatus.loadingWeather
      ? 'Hava durumu alınıyor...'
      : 'AI kombinini hazırlıyor...';

  OutfitState copyWith({
    OutfitStatus? status,
    WeatherModel? weather,
    LocationModel? location,
    OutfitModel? currentOutfit,
    bool clearCurrentOutfit = false,
    List<OutfitModel>? history,
    bool? isHistoryLoading,
    String? error,
    bool clearError = false,
  }) =>
      OutfitState(
        status: status ?? this.status,
        weather: weather ?? this.weather,
        location: location ?? this.location,
        currentOutfit: clearCurrentOutfit ? null : (currentOutfit ?? this.currentOutfit),
        history: history ?? this.history,
        isHistoryLoading: isHistoryLoading ?? this.isHistoryLoading,
        error: clearError ? null : (error ?? this.error),
      );
}

// ── Notifier ──────────────────────────────────────────

class OutfitNotifier extends Notifier<OutfitState> {
  @override
  OutfitState build() {
    Future.microtask(fetchWeather);
    return const OutfitState();
  }

  OutfitRepository get _repo => ref.read(outfitRepositoryProvider);
  WeatherService get _weatherService => ref.read(weatherServiceProvider);
  RecommendationService get _recService => ref.read(recommendationServiceProvider);

  String? get _userId => ref.read(currentUserSyncProvider)?.id;

  List<ClothingItemModel> get _wardrobeItems =>
      ref.read(wardrobeProvider).items;

  // ── Hava Durumu ───────────────────────────────────

  Future<void> fetchWeather() async {
    state = state.copyWith(status: OutfitStatus.loadingWeather, clearError: true);
    try {
      final position = await LocationService().getCurrentLocation();

      final location = LocationModel(
        latitude: position.latitude,
        longitude: position.longitude,
        fetchedAt: DateTime.now(),
      );

      final weather = await _weatherService.getWeather(
        lat: position.latitude,
        lon: position.longitude,
      );

      state = state.copyWith(
        status: OutfitStatus.idle,
        weather: weather,
        location: location,
      );
    } catch (e) {
      state = state.copyWith(
        status: OutfitStatus.error,
        error: 'Hava durumu alınamadı: $e',
      );
    }
  }

  // ── AI Kombin Üretimi ─────────────────────────────

  Future<OutfitModel?> generateOutfit() async {
    final weather = state.weather;
    final location = state.location;
    final userId = _userId;
    final items = _wardrobeItems;

    if (weather == null || location == null) {
      state = state.copyWith(
        status: OutfitStatus.error,
        error: 'Hava durumu verileri henüz yüklenmedi.',
      );
      return null;
    }

    if (userId == null) {
      state = state.copyWith(
        status: OutfitStatus.error,
        error: 'Kullanıcı oturumu bulunamadı.',
      );
      return null;
    }

    if (items.isEmpty) {
      state = state.copyWith(
        status: OutfitStatus.error,
        error: 'Gardrop boş. Önce kıyafet ekleyin.',
      );
      return null;
    }

    state = state.copyWith(
      status: OutfitStatus.loadingAI,
      clearError: true,
      clearCurrentOutfit: true,
    );

    try {
      final previousIds = {
        // Şu anki öneriyi de hariç tut
        ...?state.currentOutfit?.items.map((i) => i.id),
        // Son kayıtlı kombini de hariç tut
        if (state.history.isNotEmpty)
          ...state.history.first.items.map((i) => i.id),
      }.toList();

      final request = RecommendationRequestModel(
        userId: userId,
        location: location,
        weather: weather,
        styleProfile: _defaultStyleProfile(userId),
        wardrobeItems: items,
        previousOutfitItemIds: previousIds,
        requestedAt: DateTime.now(),
      );

      final outfit = await _recService.getRecommendation(request);

      state = state.copyWith(
        status: OutfitStatus.success,
        currentOutfit: outfit,
      );

      return outfit;
    } catch (e) {
      state = state.copyWith(
        status: OutfitStatus.error,
        error: e.toString().replaceFirst('Exception: ', ''),
      );
      return null;
    }
  }

  // ── Kaydet ────────────────────────────────────────

  Future<bool> saveOutfit(OutfitModel outfit) async {
    try {
      final saved = outfit.copyWith(isSaved: true);
      await _repo.saveOutfit(saved);
      state = state.copyWith(
        history: [saved, ...state.history],
      );
      return true;
    } catch (e) {
      state = state.copyWith(error: 'Kombin kaydedilemedi: $e');
      return false;
    }
  }

  // ── Geçmiş ────────────────────────────────────────

  Future<void> loadHistory() async {
    final userId = _userId;
    if (userId == null) return;

    state = state.copyWith(isHistoryLoading: true);
    try {
      final outfits = await _repo.getHistory(userId);
      state = state.copyWith(history: outfits, isHistoryLoading: false);
    } catch (e) {
      state = state.copyWith(
        isHistoryLoading: false,
        error: 'Geçmiş yüklenemedi: $e',
      );
    }
  }

  Future<bool> deleteFromHistory(String outfitId) async {
    try {
      await _repo.deleteOutfit(outfitId);
      state = state.copyWith(
        history: state.history.where((o) => o.id != outfitId).toList(),
      );
      return true;
    } catch (e) {
      state = state.copyWith(error: 'Kombin silinemedi: $e');
      return false;
    }
  }

  void resetOutfit() =>
      state = state.copyWith(status: OutfitStatus.idle, clearCurrentOutfit: true);

  void clearError() => state = state.copyWith(clearError: true);

  // ── Helpers ───────────────────────────────────────

  StyleProfileModel _defaultStyleProfile(String userId) => StyleProfileModel(
    userId: userId,
    gender: 'prefer_not_to_say',
    favoriteColors: const [],
    favoriteCategories: const ['tops', 'bottoms', 'shoes'],
    aestheticStyles: const ['casual', 'minimalist'],
    updatedAt: DateTime.now(),
  );
}

// ── Provider ──────────────────────────────────────────

final outfitProvider = NotifierProvider<OutfitNotifier, OutfitState>(
  OutfitNotifier.new,
);
