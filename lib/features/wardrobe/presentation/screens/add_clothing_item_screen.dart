import 'dart:io';
import 'dart:typed_data' show BytesBuilder;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/providers/auth_provider.dart';
import '../../../../core/services/link_import_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../shared/models/clothing_item_model.dart';
import '../providers/wardrobe_provider.dart';
import '../widgets/link_import_bottom_sheet.dart';
import 'store_browser_screen.dart';

class AddClothingItemScreen extends ConsumerStatefulWidget {
  const AddClothingItemScreen({super.key, this.initialImport});

  final LinkProductInfo? initialImport;

  @override
  ConsumerState<AddClothingItemScreen> createState() =>
      _AddClothingItemScreenState();
}

class _AddClothingItemScreenState
    extends ConsumerState<AddClothingItemScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _brandController = TextEditingController();
  final _notesController = TextEditingController();
  final _colorController = TextEditingController();

  File? _pickedImage;
  String? _importedImageUrl; // mağaza/link import'tan gelen uzak URL
  String? _sourceUrl; // mağaza ürün sayfası linki
  String _category = 'tops';
  List<String> _seasons = [];
  List<String> _tags = [];
  bool _isSaving = false;
  bool _isDownloadingImage = false; // mağaza görseli indiriliyor
  bool _categoryManuallySet = false; // kullanıcı el ile kategori seçti mi

  @override
  void initState() {
    super.initState();
    // Pre-fill if launched from store browser or link import
    final imp = widget.initialImport;
    if (imp != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _applyLinkImport(imp));
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _brandController.dispose();
    _notesController.dispose();
    _colorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final classState = ref.watch(classificationProvider);

    // Apply AI results to form fields once
    ref.listen<ClassificationState>(classificationProvider, (prev, next) {
      if (next.result != null && prev?.result == null) {
        final r = next.result!;
        // Sadece boş alanları doldur; kullanıcının el ile girdiği verileri ezme
        if (_nameController.text.isEmpty) _nameController.text = r.name;
        if (_brandController.text.isEmpty) _brandController.text = r.brand ?? '';
        if (_colorController.text.isEmpty) _colorController.text = r.color;
        setState(() {
          // Kullanıcı el ile kategori seçmediyse AI önerisini uygula
          if (!_categoryManuallySet) _category = r.category;
          if (_seasons.isEmpty) _seasons = List.from(r.seasons);
          if (_tags.isEmpty) _tags = List.from(r.tags);
        });
      }
    });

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
          'Kıyafet Ekle',
          style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.storefront_rounded, color: AppColors.primary),
            tooltip: 'Mağazada Gez',
            onPressed: _openStoreBrowser,
          ),
          IconButton(
            icon: const Icon(Icons.link_rounded, color: AppColors.primary),
            tooltip: 'Link ile ekle',
            onPressed: () => LinkImportBottomSheet.show(
              context,
              onImport: _applyLinkImport,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── Image Picker ───────────────────────
              _ImagePickerSection(
                image: _pickedImage,
                imageUrl: _importedImageUrl,
                isClassifying: classState.isLoading || _isDownloadingImage,
                isDownloadingImage: _isDownloadingImage,
                onPickImage: _pickImage,
              ).animate().fadeIn(duration: 400.ms),

              if (classState.error != null) ...[
                const SizedBox(height: 8),
                Text(
                  classState.error!,
                  style: AppTextStyles.bodySmall
                      .copyWith(color: AppColors.error),
                  textAlign: TextAlign.center,
                ),
              ],

              const SizedBox(height: 24),

              // ── Name ───────────────────────────────
              _FormSection(
                label: 'Kıyafet Adı *',
                child: TextFormField(
                  controller: _nameController,
                  decoration: _inputDecoration('Örn: Beyaz Pamuk Gömlek'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Ad zorunlu' : null,
                  textCapitalization: TextCapitalization.words,
                ),
              ).animate().fadeIn(delay: 100.ms, duration: 400.ms),

              const SizedBox(height: 16),

              // ── Category ───────────────────────────
              _FormSection(
                label: 'Kategori *',
                child: _CategorySelector(
                  selected: _category,
                  onChanged: (v) => setState(() {
                    _category = v;
                    _categoryManuallySet = true;
                  }),
                ),
              ).animate().fadeIn(delay: 150.ms, duration: 400.ms),

              const SizedBox(height: 16),

              // ── Color ──────────────────────────────
              _FormSection(
                label: 'Renk *',
                child: TextFormField(
                  controller: _colorController,
                  decoration: _inputDecoration('Örn: Beyaz, Lacivert'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Renk zorunlu' : null,
                ),
              ).animate().fadeIn(delay: 200.ms, duration: 400.ms),

              const SizedBox(height: 16),

              // ── Seasons ────────────────────────────
              _FormSection(
                label: 'Mevsimler',
                child: _SeasonSelector(
                  selected: _seasons,
                  onChanged: (v) => setState(() => _seasons = v),
                ),
              ).animate().fadeIn(delay: 250.ms, duration: 400.ms),

              const SizedBox(height: 16),

              // ── Brand ──────────────────────────────
              _FormSection(
                label: 'Marka (opsiyonel)',
                child: TextFormField(
                  controller: _brandController,
                  decoration: _inputDecoration('Örn: Zara, H&M'),
                ),
              ).animate().fadeIn(delay: 300.ms, duration: 400.ms),

              const SizedBox(height: 16),

              // ── Notes ──────────────────────────────
              _FormSection(
                label: 'Notlar (opsiyonel)',
                child: TextFormField(
                  controller: _notesController,
                  decoration: _inputDecoration('Bakım talimatları, satın alım notu...'),
                  maxLines: 2,
                ),
              ).animate().fadeIn(delay: 350.ms, duration: 400.ms),

              const SizedBox(height: 32),

              // ── Save Button ────────────────────────
              GradientButton(
                label: _isDownloadingImage
                    ? 'Fotoğraf İndiriliyor...'
                    : 'Gardrop\'a Ekle',
                isLoading: _isSaving || _isDownloadingImage,
                icon: const Icon(Icons.add_rounded, color: Colors.white),
                onPressed: (_isSaving || _isDownloadingImage) ? null : _save,
              ).animate().fadeIn(delay: 400.ms, duration: 400.ms),
            ],
          ),
        ),
      ),
    );
  }

  // ── Actions ───────────────────────────────────────

  void _applyLinkImport(LinkProductInfo info) {
    debugPrint('🖼️ _applyLinkImport: imageBytes=${info.imageBytes?.length}, imageUrl=${info.imageUrl}');
    if (info.name != null) _nameController.text = info.name!;
    if (info.brand != null) _brandController.text = info.brand!;
    if (info.sourceUrl != null) _sourceUrl = info.sourceUrl;

    if (info.imageBytes != null && info.imageBytes!.isNotEmpty) {
      // WebView JS fetch ile byte'lar zaten elimizde → doğrudan dosyaya yaz
      debugPrint('🖼️ _saveBytesAsImage çağrılıyor (${info.imageBytes!.length} byte)');
      _saveBytesAsImage(info.imageBytes!);
    } else if (info.imageUrl != null) {
      // Fallback: HTTP ile indir (link import akışı için)
      setState(() => _importedImageUrl = info.imageUrl);
      _downloadImportedImage(info.imageUrl!);
    } else {
      debugPrint('🖼️ imageBytes da imageUrl da null — görsel yok');
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Ürün bilgileri formu doldurdu. Formu tamamlayıp kaydedin.'),
        backgroundColor: AppColors.success,
        duration: Duration(seconds: 3),
      ),
    );
  }

  Future<void> _saveBytesAsImage(List<int> bytes) async {
    debugPrint('🖼️ _saveBytesAsImage: mounted=$mounted, bytes=${bytes.length}');
    if (!mounted) return;
    setState(() => _isDownloadingImage = true);
    try {
      // path_provider yerine dart:io native temp dir (iOS 26 beta uyumlu)
      final path = '${Directory.systemTemp.path}/import_${DateTime.now().millisecondsSinceEpoch}.jpg';
      debugPrint('🖼️ dosyaya yazılıyor: $path');
      final file = File(path);
      await file.writeAsBytes(bytes);
      debugPrint('🖼️ yazıldı, mounted=$mounted');
      if (!mounted) return;
      setState(() {
        _pickedImage = file;
        _importedImageUrl = null;
        _isDownloadingImage = false;
      });
      debugPrint('🖼️ _pickedImage set edildi ✓');
      ref.read(classificationProvider.notifier).classify(file);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Fotoğraf hazır! Formu tamamlayıp kaydedebilirsin.'),
          backgroundColor: AppColors.success,
          duration: Duration(seconds: 2),
        ),
      );
    } catch (e, st) {
      debugPrint('🖼️ _saveBytesAsImage HATA: $e\n$st');
      if (mounted) setState(() => _isDownloadingImage = false);
    }
  }

  Future<void> _downloadImportedImage(String url) async {
    if (!mounted) return;
    setState(() {
      _isDownloadingImage = true;
    });
    try {
      final uri = Uri.parse(url);
      final client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 15);
      final request = await client.getUrl(uri);
      request.headers
        ..set(HttpHeaders.userAgentHeader,
            'Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) '
            'AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1')
        ..set(HttpHeaders.acceptHeader, 'image/webp,image/apng,image/*,*/*;q=0.8')
        ..set(HttpHeaders.refererHeader, '${uri.scheme}://${uri.host}');
      final response = await request.close();
      if (response.statusCode != 200) {
        client.close();
        if (mounted) setState(() => _isDownloadingImage = false);
        return;
      }
      final builder = BytesBuilder(copy: false);
      await for (final chunk in response) {
        builder.add(chunk);
      }
      final bytes = builder.toBytes();
      client.close();
      if (bytes.length < 500) {
        if (mounted) setState(() => _isDownloadingImage = false);
        return;
      }
      final file = File(
        '${Directory.systemTemp.path}/import_${DateTime.now().millisecondsSinceEpoch}.jpg',
      );
      await file.writeAsBytes(bytes);
      if (!mounted) return;
      setState(() {
        _pickedImage = file;
        _importedImageUrl = null;
        _isDownloadingImage = false;
      });
      // Galeri seçimiyle aynı davranış: AI sınıflandırma başlat
      ref.read(classificationProvider.notifier).classify(file);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Fotoğraf hazır! Formu tamamlayıp kaydedebilirsin.'),
          backgroundColor: AppColors.success,
          duration: Duration(seconds: 2),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _isDownloadingImage = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Mağaza görseli indirilemedi. Galeriden fotoğraf ekleyebilirsin.',
          ),
          backgroundColor: AppColors.error,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  Future<void> _openStoreBrowser() async {
    final info = await Navigator.of(context).push<LinkProductInfo>(
      MaterialPageRoute(
        builder: (_) => const StoreSelectionScreen(),
        fullscreenDialog: true,
      ),
    );
    if (info != null && mounted) _applyLinkImport(info);
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final xFile = await picker.pickImage(
      source: source,
      imageQuality: 90,
      maxWidth: 1080,
    );
    if (xFile == null) return;

    final file = File(xFile.path);
    setState(() => _pickedImage = file);

    // Trigger AI classification
    ref.read(classificationProvider.notifier).classify(file);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final userId = ref.read(currentUserSyncProvider)?.id;
    if (userId == null) return;

    setState(() => _isSaving = true);

    final item = ClothingItemModel(
      id: const Uuid().v4(),
      userId: userId,
      name: _nameController.text.trim(),
      category: _category,
      color: _colorController.text.trim(),
      seasons: _seasons,
      brand: _brandController.text.trim().isNotEmpty
          ? _brandController.text.trim()
          : null,
      notes: _notesController.text.trim().isNotEmpty
          ? _notesController.text.trim()
          : null,
      tags: _tags,
      imageUrl: null,
      sourceUrl: _sourceUrl,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final success = await ref
        .read(wardrobeProvider.notifier)
        .addItem(item, imageFile: _pickedImage);

    setState(() => _isSaving = false);

    if (!mounted) return;
    if (success) {
      ref.read(classificationProvider.notifier).clear();
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Kıyafet gardrobuna eklendi!'),
          backgroundColor: AppColors.success,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            ref.read(wardrobeProvider).error ?? 'Bir hata oluştu.',
          ),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  InputDecoration _inputDecoration(String hint) => InputDecoration(
        hintText: hint,
        hintStyle: AppTextStyles.bodySmall.copyWith(
          color: AppColors.textTertiary,
        ),
        filled: true,
        fillColor: Theme.of(context).brightness == Brightness.dark
            ? AppColors.darkSurfaceVariant
            : AppColors.surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      );
}

// ── Image Picker Section ──────────────────────────────

class _ImagePickerSection extends StatelessWidget {
  const _ImagePickerSection({
    required this.image,
    required this.isClassifying,
    required this.onPickImage,
    this.imageUrl,
    this.isDownloadingImage = false,
  });

  final File? image;
  final String? imageUrl;
  final bool isClassifying;
  final bool isDownloadingImage;
  final Future<void> Function(ImageSource) onPickImage;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: EdgeInsets.zero,
      borderRadius: 20,
      child: Column(
        children: [
          // Preview
          Container(
            height: 220,
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(20)),
              color: AppColors.surfaceVariant,
            ),
            child: ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(20)),
              child: isDownloadingImage
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(color: AppColors.primary),
                          SizedBox(height: 12),
                          Text('Fotoğraf indiriliyor...'),
                        ],
                      ),
                    )
                  : image != null
                      ? Image.file(image!, fit: BoxFit.cover,
                          width: double.infinity)
                      : const _ImagePlaceholder(),
            ),
          ),

          // AI Classifying indicator
          if (isDownloadingImage)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Mağaza görseli indiriliyor...',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            )
          else if (isClassifying)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'AI kıyafeti analiz ediyor...',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: _PickerButton(
                      icon: Icons.camera_alt_rounded,
                      label: 'Kamera',
                      onTap: () => onPickImage(ImageSource.camera),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _PickerButton(
                      icon: Icons.photo_library_rounded,
                      label: 'Galeri',
                      onTap: () => onPickImage(ImageSource.gallery),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.add_photo_alternate_outlined,
            size: 56,
            color: AppColors.textTertiary,
          ),
          const SizedBox(height: 8),
          Text(
            'Fotoğraf ekle',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'AI otomatik sınıflandıracak',
            style: AppTextStyles.labelSmall.copyWith(
              color: AppColors.primary,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _PickerButton extends StatelessWidget {
  const _PickerButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        side: const BorderSide(color: AppColors.primary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}

// ── Form Section ──────────────────────────────────────

class _FormSection extends StatelessWidget {
  const _FormSection({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.labelMedium.copyWith(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        child,
      ],
    );
  }
}

// ── Category Selector ─────────────────────────────────

class _CategorySelector extends StatelessWidget {
  const _CategorySelector({
    required this.selected,
    required this.onChanged,
  });

  final String selected;
  final ValueChanged<String> onChanged;

  static const _options = [
    ('Üst', 'tops'),
    ('Alt', 'bottoms'),
    ('Elbise', 'dresses'),
    ('Dış Giyim', 'outerwear'),
    ('Ayakkabı', 'shoes'),
    ('Aksesuar', 'accessories'),
    ('Çanta', 'bags'),
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _options.map((entry) {
        final (label, value) = entry;
        final isSelected = selected == value;
        final color = AppColors.forCategory(value);

        return GestureDetector(
          onTap: () => onChanged(value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : color.withOpacity(0.3),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.outline,
              ),
            ),
            child: Text(
              label,
              style: AppTextStyles.labelSmall.copyWith(
                color: isSelected ? Colors.white : AppColors.textSecondary,
                fontWeight:
                    isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ── Season Selector ───────────────────────────────────

class _SeasonSelector extends StatelessWidget {
  const _SeasonSelector({
    required this.selected,
    required this.onChanged,
  });

  final List<String> selected;
  final ValueChanged<List<String>> onChanged;

  static const _options = [
    ('İlkbahar', 'spring', Icons.local_florist_rounded),
    ('Yaz', 'summer', Icons.wb_sunny_rounded),
    ('Sonbahar', 'autumn', Icons.eco_rounded),
    ('Kış', 'winter', Icons.ac_unit_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: _options.map((entry) {
        final (label, value, icon) = entry;
        final isSelected = selected.contains(value);

        return Expanded(
          child: GestureDetector(
            onTap: () {
              final updated = List<String>.from(selected);
              if (isSelected) {
                updated.remove(value);
              } else {
                updated.add(value);
              }
              onChanged(updated);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: const EdgeInsets.only(right: 6),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primaryContainer
                    : AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color:
                      isSelected ? AppColors.primary : AppColors.outline,
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    icon,
                    size: 20,
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.textTertiary,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    style: AppTextStyles.labelSmall.copyWith(
                      fontSize: 10,
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.textSecondary,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
