// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'style_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StyleProfileModelImpl _$$StyleProfileModelImplFromJson(
        Map<String, dynamic> json) =>
    _$StyleProfileModelImpl(
      userId: json['userId'] as String,
      gender: json['gender'] as String,
      favoriteColors: (json['favoriteColors'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      favoriteCategories: (json['favoriteCategories'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      aestheticStyles: (json['aestheticStyles'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      updatedAt: _dateTimeFromJson(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$StyleProfileModelImplToJson(
        _$StyleProfileModelImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'gender': instance.gender,
      'favoriteColors': instance.favoriteColors,
      'favoriteCategories': instance.favoriteCategories,
      'aestheticStyles': instance.aestheticStyles,
      'updatedAt': _dateTimeToJson(instance.updatedAt),
    };
