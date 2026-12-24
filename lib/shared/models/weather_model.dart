import 'package:freezed_annotation/freezed_annotation.dart';

part 'weather_model.freezed.dart';
part 'weather_model.g.dart';

DateTime _dateTimeFromJson(String value) => DateTime.parse(value);
String _dateTimeToJson(DateTime value) => value.toIso8601String();

@freezed
class WeatherModel with _$WeatherModel {
  const factory WeatherModel({
    required double temperature,
    required double feelsLike,
    required double humidity,
    required double windSpeed,

    /// WMO weather interpretation code.
    required int weatherCode,

    required String weatherDescription,

    /// Emoji representation of the current weather.
    required String weatherIcon,

    required double precipitationProbability,
    required String location,

    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime fetchedAt,
  }) = _WeatherModel;

  factory WeatherModel.fromJson(Map<String, dynamic> json) =>
      _$WeatherModelFromJson(json);

  // ---------------------------------------------------------------------------
  // Static helpers
  // ---------------------------------------------------------------------------

  /// Returns a human-readable description for WMO weather interpretation codes.
  static String getWeatherDescription(int code) {
    switch (code) {
      case 0:
        return 'Clear sky';
      case 1:
        return 'Mainly clear';
      case 2:
        return 'Partly cloudy';
      case 3:
        return 'Overcast';
      case 45:
        return 'Fog';
      case 48:
        return 'Icy fog';
      case 51:
        return 'Light drizzle';
      case 53:
        return 'Moderate drizzle';
      case 55:
        return 'Dense drizzle';
      case 61:
        return 'Slight rain';
      case 63:
        return 'Moderate rain';
      case 65:
        return 'Heavy rain';
      case 71:
        return 'Slight snow fall';
      case 73:
        return 'Moderate snow fall';
      case 75:
        return 'Heavy snow fall';
      case 80:
        return 'Slight rain showers';
      case 81:
        return 'Moderate rain showers';
      case 82:
        return 'Violent rain showers';
      case 95:
        return 'Thunderstorm';
      case 96:
        return 'Thunderstorm with slight hail';
      case 99:
        return 'Thunderstorm with heavy hail';
      default:
        return 'Unknown';
    }
  }

  /// Returns an emoji matching the WMO weather interpretation code.
  static String getWeatherEmoji(int code) {
    switch (code) {
      case 0:
        return '☀️';
      case 1:
        return '🌤️';
      case 2:
        return '⛅';
      case 3:
        return '☁️';
      case 45:
        return '🌫️';
      case 48:
        return '🌫️';
      case 51:
        return '🌦️';
      case 53:
        return '🌦️';
      case 55:
        return '🌧️';
      case 61:
        return '🌧️';
      case 63:
        return '🌧️';
      case 65:
        return '🌧️';
      case 71:
        return '🌨️';
      case 73:
        return '🌨️';
      case 75:
        return '❄️';
      case 80:
        return '🌦️';
      case 81:
        return '🌧️';
      case 82:
        return '⛈️';
      case 95:
        return '⛈️';
      case 96:
        return '⛈️';
      case 99:
        return '⛈️';
      default:
        return '🌡️';
    }
  }
}
