import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../shared/models/clothing_item_model.dart';
import '../providers/wardrobe_provider.dart';

class EditClothingItemScreen extends ConsumerStatefulWidget {
  const EditClothingItemScreen({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<EditClothingItemScreen> createState() =>
      _EditClothingItemScreenState();
}

class _EditClothingItemScreenState
    extends ConsumerState<EditClothingItemScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _brandController;
  late final TextEditingController _notesController;
  late final TextEditingController _colorController;

  ClothingItemModel? _item;
  File? _newImage;
  late String _category;
  late List<String> _seasons;
  bool _isSaving = false;
  bool _isDeleting = false;

  static const _seasonOptions = [
    ('İlkbahar', 'spring', Icons.local_florist_rounded),
    ('Yaz', 'summer', Icons.wb_sunny_rounded),
    ('Sonbahar', 'autumn', Icons.eco_rounded),
    ('Kış', 'winter', Icons.ac_unit_rounded),
  ];

  static const _categoryOptions = [
    ('Üst', 'tops'),
    ('Alt', 'bottoms'),
    ('Elbise', 'dresses'),
    ('Dış Giyim', 'outerwear'),
    ('Ayakkabı', 'shoes'),
    ('Aksesuar', 'accessories'),
    ('Çanta', 'bags'),
  ];

  @override
  void initState() {
    super.initState();
    _item = ref
        .read(wardrobeProvider)
        .items
        .where((i) => i.id == widget.itemId)
        .firstOrNull;

    _nameController = TextEditingController(text: _item?.name ?? '');
    _brandController = TextEditingController(text: _item?.brand ?? '');
    _notesController = TextEditingController(text: _item?.notes ?? '');
    _colorController = TextEditingController(text: _item?.color ?? '');
    _category = _item?.category ?? 'tops';
    _seasons = List.from(_item?.seasons ?? []);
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

    if (_item == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Kıyafet Düzenle')),
        body: const Center(child: Text('Kıyafet bulunamadı.')),
      );
    }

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
          'Düzenle',
          style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline_rounded, color: AppColors.error),
            onPressed: _isDeleting ? null : _confirmDelete,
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
              // ── Image ──────────────────────────────
              _EditImageSection(
                existingUrl: _item!.imageUrl,
                newImage: _newImage,
                onPickImage: _pickImage,
              ).animate().fadeIn(duration: 400.ms),

              const SizedBox(height: 24),

