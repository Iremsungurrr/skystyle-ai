import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../utils/logger.dart';

// ── Result model ──────────────────────────────────────

class LinkProductInfo {
  const LinkProductInfo({
    this.name,
    this.imageUrl,
    this.imageBytes, // WebView JS fetch ile alınan ham görsel
    this.brand,
    this.description,
    this.sourceUrl,
  });

  final String? name;
  final String? imageUrl;
  final Uint8List? imageBytes;
  final String? brand;
  final String? description;
  final String? sourceUrl;
}

// ── Service ───────────────────────────────────────────

class LinkImportService {
  static const _supportedDomains = {
    'zara.com': 'Zara',
    'mango.com': 'Mango',
    'massimodutti.com': 'Massimo Dutti',
    'bershka.com': 'Bershka',
    'stradivarius.com': 'Stradivarius',
    'pullandbear.com': 'Pull&Bear',
    'trendyolmilla.com': 'Trendyol Milla',
  };

  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
      headers: {
        'User-Agent':
            'Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) '
            'AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 '
            'Mobile/15E148 Safari/604.1',
        'Accept':
            'text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8',
        'Accept-Language': 'tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7',
        'Accept-Encoding': 'gzip, deflate',
      },
      responseType: ResponseType.plain,
      followRedirects: true,
      maxRedirects: 5,
    ),
  );

  Future<LinkProductInfo> fetchProductInfo(String rawUrl) async {
    final url = rawUrl.trim();
    final uri = Uri.tryParse(url);
    if (uri == null || !uri.hasScheme) {
      throw Exception('Geçersiz URL formatı');
    }

    final brand = _detectBrand(uri.host);
    if (brand == null) {
      final supported = _supportedDomains.values.join(', ');
      throw Exception('Desteklenmeyen mağaza.\nDesteklenen: $supported');
    }

    AppLogger.logInfo('LinkImport: $brand → $url');

    try {
      final response = await _dio.get<String>(
        url,
        options: Options(validateStatus: (s) => s != null && s < 500),
      );

      final html = response.data ?? '';
      if (html.isEmpty) throw Exception('Sayfa içeriği boş');

      // Only parse <head> for speed
      final headEnd = html.indexOf('</head>');
      final head = headEnd > 0
          ? html.substring(0, headEnd + 7)
          : html.substring(0, html.length.clamp(0, 12000));

      final name = _parseMeta(head, property: 'og:title') ??
          _parseMeta(head, name: 'twitter:title') ??
          _parseTitle(head);
      final imageUrl = _parseMeta(head, property: 'og:image') ??
          _parseMeta(head, name: 'twitter:image');
      final description = _parseMeta(head, property: 'og:description');

      AppLogger.logInfo('LinkImport: name=$name image=$imageUrl');

      return LinkProductInfo(
        name: _cleanName(name, brand),
        imageUrl: imageUrl,
        brand: brand,
        description: description,
        sourceUrl: url,
      );
    } on DioException catch (e) {
      AppLogger.logError('LinkImport: DioException', error: e);
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw Exception('Bağlantı zaman aşımına uğradı. Tekrar deneyin.');
      }
      throw Exception('Sayfa yüklenemedi: ${e.message}');
    }
  }

  // ── Helpers ───────────────────────────────────────

  String? _detectBrand(String host) {
    for (final e in _supportedDomains.entries) {
      if (host.contains(e.key)) return e.value;
    }
    return null;
  }

  /// Parses <meta property="X" content="Y"> or <meta name="X" content="Y">
  /// in both attribute orders.
  String? _parseMeta(String html, {String? property, String? name}) {
    final attr = property != null ? 'property' : 'name';
    final val = property ?? name!;
    final escaped = RegExp.escape(val);

    final patterns = [
      RegExp(
        '<meta[^>]+$attr=["\']$escaped["\'][^>]+content=["\']([^"\']*)["\']',
        caseSensitive: false,
        dotAll: true,
      ),
      RegExp(
        '<meta[^>]+content=["\']([^"\']*)["\'][^>]+$attr=["\']$escaped["\']',
        caseSensitive: false,
        dotAll: true,
      ),
    ];

    for (final p in patterns) {
      final m = p.firstMatch(html);
      if (m != null) {
        final v = _decode(m.group(1)?.trim() ?? '');
        if (v.isNotEmpty) return v;
      }
    }
    return null;
  }

  String? _parseTitle(String html) {
    final m = RegExp(r'<title[^>]*>([^<]+)</title>', caseSensitive: false)
        .firstMatch(html);
    return m != null ? _decode(m.group(1)?.trim() ?? '') : null;
  }

  String _cleanName(String? raw, String brand) {
    if (raw == null || raw.isEmpty) return brand;
    var s = raw
        .replaceAll(
          RegExp(
            r'\s*[|\-]\s*' + RegExp.escape(brand),
            caseSensitive: false,
          ),
          '',
        )
        .trim();
    if (s.length > 80) s = s.substring(0, 80).trim();
    return s.isEmpty ? brand : s;
  }

  String _decode(String s) => s
      .replaceAll('&amp;', '&')
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll('&quot;', '"')
      .replaceAll('&#39;', "'")
      .replaceAll('&apos;', "'")
      .replaceAll('&nbsp;', ' ');
}
