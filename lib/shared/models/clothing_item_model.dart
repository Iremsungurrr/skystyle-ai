import 'package:freezed_annotation/freezed_annotation.dart';

part 'clothing_item_model.freezed.dart';
part 'clothing_item_model.g.dart';

DateTime _dateTimeFromJson(String value) => DateTime.parse(value);
String _dateTimeToJson(DateTime value) => value.toIso8601String();

@freezed
class ClothingItemModel with _$ClothingItemModel {
  const factory ClothingItemModel({
    required String id,
    required String userId,
    required String name,

    /// Accepted values: 'tops', 'bottoms', 'shoes', 'accessories', 'outerwear'
    required String category,

    required String color,
    String? secondaryColor,

    /// Accepted values: 'spring', 'summer', 'autumn', 'winter'
    @Default([]) List<String> seasons,

    String? imageUrl,
    String? thumbnailUrl,
    String? brand,
    String? notes,
    String? sourceUrl,

    @Default([]) List<String> tags,

    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime createdAt,

    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime updatedAt,
  }) = _ClothingItemModel;

  factory ClothingItemModel.fromJson(Map<String, dynamic> json) =>
      _$ClothingItemModelFromJson(json);
}
