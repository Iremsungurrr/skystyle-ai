import 'package:freezed_annotation/freezed_annotation.dart';

import 'clothing_item_model.dart';
import 'location_model.dart';
import 'weather_model.dart';

part 'outfit_model.freezed.dart';
part 'outfit_model.g.dart';

DateTime _dateTimeFromJson(String value) => DateTime.parse(value);
String _dateTimeToJson(DateTime value) => value.toIso8601String();

@freezed
class OutfitModel with _$OutfitModel {
  const factory OutfitModel({
    required String id,
    required String userId,

    @Default([]) List<ClothingItemModel> items,

    required WeatherModel weather,
    required LocationModel location,

    /// Overall outfit score, range 0–100.
    @Default(0.0) double matchScore,

    /// Weather compatibility score, range 0–100.
    @Default(0.0) double weatherCompatibilityScore,

    /// Style compatibility score, range 0–100.
    @Default(0.0) double styleCompatibilityScore,

    @Default('') String aiExplanation,

    @Default([]) List<String> styleNotes,

    @Default(false) bool isSaved,

    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime createdAt,
  }) = _OutfitModel;

  factory OutfitModel.fromJson(Map<String, dynamic> json) =>
      _$OutfitModelFromJson(json);
}
