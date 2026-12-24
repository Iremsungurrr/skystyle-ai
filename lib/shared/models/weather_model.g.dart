// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WeatherModelImpl _$$WeatherModelImplFromJson(Map<String, dynamic> json) =>
    _$WeatherModelImpl(
      temperature: (json['temperature'] as num).toDouble(),
      feelsLike: (json['feelsLike'] as num).toDouble(),
      humidity: (json['humidity'] as num).toDouble(),
      windSpeed: (json['windSpeed'] as num).toDouble(),
      weatherCode: (json['weatherCode'] as num).toInt(),
      weatherDescription: json['weatherDescription'] as String,
      weatherIcon: json['weatherIcon'] as String,
      precipitationProbability:
          (json['precipitationProbability'] as num).toDouble(),
      location: json['location'] as String,
      fetchedAt: _dateTimeFromJson(json['fetchedAt'] as String),
    );

Map<String, dynamic> _$$WeatherModelImplToJson(_$WeatherModelImpl instance) =>
    <String, dynamic>{
      'temperature': instance.temperature,
      'feelsLike': instance.feelsLike,
      'humidity': instance.humidity,
      'windSpeed': instance.windSpeed,
      'weatherCode': instance.weatherCode,
      'weatherDescription': instance.weatherDescription,
      'weatherIcon': instance.weatherIcon,
      'precipitationProbability': instance.precipitationProbability,
      'location': instance.location,
      'fetchedAt': _dateTimeToJson(instance.fetchedAt),
    };
