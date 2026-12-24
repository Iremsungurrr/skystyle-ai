import 'package:freezed_annotation/freezed_annotation.dart';

import 'outfit_model.dart';

part 'recommendation_response_model.freezed.dart';
part 'recommendation_response_model.g.dart';

DateTime _dateTimeFromJson(String value) => DateTime.parse(value);
String _dateTimeToJson(DateTime value) => value.toIso8601String();

@freezed
class RecommendationResponseModel with _$RecommendationResponseModel {
  const factory RecommendationResponseModel({
    required bool success,
    OutfitModel? outfit,
    String? errorMessage,
    @Default(0) int processingTimeMs,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime respondedAt,
  }) = _RecommendationResponseModel;

  factory RecommendationResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RecommendationResponseModelFromJson(json);
}
