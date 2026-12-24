import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/utils/logger.dart';

// ── Result model ─────────────────────────────────────

class ClothingClassification {
  const ClothingClassification({
    required this.name,
    required this.category,
    required this.color,
    this.secondaryColor,
    required this.seasons,
    this.brand,
    this.tags = const [],
  });

  final String name;
  final String category;
  final String color;
  final String? secondaryColor;
  final List<String> seasons;
  final String? brand;
  final List<String> tags;

  ClothingClassification copyWith({
    String? name,
    String? category,
    String? color,
    String? secondaryColor,
    List<String>? seasons,
    String? brand,
    List<String>? tags,
  }) =>
      ClothingClassification(
        name: name ?? this.name,
        category: category ?? this.category,
        color: color ?? this.color,
        secondaryColor: secondaryColor ?? this.secondaryColor,
        seasons: seasons ?? this.seasons,
        brand: brand ?? this.brand,
        tags: tags ?? this.tags,
      );
}

// ── Provider ─────────────────────────────────────────

final classifyClothingUsecaseProvider = Provider<ClassifyClothingUsecase>((ref) {
  return ClassifyClothingUsecase();
});

// ── Use Case ─────────────────────────────────────────

class ClassifyClothingUsecase {
  static const _model = 'gemini-1.5-flash';
  static const _baseUrl = 'https://generativelanguage.googleapis.com/v1beta/models';

  static const _systemPrompt = '''
Sen bir moda asistanısın. Kullanıcının yüklediği kıyafet fotoğrafını analiz edip
aşağıdaki JSON formatında yanıt ver. Sadece JSON döndür, başka hiçbir şey ekleme.

{
  "name": "Kıyafet adı (Türkçe, kısa)",
  "category": "tops | bottoms | shoes | accessories | outerwear | dresses | bags",
  "color": "Baskın renk adı (Türkçe)",
  "secondary_color": "İkincil renk varsa (Türkçe), yoksa null",
  "seasons": ["spring","summer","autumn","winter"] listesinden uygun olanlar,
  "brand": "Marka varsa (İngilizce), yoksa null",
  "tags": ["stil etiketi1", "stil etiketi2"] (max 4, Türkçe)
}
''';

  final _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 60),
  ));

  Future<ClothingClassification> call(File imageFile) async {
    AppLogger.logInfo('ClassifyClothing: başlatıldı → ${imageFile.path}');

    try {
      final bytes = await imageFile.readAsBytes();
      final base64Image = base64Encode(bytes);
      final ext = imageFile.path.split('.').last.toLowerCase();
      final mimeType = ext == 'png' ? 'image/png' : 'image/jpeg';

      final url = '$_baseUrl/$_model:generateContent?key=${AppConfig.geminiApiKey}';

      final response = await _dio.post<Map<String, dynamic>>(
        url,
        data: {
          'contents': [
            {
              'role': 'user',
              'parts': [
                {
                  'inlineData': {
                    'mimeType': mimeType,
                    'data': base64Image,
                  },
                },
                {'text': '$_systemPrompt\n\nBu kıyafeti analiz et ve JSON formatında sınıflandır.'},
              ],
            }
          ],
          'generationConfig': {
            'maxOutputTokens': 600,
          },
        },
      );

      final candidates = response.data!['candidates'] as List<dynamic>;
      final parts = (candidates.first as Map<String, dynamic>)['content']['parts'] as List<dynamic>;
      final jsonText = (parts.first as Map<String, dynamic>)['text'] as String;

      AppLogger.logInfo('ClassifyClothing: yanıt → $jsonText');
      return _parseResponse(jsonText);
    } catch (e) {
      AppLogger.logWarning('ClassifyClothing: hata', error: e);
      return const ClothingClassification(
        name: 'Kıyafet',
        category: 'tops',
        color: 'Belirsiz',
        seasons: ['spring', 'summer', 'autumn', 'winter'],
      );
    }
  }

  ClothingClassification _parseResponse(String jsonText) {
    try {
      final map = json.decode(jsonText) as Map<String, dynamic>;

      final seasons = (map['seasons'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [];
      final tags = (map['tags'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [];

      return ClothingClassification(
        name: map['name'] as String? ?? 'Kıyafet',
        category: _normalizeCategory(map['category'] as String? ?? 'tops'),
        color: map['color'] as String? ?? 'Belirsiz',
        secondaryColor: map['secondary_color'] as String?,
        seasons: seasons,
        brand: map['brand'] as String?,
        tags: tags,
      );
    } catch (e) {
      AppLogger.logWarning('ClassifyClothing: parse hatası', error: e);
      return const ClothingClassification(
        name: 'Kıyafet',
        category: 'tops',
        color: 'Belirsiz',
        seasons: ['spring', 'summer', 'autumn', 'winter'],
      );
    }
  }

  String _normalizeCategory(String raw) {
    const valid = {
      'tops', 'bottoms', 'shoes', 'accessories', 'outerwear', 'dresses', 'bags'
    };
    final lower = raw.toLowerCase().trim();
    return valid.contains(lower) ? lower : 'tops';
  }
}
