import 'package:freezed_annotation/freezed_annotation.dart';

import 'clothing_item_model.dart';
import 'location_model.dart';
import 'style_profile_model.dart';
import 'weather_model.dart';

part 'recommendation_request_model.freezed.dart';
part 'recommendation_request_model.g.dart';

DateTime _dateTimeFromJson(String value) => DateTime.parse(value);
String _dateTimeToJson(DateTime value) => value.toIso8601String();

@freezed
class RecommendationRequestModel with _$RecommendationRequestModel {
  const factory RecommendationRequestModel({
    required String userId,
    required LocationModel location,
    required WeatherModel weather,
    required StyleProfileModel styleProfile,

    @Default([]) List<ClothingItemModel> wardrobeItems,

    /// Item IDs from previous outfits — used to avoid recommending duplicates.
    @Default([]) List<String> previousOutfitItemIds,

    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime requestedAt,
  }) = _RecommendationRequestModel;

  factory RecommendationRequestModel.fromJson(Map<String, dynamic> json) =>
      _$RecommendationRequestModelFromJson(json);
}
