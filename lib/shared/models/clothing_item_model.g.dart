// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clothing_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ClothingItemModelImpl _$$ClothingItemModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ClothingItemModelImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      color: json['color'] as String,
      secondaryColor: json['secondaryColor'] as String?,
      seasons: (json['seasons'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      imageUrl: json['imageUrl'] as String?,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      brand: json['brand'] as String?,
      notes: json['notes'] as String?,
      sourceUrl: json['sourceUrl'] as String?,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      createdAt: _dateTimeFromJson(json['createdAt'] as String),
      updatedAt: _dateTimeFromJson(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$ClothingItemModelImplToJson(
        _$ClothingItemModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'name': instance.name,
      'category': instance.category,
      'color': instance.color,
      'secondaryColor': instance.secondaryColor,
      'seasons': instance.seasons,
      'imageUrl': instance.imageUrl,
      'thumbnailUrl': instance.thumbnailUrl,
      'brand': instance.brand,
      'notes': instance.notes,
      'sourceUrl': instance.sourceUrl,
      'tags': instance.tags,
      'createdAt': _dateTimeToJson(instance.createdAt),
      'updatedAt': _dateTimeToJson(instance.updatedAt),
    };
