import 'dart:io';

import '../../../../shared/models/clothing_item_model.dart';

abstract interface class WardrobeRepository {
  Future<List<ClothingItemModel>> getItems(String userId);
  Future<List<ClothingItemModel>> getItemsByCategory(
    String userId,
    String category,
  );
  Future<ClothingItemModel> addItem(ClothingItemModel item, {File? imageFile});
  Future<ClothingItemModel> updateItem(ClothingItemModel item, {File? imageFile});
  Future<void> deleteItem(String itemId, {String? imageUrl});
}
