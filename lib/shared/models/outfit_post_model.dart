import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'outfit_post_model.freezed.dart';
part 'outfit_post_model.g.dart';

DateTime _dateTimeFromJson(String value) => DateTime.parse(value);
String _dateTimeToJson(DateTime value) => value.toIso8601String();

@freezed
class OutfitPostModel with _$OutfitPostModel {
  const factory OutfitPostModel({
    required String id,
    required String userId,
    String? userName,
    String? userAvatarUrl,
    String? imageUrl,
    String? caption,
    @Default([]) List<String> tags,
    @Default(0) int likeCount,
    @Default(0) int saveCount,
    @Default(false) bool isLiked,
    @Default(false) bool isSaved,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime createdAt,
  }) = _OutfitPostModel;

  factory OutfitPostModel.fromJson(Map<String, dynamic> json) =>
      _$OutfitPostModelFromJson(json);
}
