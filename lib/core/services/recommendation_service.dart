import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../shared/models/outfit_model.dart';
import '../../shared/models/recommendation_request_model.dart';
import '../config/app_config.dart';
import '../utils/logger.dart';

final recommendationServiceProvider = Provider<RecommendationService>((ref) {
  return RecommendationService();
});

class RecommendationService {
  static const _model = 'gemini-1.5-flash';
  static const _baseUrl = 'https://generativelanguage.googleapis.com/v1beta/models';

  final _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 60),
  ));

  static const _systemPrompt = '''
Sen SkyStyle uygulamasının moda yapay zeka asistanısın.
Görevin: Kullanıcının gardrobundaki kıyafetlerden, hava durumuna ve stil tercihlerine göre en uygun kombini seçmek.

Kurallar:
- Verilen gardrop kıyafetlerinin ID'lerinden seçim yap.
- Her kombinde en az 2, en fazla 5 parça olmalı.
- Hava durumuna uygun olmalı (sıcak/soğuk/yağmurlu).
- Kullanıcının stil tercihlerini göz önünde bulundur.
- Yanıtını SADECE aşağıdaki JSON formatında ver, başka hiçbir şey ekleme:

{
  "selectedItemIds": ["id1", "id2", "id3"],
  "aiExplanation": "Bu kombin hakkında Türkçe detaylı açıklama...",
  "styleNotes": ["Not 1", "Not 2", "Not 3"],
  "matchScore": 85.0,
  "weatherCompatibilityScore": 90.0,
  "styleCompatibilityScore": 80.0
}
''';

  Future<OutfitModel> getRecommendation(RecommendationRequestModel request) async {
    if (request.wardrobeItems.isEmpty) {
      throw Exception('Gardrop boş — öneri yapılamaz.');
    }

    AppLogger.logInfo('RecommendationService: Gemini çağrısı başlıyor');

    try {
      final url = '$_baseUrl/$_model:generateContent?key=${AppConfig.geminiApiKey}';

      final response = await _dio.post<Map<String, dynamic>>(
        url,
        data: {
          'contents': [
            {
              'role': 'user',
              'parts': [{'text': '$_systemPrompt\n\n${_buildUserPrompt(request)}'}],
            }
          ],
          'generationConfig': {
            'temperature': 0.7,
            'maxOutputTokens': 1500,
          },
        },
      );

      final candidates = response.data!['candidates'] as List<dynamic>;
      final parts = (candidates.first as Map<String, dynamic>)['content']['parts'] as List<dynamic>;
      final rawText = (parts.first as Map<String, dynamic>)['text'] as String;

      AppLogger.logInfo('RecommendationService: Yanıt alındı');
      return _parseResponse(_extractJson(rawText), request);
    } on DioException catch (e) {
      AppLogger.logWarning('RecommendationService: API hatası, kural tabanlı öneri kullanılıyor', error: e);
      return _ruleBasedRecommendation(request);
    } catch (e) {
      AppLogger.logWarning('RecommendationService: Hata, kural tabanlı öneri kullanılıyor', error: e);
      return _ruleBasedRecommendation(request);
    }
  }

  String _buildUserPrompt(RecommendationRequestModel req) {
    final season = _getSeason(req.requestedAt.month);
    final weather = req.weather;
    final style = req.styleProfile;

    final itemsJson = req.wardrobeItems.map((item) => {
      'id': item.id,
      'name': item.name,
      'category': item.category,
      'color': item.color,
      'seasons': item.seasons,
      'tags': item.tags,
    }).toList();

    final buffer = StringBuffer()
      ..writeln('=== HAVA DURUMU ===')
      ..writeln('Sıcaklık: ${weather.temperature.toStringAsFixed(1)}°C')
      ..writeln('Hissedilen: ${weather.feelsLike.toStringAsFixed(1)}°C')
      ..writeln('Durum: ${weather.weatherDescription}')
      ..writeln('Nem: ${weather.humidity.toInt()}%')
      ..writeln('Rüzgar: ${weather.windSpeed.toStringAsFixed(1)} m/s')
      ..writeln('Yağış ihtimali: ${(weather.precipitationProbability * 100).toInt()}%')
      ..writeln()
      ..writeln('=== MEVSİM ===')
      ..writeln(season)
      ..writeln()
      ..writeln('=== KULLANICI STİL PROFİLİ ===')
      ..writeln('Cinsiyet: ${style.gender}')
      ..writeln('Favori renkler: ${style.favoriteColors.join(', ')}')
      ..writeln('Estetik stiller: ${style.aestheticStyles.join(', ')}')
      ..writeln()
      ..writeln('=== GARDROP (${req.wardrobeItems.length} parça) ===')
      ..writeln(jsonEncode(itemsJson));

    final previousIds = req.previousOutfitItemIds;
    if (previousIds.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln("=== TEKRAR ÖNERME (son kombinde kullanılan ID'ler) ===")
        ..writeln(previousIds.join(', '));
    }

    buffer.writeln('\nYukarıdaki bilgilere göre en iyi kombini seç ve sadece JSON formatında yanıtla.');
    return buffer.toString();
  }

  OutfitModel _parseResponse(String rawJson, RecommendationRequestModel request) {
    final Map<String, dynamic> data;
    try {
      data = jsonDecode(rawJson) as Map<String, dynamic>;
    } catch (e) {
      throw Exception('AI yanıtı parse edilemedi: $e');
    }

    final selectedIds = (data['selectedItemIds'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList() ??
        [];

    final selectedItems = request.wardrobeItems
        .where((item) => selectedIds.contains(item.id))
        .toList();

    if (selectedItems.isEmpty) throw Exception('AI geçerli kıyafet seçmedi.');

    return OutfitModel(
      id: const Uuid().v4(),
      userId: request.userId,
      items: selectedItems,
      weather: request.weather,
      location: request.location,
      matchScore: _toDouble(data['matchScore']),
      weatherCompatibilityScore: _toDouble(data['weatherCompatibilityScore']),
      styleCompatibilityScore: _toDouble(data['styleCompatibilityScore']),
      aiExplanation: data['aiExplanation'] as String? ?? '',
      styleNotes: (data['styleNotes'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      isSaved: false,
      createdAt: DateTime.now(),
    );
  }

  String _extractJson(String text) {
    final block = RegExp(r'```(?:json)?\s*([\s\S]*?)\s*```').firstMatch(text);
    if (block != null) return block.group(1)!.trim();
    final s = text.indexOf('{');
    final e = text.lastIndexOf('}');
    if (s != -1 && e != -1) return text.substring(s, e + 1);
    return text.trim();
  }

  double _toDouble(dynamic v) {
    if (v == null) return 0.0;
    if (v is double) return v;
    if (v is int) return v.toDouble();
    if (v is String) return double.tryParse(v) ?? 0.0;
    return 0.0;
  }

  String _getSeason(int month) {
    if (month >= 3 && month <= 5) return 'İlkbahar';
    if (month >= 6 && month <= 8) return 'Yaz';
    if (month >= 9 && month <= 11) return 'Sonbahar';
    return 'Kış';
  }

  // ── Rule-based fallback ───────────────────────────

  OutfitModel _ruleBasedRecommendation(RecommendationRequestModel request) {
    final items = List.of(request.wardrobeItems)..shuffle();
    final temp = request.weather.feelsLike;
    final month = request.requestedAt.month;
    final season = _getSeasonKey(month);
    final previous = request.previousOutfitItemIds.toSet();

    List<T> pick<T>(List<T> list) => list.isEmpty ? [] : [list.first];

    // Season filter
    List filtered(String cat) => items
        .where((i) =>
            i.category == cat &&
            !previous.contains(i.id) &&
            (i.seasons.isEmpty || i.seasons.contains(season)))
        .toList();

    // Fallback: önce season+previous filtreli, sonra sadece season, sonra hepsi
    List anyOf(String cat) {
      final s = filtered(cat);
      if (s.isNotEmpty) return s;
      final noPrev = items.where((i) => i.category == cat && !previous.contains(i.id)).toList();
      if (noPrev.isNotEmpty) return noPrev;
      // Tüm ürünler previous'taysa yine de bir şey seç (son gardroptan)
      return items.where((i) => i.category == cat).toList();
    }

    final tops = anyOf('tops');
    final bottoms = anyOf('bottoms');
    final dresses = anyOf('dresses');
    final shoes = anyOf('shoes');
    final outerwear = anyOf('outerwear');
    final accessories = anyOf('accessories');
    final bags = anyOf('bags');

    final selected = <dynamic>[];

    // Core outfit
    if (dresses.isNotEmpty && temp > 16) {
      selected.addAll(pick(dresses));
    } else {
      selected.addAll(pick(tops));
      selected.addAll(pick(bottoms));
    }

    // Outerwear based on temperature
    if (temp < 18 && outerwear.isNotEmpty) selected.addAll(pick(outerwear));

    // Shoes
    selected.addAll(pick(shoes));

    // Accessories / bags if outfit is small
    if (selected.length < 3) {
      selected.addAll(pick(accessories));
      selected.addAll(pick(bags));
    }

    // If still empty, just take any 3 items
    if (selected.isEmpty) {
      selected.addAll(items.take(3));
    }

    final explanation = _buildExplanation(temp, season, request.weather.weatherDescription);
    final notes = _buildStyleNotes(temp, season);

    return OutfitModel(
      id: const Uuid().v4(),
      userId: request.userId,
      items: selected.cast(),
      weather: request.weather,
      location: request.location,
      matchScore: 80,
      weatherCompatibilityScore: 85,
      styleCompatibilityScore: 78,
      aiExplanation: explanation,
      styleNotes: notes,
      isSaved: false,
      createdAt: DateTime.now(),
    );
  }

  String _getSeasonKey(int month) {
    if (month >= 3 && month <= 5) return 'spring';
    if (month >= 6 && month <= 8) return 'summer';
    if (month >= 9 && month <= 11) return 'autumn';
    return 'winter';
  }

  String _buildExplanation(double temp, String season, String weatherDesc) {
    final tempStr = temp.toStringAsFixed(0);
    if (temp >= 28) {
      return 'Bugün $tempStr°C ile oldukça sıcak bir hava var ($weatherDesc). '
          'Hafif ve nefes alan parçalar seçtim. '
          'Bu kombin sıcaklıkta rahat etmeni sağlarken şık görünmeni de garanti ediyor.';
    } else if (temp >= 20) {
      return 'Bugün $tempStr°C ile güzel, ılık bir hava var ($weatherDesc). '
          'Katmanlı giyinmene gerek yok; bu kombin gün boyu konfor sağlayacak.';
    } else if (temp >= 13) {
      return 'Bugün $tempStr°C ile serin bir hava mevcut ($weatherDesc). '
          'Üst katman eklemen iyi olabilir. '
          'Bu kombin hem sıcak tutar hem de günlük şıklığını korur.';
    } else if (temp >= 5) {
      return 'Bugün $tempStr°C ile soğuk bir hava var ($weatherDesc). '
          'Katmanlı giyinmeni önerdim. '
          'Seçtiğim parçalar hem seni ısıtacak hem de combine uyum sağlayacak.';
    } else {
      return 'Bugün $tempStr°C ile çok soğuk bir hava var ($weatherDesc). '
          'Sıcak tutan parçaları ön plana aldım. '
          'Bu kombin soğuk havada seni koruyacak ve şık görünmeni sağlayacak.';
    }
  }

  List<String> _buildStyleNotes(double temp, String season) {
    final notes = <String>[];
    if (temp < 10) notes.add('Atkı veya bere ekleyebilirsin.');
    if (temp > 25) notes.add('Güneş gözlüğü unutma!');
    if (season == 'autumn' || season == 'spring') {
      notes.add('Hava değişken olabilir, yanına ince bir ceket al.');
    }
    notes.add('Renk uyumuna dikkat ederek aksesuarla tamamlayabilirsin.');
    return notes;
  }
}
