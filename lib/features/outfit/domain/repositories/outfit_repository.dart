import '../../../../shared/models/outfit_model.dart';

abstract interface class OutfitRepository {
  Future<void> saveOutfit(OutfitModel outfit);
  Future<void> updateSavedStatus(String outfitId, {required bool isSaved});
  Future<List<OutfitModel>> getHistory(String userId, {int limit = 20});
  Future<void> deleteOutfit(String outfitId);
}
