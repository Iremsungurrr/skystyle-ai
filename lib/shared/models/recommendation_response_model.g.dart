// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recommendation_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RecommendationResponseModelImpl _$$RecommendationResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RecommendationResponseModelImpl(
      success: json['success'] as bool,
      outfit: json['outfit'] == null
          ? null
          : OutfitModel.fromJson(json['outfit'] as Map<String, dynamic>),
      errorMessage: json['errorMessage'] as String?,
      processingTimeMs: (json['processingTimeMs'] as num?)?.toInt() ?? 0,
      respondedAt: _dateTimeFromJson(json['respondedAt'] as String),
    );

Map<String, dynamic> _$$RecommendationResponseModelImplToJson(
        _$RecommendationResponseModelImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'outfit': instance.outfit,
      'errorMessage': instance.errorMessage,
      'processingTimeMs': instance.processingTimeMs,
      'respondedAt': _dateTimeToJson(instance.respondedAt),
    };
