// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recommendation_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RecommendationRequestModelImpl _$$RecommendationRequestModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RecommendationRequestModelImpl(
      userId: json['userId'] as String,
      location:
          LocationModel.fromJson(json['location'] as Map<String, dynamic>),
      weather: WeatherModel.fromJson(json['weather'] as Map<String, dynamic>),
      styleProfile: StyleProfileModel.fromJson(
          json['styleProfile'] as Map<String, dynamic>),
      wardrobeItems: (json['wardrobeItems'] as List<dynamic>?)
              ?.map(
                  (e) => ClothingItemModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      previousOutfitItemIds: (json['previousOutfitItemIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      requestedAt: _dateTimeFromJson(json['requestedAt'] as String),
    );

Map<String, dynamic> _$$RecommendationRequestModelImplToJson(
        _$RecommendationRequestModelImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'location': instance.location,
      'weather': instance.weather,
      'styleProfile': instance.styleProfile,
      'wardrobeItems': instance.wardrobeItems,
      'previousOutfitItemIds': instance.previousOutfitItemIds,
      'requestedAt': _dateTimeToJson(instance.requestedAt),
    };
