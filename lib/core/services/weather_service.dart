import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/models/location_model.dart';
import '../../shared/models/weather_model.dart';
import '../config/app_config.dart';
import '../utils/logger.dart';

final weatherServiceProvider = Provider<WeatherService>((ref) {
  return WeatherService();
});

class WeatherService {
  WeatherService() : _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  final Dio _dio;

  Future<WeatherModel> getWeather({
    required double lat,
    required double lon,
  }) async {
    try {
      AppLogger.logInfo('WeatherService: $lat,$lon için hava durumu alınıyor');

      final response = await _dio.get(
        '${AppConfig.weatherBaseUrl}/weather',
        queryParameters: {
          'lat': lat,
          'lon': lon,
          'appid': AppConfig.weatherApiKey,
          'units': 'metric',
          'lang': 'tr',
        },
      );

      final data = response.data as Map<String, dynamic>;
      final main = data['main'] as Map<String, dynamic>;
      final wind = data['wind'] as Map<String, dynamic>? ?? {};
      final weatherList = data['weather'] as List<dynamic>;
      final weatherInfo = weatherList.first as Map<String, dynamic>;
      final weatherId = (weatherInfo['id'] as num).toInt();

      final precipProbability = _extractPrecipProbability(data);

      return WeatherModel(
        temperature: (main['temp'] as num).toDouble(),
        feelsLike: (main['feels_like'] as num).toDouble(),
        humidity: (main['humidity'] as num).toDouble(),
        windSpeed: (wind['speed'] as num?)?.toDouble() ?? 0.0,
        weatherCode: weatherId,
        weatherDescription: weatherInfo['description'] as String? ??
            WeatherModel.getWeatherDescription(weatherId),
        weatherIcon: WeatherModel.getWeatherEmoji(weatherId),
        precipitationProbability: precipProbability,
        location: '${data['name']}, ${(data['sys'] as Map)['country']}',
        fetchedAt: DateTime.now(),
      );
    } on DioException catch (e) {
      AppLogger.logError('WeatherService: Dio hatası', error: e);
      throw Exception('Hava durumu alınamadı: ${e.message}');
    } catch (e) {
      AppLogger.logError('WeatherService: Beklenmedik hata', error: e);
      throw Exception('Hava durumu alınamadı: $e');
    }
  }

  double _extractPrecipProbability(Map<String, dynamic> data) {
    final rain = data['rain'] as Map<String, dynamic>?;
    final snow = data['snow'] as Map<String, dynamic>?;
    if (rain != null || snow != null) return 0.8;
    final weatherList = data['weather'] as List<dynamic>;
    final id = (weatherList.first['id'] as num).toInt();
    if (id >= 200 && id < 700) return 0.9;
    return 0.05;
  }
}

final locationWeatherProvider = FutureProvider.family<WeatherModel, LocationModel>(
  (ref, location) async {
    final service = ref.read(weatherServiceProvider);
    return service.getWeather(lat: location.latitude, lon: location.longitude);
  },
);
