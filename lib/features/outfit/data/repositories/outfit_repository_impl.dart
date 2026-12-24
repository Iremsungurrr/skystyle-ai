import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/models/outfit_model.dart';
import '../../data/datasources/outfit_remote_datasource.dart';
import '../../domain/repositories/outfit_repository.dart';

final outfitRepositoryProvider = Provider<OutfitRepository>((ref) {
  final ds = ref.read(outfitRemoteDataSourceProvider);
  return OutfitRepositoryImpl(ds);
});

class OutfitRepositoryImpl implements OutfitRepository {
  OutfitRepositoryImpl(this._ds);

  final OutfitRemoteDataSource _ds;

  @override
  Future<void> saveOutfit(OutfitModel outfit) => _ds.insertOutfit(outfit);

  @override
  Future<void> updateSavedStatus(String outfitId, {required bool isSaved}) =>
      _ds.updateSavedStatus(outfitId, isSaved: isSaved);

  @override
  Future<List<OutfitModel>> getHistory(String userId, {int limit = 20}) =>
      _ds.fetchHistory(userId, limit: limit);

  @override
  Future<void> deleteOutfit(String outfitId) => _ds.deleteOutfit(outfitId);
}
