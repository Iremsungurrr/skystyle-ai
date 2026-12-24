import 'package:freezed_annotation/freezed_annotation.dart';

part 'style_profile_model.freezed.dart';
part 'style_profile_model.g.dart';

DateTime _dateTimeFromJson(String value) => DateTime.parse(value);
String _dateTimeToJson(DateTime value) => value.toIso8601String();

@freezed
class StyleProfileModel with _$StyleProfileModel {
  const factory StyleProfileModel({
    required String userId,

    /// Accepted values: 'male', 'female', 'non-binary', 'prefer_not_to_say'
    required String gender,

    @Default([]) List<String> favoriteColors,

    /// Accepted values: 'tops', 'bottoms', 'shoes', 'accessories', 'outerwear'
    @Default([]) List<String> favoriteCategories,

    /// Accepted values: 'casual', 'formal', 'streetwear', 'bohemian',
    /// 'minimalist', 'sporty', 'vintage'
    @Default([]) List<String> aestheticStyles,

    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime updatedAt,
  }) = _StyleProfileModel;

  factory StyleProfileModel.fromJson(Map<String, dynamic> json) =>
      _$StyleProfileModelFromJson(json);
}