              // ── Name ───────────────────────────────
              _Field(
                label: 'Kıyafet Adı *',
                child: TextFormField(
                  controller: _nameController,
                  decoration: _deco(context, 'Kıyafet adı'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Ad zorunlu' : null,
                ),
              ).animate().fadeIn(delay: 80.ms, duration: 400.ms),

              const SizedBox(height: 16),

              // ── Category ───────────────────────────
              _Field(
                label: 'Kategori',
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _categoryOptions.map((entry) {
                    final (label, value) = entry;
                    final isSelected = _category == value;
                    return GestureDetector(
                      onTap: () => setState(() => _category = value),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.forCategory(value).withOpacity(0.3),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.outline,
                          ),
                        ),
                        child: Text(
                          label,
                          style: AppTextStyles.labelSmall.copyWith(
                            color: isSelected
                                ? Colors.white
                                : AppColors.textSecondary,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ).animate().fadeIn(delay: 120.ms, duration: 400.ms),

              const SizedBox(height: 16),

              // ── Color ──────────────────────────────
              _Field(
                label: 'Renk *',
                child: TextFormField(
                  controller: _colorController,
                  decoration: _deco(context, 'Örn: Beyaz'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Renk zorunlu' : null,
                ),
              ).animate().fadeIn(delay: 160.ms, duration: 400.ms),

              const SizedBox(height: 16),

              // ── Seasons ────────────────────────────
              _Field(
                label: 'Mevsimler',
                child: Row(
                  children: _seasonOptions.map((entry) {
                    final (label, value, icon) = entry;
                    final isSelected = _seasons.contains(value);
                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          final updated = List<String>.from(_seasons);
                          isSelected
                              ? updated.remove(value)
                              : updated.add(value);
                          setState(() => _seasons = updated);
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
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.outline,
                            ),
                          ),
                          child: Column(
                            children: [
                              Icon(icon,
                                  size: 20,
                                  color: isSelected
                                      ? AppColors.primary
                                      : AppColors.textTertiary),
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
                ),
              ).animate().fadeIn(delay: 200.ms, duration: 400.ms),

              const SizedBox(height: 16),

              // ── Brand ──────────────────────────────
              _Field(
                label: 'Marka',
                child: TextFormField(
                  controller: _brandController,
                  decoration: _deco(context, 'Örn: Zara'),
                ),
              ).animate().fadeIn(delay: 240.ms, duration: 400.ms),

              const SizedBox(height: 16),

              // ── Notes ──────────────────────────────
              _Field(
                label: 'Notlar',
                child: TextFormField(
                  controller: _notesController,
                  decoration: _deco(context, 'Bakım talimatları...'),
                  maxLines: 2,
                ),
              ).animate().fadeIn(delay: 280.ms, duration: 400.ms),

              const SizedBox(height: 32),

              GradientButton(
                label: 'Değişiklikleri Kaydet',
                isLoading: _isSaving,
                onPressed: _save,
              ).animate().fadeIn(delay: 320.ms, duration: 400.ms),
            ],
          ),
        ),
      ),
    );
  }

  // ── Actions ───────────────────────────────────────

  Future<void> _pickImage() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.camera_alt_rounded),
            title: const Text('Kamera'),
            onTap: () => Navigator.pop(context, ImageSource.camera),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library_rounded),
            title: const Text('Galeri'),
            onTap: () => Navigator.pop(context, ImageSource.gallery),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
    if (source == null) return;

    final picker = ImagePicker();
    final xFile = await picker.pickImage(
        source: source, imageQuality: 90, maxWidth: 1080);
    if (xFile == null) return;

    setState(() => _newImage = File(xFile.path));
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    final updated = _item!.copyWith(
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
      updatedAt: DateTime.now(),
    );

    final success = await ref
        .read(wardrobeProvider.notifier)
        .updateItem(updated, imageFile: _newImage);

    setState(() => _isSaving = false);

    if (!mounted) return;
    if (success) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Kıyafet güncellendi!'),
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

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Kıyafeti Sil'),
        content: Text('${_item!.name} silinecek. Emin misiniz?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('İptal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Sil', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _isDeleting = true);
    await ref
        .read(wardrobeProvider.notifier)
        .deleteItem(_item!.id, imageUrl: _item!.imageUrl);
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  InputDecoration _deco(BuildContext context, String hint) => InputDecoration(
        hintText: hint,
        hintStyle:
            AppTextStyles.bodySmall.copyWith(color: AppColors.textTertiary),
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

// ── Edit Image Section ────────────────────────────────

class _EditImageSection extends StatelessWidget {
  const _EditImageSection({
    required this.existingUrl,
    required this.newImage,
    required this.onPickImage,
  });

  final String? existingUrl;
  final File? newImage;
  final VoidCallback onPickImage;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPickImage,
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColors.surfaceVariant,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (newImage != null)
                Image.file(newImage!, fit: BoxFit.cover)
              else if (existingUrl != null && existingUrl!.isNotEmpty)
                CachedNetworkImage(imageUrl: existingUrl!, fit: BoxFit.cover)
              else
                const Center(
                  child: Icon(Icons.add_photo_alternate_outlined,
                      size: 48, color: AppColors.textTertiary),
                ),
              Positioned(
                bottom: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.85),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.edit_rounded,
                      size: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Field Wrapper ─────────────────────────────────────

class _Field extends StatelessWidget {
  const _Field({required this.label, required this.child});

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
