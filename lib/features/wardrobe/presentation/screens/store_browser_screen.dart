import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../../core/services/link_import_service.dart' show LinkProductInfo;
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
// ── Store config ──────────────────────────────────────

class StoreConfig {
  const StoreConfig({
    required this.name,
    required this.url,
    required this.color,
    required this.initial,
  });

  final String name;
  final String url;
  final Color color;
  final String initial;
}

const kSupportedStores = [
  StoreConfig(
    name: 'Zara',
    url: 'https://www.zara.com/tr/',
    color: Color(0xFF1A1A1A),
    initial: 'Z',
  ),
  StoreConfig(
    name: 'Mango',
    url: 'https://shop.mango.com/tr',
    color: Color(0xFF8B6914),
    initial: 'M',
  ),
  StoreConfig(
    name: 'Bershka',
    url: 'https://www.bershka.com/tr',
    color: Color(0xFF2D2D6E),
    initial: 'B',
  ),
  StoreConfig(
    name: 'Stradivarius',
    url: 'https://www.stradivarius.com/tr',
    color: Color(0xFF6B3A2A),
    initial: 'S',
  ),
  StoreConfig(
    name: 'Pull&Bear',
    url: 'https://www.pullandbear.com/tr',
    color: Color(0xFF1B5E20),
    initial: 'P',
  ),
  StoreConfig(
    name: 'Massimo Dutti',
    url: 'https://www.massimodutti.com/tr',
    color: Color(0xFF37474F),
    initial: 'MD',
  ),
  StoreConfig(
    name: 'Trendyol Milla',
    url: 'https://www.trendyolmilla.com/',
    color: Color(0xFFC62828),
    initial: 'TM',
  ),
];

// ── Store Selection Screen ────────────────────────────

