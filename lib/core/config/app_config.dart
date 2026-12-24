import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Uygulama genelinde kullanılan merkezi yapılandırma.
/// Tüm API anahtarları ve URL'ler .env dosyasından okunur.
class AppConfig {
  AppConfig._();

  // ── Supabase ──────────────────────────────────────
  static String get supabaseUrl =>
      dotenv.env['SUPABASE_URL'] ?? _missing('SUPABASE_URL');

  static String get supabaseAnonKey =>
      dotenv.env['SUPABASE_ANON_KEY'] ?? _missing('SUPABASE_ANON_KEY');

  // ── Google Gemini ─────────────────────────────────
  static String get geminiApiKey =>
      dotenv.env['GEMINI_API_KEY'] ?? _missing('GEMINI_API_KEY');

  // ── OpenWeatherMap ────────────────────────────────
  static String get weatherApiKey =>
      dotenv.env['WEATHER_API_KEY'] ?? _missing('WEATHER_API_KEY');

  static const String weatherBaseUrl =
      'https://api.openweathermap.org/data/2.5';

  // ── Uygulama ──────────────────────────────────────
  static const String appName = 'SkyStyle';
  static const String appVersion = '1.0.0';

  static String _missing(String key) {
    throw Exception(
      '🚨 AppConfig: "$key" .env dosyasında bulunamadı!\n'
      '.env.example dosyasını kopyalayıp doldurun.',
    );
  }
}
