// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outfit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OutfitModelImpl _$$OutfitModelImplFromJson(Map<String, dynamic> json) =>
    _$OutfitModelImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      items: (json['items'] as List<dynamic>?)
              ?.map(
                  (e) => ClothingItemModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      weather: WeatherModel.fromJson(json['weather'] as Map<String, dynamic>),
      location:
          LocationModel.fromJson(json['location'] as Map<String, dynamic>),
      matchScore: (json['matchScore'] as num?)?.toDouble() ?? 0.0,
      weatherCompatibilityScore:
          (json['weatherCompatibilityScore'] as num?)?.toDouble() ?? 0.0,
      styleCompatibilityScore:
          (json['styleCompatibilityScore'] as num?)?.toDouble() ?? 0.0,
      aiExplanation: json['aiExplanation'] as String? ?? '',
      styleNotes: (json['styleNotes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      isSaved: json['isSaved'] as bool? ?? false,
      createdAt: _dateTimeFromJson(json['createdAt'] as String),
    );

Map<String, dynamic> _$$OutfitModelImplToJson(_$OutfitModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'items': instance.items,
      'weather': instance.weather,
      'location': instance.location,
      'matchScore': instance.matchScore,
      'weatherCompatibilityScore': instance.weatherCompatibilityScore,
      'styleCompatibilityScore': instance.styleCompatibilityScore,
      'aiExplanation': instance.aiExplanation,
      'styleNotes': instance.styleNotes,
      'isSaved': instance.isSaved,
      'createdAt': _dateTimeToJson(instance.createdAt),
    };