class StoreSelectionScreen extends StatelessWidget {
  const StoreSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkBackground : AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Mağaza Seç',
          style:
              AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
            child: Text(
              'Mağazayı seç, ürünü bul ve "Gardrop\'a Ekle" butonuna bas.',
              style: AppTextStyles.bodySmall
                  .copyWith(color: AppColors.textTertiary),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.6,
              ),
              itemCount: kSupportedStores.length,
              itemBuilder: (ctx, i) {
                final store = kSupportedStores[i];
                return _StoreTile(
                  store: store,
                  onTap: () {
                    final nav = Navigator.of(context);
                    nav.push(
                      MaterialPageRoute<LinkProductInfo>(
                        builder: (_) => StoreBrowserScreen(store: store),
                      ),
                    ).then((info) {
                      if (info != null) nav.pop(info);
                    });
                  },
                ).animate().fadeIn(
                      delay: Duration(milliseconds: i * 60),
                      duration: 300.ms,
                    );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ── Store Tile ────────────────────────────────────────

class _StoreTile extends StatelessWidget {
  const _StoreTile({required this.store, required this.onTap});

  final StoreConfig store;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: store.color,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: store.color.withValues(alpha: 0.4),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Background initial letter (decorative)
            Positioned(
              right: -8,
              bottom: -12,
              child: Text(
                store.initial,
                style: TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.w900,
                  color: Colors.white.withValues(alpha: 0.08),
                  letterSpacing: -2,
                ),
              ),
            ),
            // Store name + arrow
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      store.initial,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          store.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white70,
                        size: 12,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Store Browser Screen ──────────────────────────────

class StoreBrowserScreen extends StatefulWidget {
  const StoreBrowserScreen({super.key, required this.store});

  final StoreConfig store;

  @override
  State<StoreBrowserScreen> createState() => _StoreBrowserScreenState();
}

class _StoreBrowserScreenState extends State<StoreBrowserScreen> {
  late final WebViewController _controller;
  int _loadingProgress = 0;
  bool _isLoading = true;
  bool _isImporting = false;
  String _currentUrl = '';
  Completer<String>? _imageCompleter;
  // Ana WebView'ı görsel URL'sine geçici olarak yönlendiriyoruz
  bool _isCapturingImage = false;
  String? _productUrl; // capture sırasında ürün sayfasını saklar

  @override
  void initState() {
    super.initState();
    _currentUrl = widget.store.url;
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setUserAgent(
        'Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) '
        'AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 '
        'Mobile/15E148 Safari/604.1',
      )
      ..addJavaScriptChannel(
        'ImageCapture',
        onMessageReceived: (msg) {
          final preview = msg.message.length > 120
              ? '${msg.message.substring(0, 120)}…'
              : msg.message;
          debugPrint('📸 ImageCapture ← "$preview"');
          // DBG: mesajları sadece log içindir, completer'ı tamamlamaz
          if (msg.message.startsWith('DBG:')) return;
          if (_imageCompleter != null && !_imageCompleter!.isCompleted) {
            _imageCompleter!.complete(msg.message);
          }
        },
      )
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (p) => setState(() {
            _loadingProgress = p;
            _isLoading = p < 100;
          }),
          onPageStarted: (url) => setState(() {
            _currentUrl = url;
            _isLoading = true;
          }),
          onPageFinished: (url) async {
            setState(() {
              _currentUrl = url;
              _isLoading = false;
            });
            if (_isCapturingImage) {
              // Görsel URL'sindeyiz → same-origin fetch → blob → FileReader → data URL
              // Canvas yerine fetch kullanıyoruz: DOM'a bağımlılık yok, CORS sorunu yok.
              debugPrint('📸 onPageFinished(capture): $url');
              await _controller.runJavaScript(r'''
                (function() {
                  ImageCapture.postMessage('DBG:fetch_start');
                  fetch(location.href, {credentials:'include'})
                    .then(function(r) {
                      ImageCapture.postMessage('DBG:status_' + r.status);
                      return r.blob();
                    })
                    .then(function(blob) {
                      ImageCapture.postMessage('DBG:blob_size_' + blob.size);
                      var reader = new FileReader();
                      reader.onload  = function() { ImageCapture.postMessage(reader.result); };
                      reader.onerror = function() { ImageCapture.postMessage('ERR:reader'); };
                      reader.readAsDataURL(blob);
                    })
                    .catch(function(e) { ImageCapture.postMessage('ERR:fetch:' + e.toString()); });
                })();
              ''');
              return;
            }
            _controller.runJavaScript(
              'document.documentElement.style.webkitOverflowScrolling="touch";'
              'document.body.style.webkitOverflowScrolling="touch";'
              'document.documentElement.style.overscrollBehavior="auto";',
            );
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.store.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: widget.store.color,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
          onPressed: () async {
            if (await _controller.canGoBack()) {
              await _controller.goBack();
            } else if (mounted) {
              Navigator.of(context).pop();
            }
          },
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.store.name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),
            Text(
              _shortUrl(_currentUrl),
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: 10,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded, size: 20),
            onPressed: () => _controller.reload(),
          ),
          IconButton(
            icon: const Icon(Icons.close_rounded, size: 20),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: _isLoading
              ? LinearProgressIndicator(
                  value: _loadingProgress / 100,
                  backgroundColor: Colors.white24,
                  color: Colors.white,
                  minHeight: 3,
                )
              : const SizedBox(height: 3),
        ),
      ),
      // FAB, body içinde Stack ile overlay — Scaffold FAB yerine
      // Bu sayede WebView'in altındaki touch alanı bloke olmaz
      body: Stack(
        children: [
          WebViewWidget(
            controller: _controller,
            // iOS: WKWebView kendi scroll'unu native halleder, gesture ekleme
            // Android: VerticalDrag + HorizontalDrag gerekli yoksa touch event gelmiyor
            gestureRecognizers: Platform.isAndroid
                ? <Factory<OneSequenceGestureRecognizer>>{
                    Factory<VerticalDragGestureRecognizer>(
                      () => VerticalDragGestureRecognizer(),
                    ),
                    Factory<HorizontalDragGestureRecognizer>(
                      () => HorizontalDragGestureRecognizer(),
                    ),
                  }
                : <Factory<OneSequenceGestureRecognizer>>{},
          ),
          Positioned(
            bottom: MediaQuery.of(context).padding.bottom + 16,
            left: 32,
            right: 32,
            child: _ImportFab(
              isImporting: _isImporting,
              onPressed: _importCurrentPage,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _importCurrentPage() async {
    if (_currentUrl.isEmpty || _isImporting) return;
    setState(() => _isImporting = true);

    try {
      final title = await _jsExtract(
        '(document.querySelector(\'meta[property="og:title"]\')?.getAttribute("content"))'
        '|| document.title'
        '|| ""',
      );

      final uri = Uri.tryParse(_currentUrl);
      final brand = _brandFromHost(uri?.host ?? '');

      if (brand == null) {
        final supported = _brandDomains.values.join(', ');
        throw Exception('Desteklenmeyen mağaza.\nDesteklenen: $supported');
      }

      // Görsel: WebView oturumu aktifken JS fetch ile base64 olarak al.
      // HttpClient ile dışarıdan istek atmak CDN'i bypass edemez.
      final imageBytes = await _fetchImageBytesViaJs();

      final info = LinkProductInfo(
        name: _cleanTitle(title, brand),
        imageBytes: imageBytes,
        brand: brand,
        sourceUrl: _currentUrl,
      );

      if (!mounted) return;

      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => _ImportConfirmSheet(
          info: info,
          onConfirm: () {
            Navigator.of(context).pop();
            Navigator.of(context).pop(info);
          },
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) setState(() => _isImporting = false);
    }
  }

  /// Ana WebView'ı görsel URL'sine yönlendirir → same-origin fetch capture → geri döner.
  Future<Uint8List?> _fetchImageBytesViaJs() async {
    // 1. OG image URL'yi mevcut sayfadan çek
    final ogUrl = await _jsExtract(
      '(document.querySelector(\'meta[property="og:image"]\')?.getAttribute("content"))'
      '|| (document.querySelector(\'meta[name="twitter:image"]\')?.getAttribute("content"))'
      '|| ""',
    );
    debugPrint('📸 _fetchImageBytesViaJs: ogUrl = $ogUrl');
    if (ogUrl == null || ogUrl.isEmpty) {
      debugPrint('📸 ogUrl boş, görsel alınamıyor');
      return null;
    }

    // 2. Ana WebView'ı görsel URL'sine yönlendir
    // onPageFinished _isCapturingImage == true olduğunda fetch capture çalıştırır
    _productUrl = _currentUrl;
    _isCapturingImage = true;
    _imageCompleter = Completer<String>();
    debugPrint('📸 WebView görsel URL\'sine yönlendiriliyor…');

    await _controller.loadRequest(Uri.parse(ogUrl));

    final dataUrl = await _imageCompleter!.future
        .timeout(const Duration(seconds: 25), onTimeout: () {
      debugPrint('📸 ImageCapture TIMEOUT (25s)');
      return '';
    });
    _imageCompleter = null;
    _isCapturingImage = false;
    debugPrint('📸 dataUrl alındı: ${dataUrl.length} char, başlangıç: ${dataUrl.substring(0, dataUrl.length.clamp(0, 40))}');

    // 3. Ürün sayfasına geri dön
    if (_productUrl != null) {
      unawaited(_controller.loadRequest(Uri.parse(_productUrl!)));
      _productUrl = null;
    }

    final bytes = _decodeDataUrl(dataUrl);
    debugPrint('📸 decode sonucu: ${bytes?.length ?? "null"} byte');
    return bytes;
  }

  Uint8List? _decodeDataUrl(String dataUrl) {
    if (!dataUrl.startsWith('data:')) return null;
    final comma = dataUrl.indexOf(',');
    if (comma == -1) return null;
    try {
      return base64Decode(dataUrl.substring(comma + 1));
    } catch (_) {
      return null;
    }
  }

  /// WebView'daki sayfadan JS ile değer çeker, null/boş ise null döner.
  Future<String?> _jsExtract(String expression) async {
    try {
      final result =
          await _controller.runJavaScriptReturningResult(expression);
      final s = result.toString().trim();
      if (s == 'null' || s == 'undefined' || s == '""' || s.isEmpty) {
        return null;
      }
      if (s.startsWith('"') && s.endsWith('"')) {
        return s.substring(1, s.length - 1).replaceAll(r'\"', '"');
      }
      return s;
    } catch (_) {
      return null;
    }
  }

  static const _brandDomains = {
    'zara.com': 'Zara',
    'mango.com': 'Mango',
    'massimodutti.com': 'Massimo Dutti',
    'bershka.com': 'Bershka',
    'stradivarius.com': 'Stradivarius',
    'pullandbear.com': 'Pull&Bear',
    'trendyolmilla.com': 'Trendyol Milla',
  };

  String? _brandFromHost(String host) {
    for (final e in _brandDomains.entries) {
      if (host.contains(e.key)) return e.value;
    }
    return null;
  }

  String _cleanTitle(String? raw, String brand) {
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

  String _shortUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.host + (uri.path.length > 1 ? uri.path : '');
    } catch (_) {
      return url;
    }
  }
}

// ── Import FAB ────────────────────────────────────────

class _ImportFab extends StatelessWidget {
  const _ImportFab({required this.isImporting, required this.onPressed});

  final bool isImporting;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: isImporting ? null : onPressed,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 6,
      icon: isImporting
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: Colors.white,
              ),
            )
          : const Icon(Icons.add_shopping_cart_rounded),
      label: Text(
        isImporting ? 'Çekiliyor...' : 'Gardrop\'a Ekle',
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      ),
    )
        .animate()
        .scale(
          begin: const Offset(0.8, 0.8),
          end: const Offset(1, 1),
          duration: 350.ms,
          curve: Curves.easeOutBack,
        )
        .fadeIn(duration: 250.ms);
  }
}

// ── Import Confirm Sheet ──────────────────────────────

class _ImportConfirmSheet extends StatelessWidget {
  const _ImportConfirmSheet({required this.info, required this.onConfirm});

  final LinkProductInfo info;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(
        24,
        16,
        24,
        24 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              if (info.brand != null)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    info.brand!,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  info.name ?? 'Ürün',
                  style: AppTextStyles.titleSmall
                      .copyWith(fontWeight: FontWeight.w600),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Bu ürün gardrobuna eklenecek. Forma yönlendirileceksin.',
            style: AppTextStyles.bodySmall
                .copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textSecondary,
                    side: const BorderSide(color: AppColors.outline),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('İptal'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: FilledButton.icon(
                  onPressed: onConfirm,
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('Gardrop\'a Ekle'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
