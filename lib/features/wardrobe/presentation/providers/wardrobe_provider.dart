import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/auth_provider.dart';
import '../../../../shared/models/clothing_item_model.dart';
import '../../data/repositories/wardrobe_repository_impl.dart';
import '../../domain/repositories/wardrobe_repository.dart';
import '../../domain/usecases/classify_clothing_usecase.dart';

// ── Wardrobe State ────────────────────────────────────

class WardrobeState {
  const WardrobeState({
    this.items = const [],
    this.filteredCategory,
    this.isLoading = false,
    this.error,
  });

  final List<ClothingItemModel> items;
  final String? filteredCategory;
  final bool isLoading;
  final String? error;

  List<ClothingItemModel> get displayedItems => filteredCategory == null
      ? items
      : items.where((i) => i.category == filteredCategory).toList();

  WardrobeState copyWith({
    List<ClothingItemModel>? items,
    String? filteredCategory,
    bool clearFilter = false,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) =>
      WardrobeState(
        items: items ?? this.items,
        filteredCategory: clearFilter ? null : (filteredCategory ?? this.filteredCategory),
        isLoading: isLoading ?? this.isLoading,
        error: clearError ? null : (error ?? this.error),
      );
}

// ── Notifier ─────────────────────────────────────────

class WardrobeNotifier extends Notifier<WardrobeState> {
  @override
  WardrobeState build() {
    // Load items right after construction
    Future.microtask(loadItems);
    return const WardrobeState(isLoading: true);
  }

  WardrobeRepository get _repo => ref.read(wardrobeRepositoryProvider);

  String? get _userId =>
      ref.read(currentUserSyncProvider)?.id;

  Future<void> loadItems() async {
    final userId = _userId;
    if (userId == null) return;

    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final items = await _repo.getItems(userId);
      state = state.copyWith(items: items, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Gardrop yüklenemedi: $e',
      );
    }
  }

  void setFilter(String? category) {
    if (category == null || category == state.filteredCategory) {
      // Tümü'ye basıldı veya aktif filtreye tekrar basıldı → temizle
      state = state.copyWith(clearFilter: true);
    } else {
      state = state.copyWith(filteredCategory: category);
    }
  }

  Future<bool> addItem(ClothingItemModel item, {File? imageFile}) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final created = await _repo.addItem(item, imageFile: imageFile);
      state = state.copyWith(
        items: [created, ...state.items],
        isLoading: false,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Kıyafet eklenemedi: $e',
      );
      return false;
    }
  }

  Future<bool> updateItem(ClothingItemModel item, {File? imageFile}) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final updated = await _repo.updateItem(item, imageFile: imageFile);
      final newList = state.items
          .map((i) => i.id == updated.id ? updated : i)
          .toList();
      state = state.copyWith(items: newList, isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Kıyafet güncellenemedi: $e',
      );
      return false;
    }
  }

  Future<bool> deleteItem(String itemId, {String? imageUrl}) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      await _repo.deleteItem(itemId, imageUrl: imageUrl);
      final newList = state.items.where((i) => i.id != itemId).toList();
      state = state.copyWith(items: newList, isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Kıyafet silinemedi: $e',
      );
      return false;
    }
  }

  void clearError() => state = state.copyWith(clearError: true);
}

// ── Provider ─────────────────────────────────────────

final wardrobeProvider =
    NotifierProvider<WardrobeNotifier, WardrobeState>(WardrobeNotifier.new);

// ── Classification state ──────────────────────────────

class ClassificationState {
  const ClassificationState({
    this.result,
    this.isLoading = false,
    this.error,
  });

  final ClothingClassification? result;
  final bool isLoading;
  final String? error;

  ClassificationState copyWith({
    ClothingClassification? result,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) =>
      ClassificationState(
        result: result ?? this.result,
        isLoading: isLoading ?? this.isLoading,
        error: clearError ? null : (error ?? this.error),
      );
}

class ClassificationNotifier extends Notifier<ClassificationState> {
  @override
  ClassificationState build() => const ClassificationState();

  Future<void> classify(File imageFile) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final usecase = ref.read(classifyClothingUsecaseProvider);
      final result = await usecase(imageFile);
      state = state.copyWith(result: result, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'AI sınıflandırma başarısız: $e',
      );
    }
  }

  void clear() => state = const ClassificationState();
}

final classificationProvider =
    NotifierProvider<ClassificationNotifier, ClassificationState>(
  ClassificationNotifier.new,
);
