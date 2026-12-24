import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/link_import_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../providers/link_import_provider.dart';

class LinkImportBottomSheet extends ConsumerStatefulWidget {
  const LinkImportBottomSheet({super.key, required this.onImport});

  final void Function(LinkProductInfo info) onImport;

  static Future<void> show(
    BuildContext context, {
    required void Function(LinkProductInfo info) onImport,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => LinkImportBottomSheet(onImport: onImport),
    );
  }

  @override
  ConsumerState<LinkImportBottomSheet> createState() =>
      _LinkImportBottomSheetState();
}

class _LinkImportBottomSheetState
    extends ConsumerState<LinkImportBottomSheet> {
  final _urlController = TextEditingController();
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _urlController.addListener(
      () => setState(() => _hasText = _urlController.text.isNotEmpty),
    );
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => ref.read(linkImportProvider.notifier).clear(),
    );
  }

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(linkImportProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final viewInsets = MediaQuery.of(context).viewInsets;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(24, 16, 24, 24 + viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Handle bar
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
          const SizedBox(height: 20),

          // Title
          Text(
            'Mağaza Linki ile Ekle',
            style: AppTextStyles.titleMedium
                .copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            'Zara · Mango · Bershka · Stradivarius · Pull&Bear · Massimo Dutti · Trendyol Milla',
            style: AppTextStyles.bodySmall
                .copyWith(color: AppColors.textTertiary),
          ),
          const SizedBox(height: 20),

          // URL input row
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _urlController,
                  decoration: InputDecoration(
                    hintText: 'https://www.zara.com/...',
                    hintStyle: AppTextStyles.bodySmall
                        .copyWith(color: AppColors.textTertiary),
                    filled: true,
                    fillColor: isDark
                        ? AppColors.darkSurfaceVariant
                        : AppColors.surfaceVariant,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    prefixIcon: const Icon(
                      Icons.link_rounded,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    suffixIcon: _hasText
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded, size: 18),
                            onPressed: () {
                              _urlController.clear();
                              ref.read(linkImportProvider.notifier).clear();
                            },
                          )
                        : null,
                  ),
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.go,
                  onSubmitted: (_) => _fetchUrl(),
                  autocorrect: false,
                  enableSuggestions: false,
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed:
                    _hasText && !state.isLoading ? _fetchUrl : null,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  disabledBackgroundColor:
                      AppColors.primary.withValues(alpha: 0.4),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: state.isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.search_rounded,
                        size: 20, color: Colors.white),
              ),
            ],
          ),

          // Error banner
          if (state.error != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.errorContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.error_outline_rounded,
                      color: AppColors.error, size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      state.error!,
                      style: AppTextStyles.bodySmall
                          .copyWith(color: AppColors.error),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 250.ms),
          ],

          // Product preview
          if (state.result != null) ...[
            const SizedBox(height: 16),
            _ProductPreview(
              info: state.result!,
              onImport: () {
                widget.onImport(state.result!);
                Navigator.of(context).pop();
              },
            )
                .animate()
                .fadeIn(duration: 400.ms)
                .slideY(
                  begin: 0.15,
                  end: 0,
                  duration: 300.ms,
                  curve: Curves.easeOut,
                ),
          ],
        ],
      ),
    );
  }

  void _fetchUrl() {
    final url = _urlController.text.trim();
    if (url.isEmpty) return;
    FocusScope.of(context).unfocus();
    ref.read(linkImportProvider.notifier).fetchFromUrl(url);
  }
}

// ── Product Preview ───────────────────────────────────

class _ProductPreview extends StatelessWidget {
  const _ProductPreview({required this.info, required this.onImport});

  final LinkProductInfo info;
  final VoidCallback onImport;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outline),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Product image
          if (info.imageUrl != null)
            SizedBox(
              height: 200,
              child: CachedNetworkImage(
                imageUrl: info.imageUrl!,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(
                  color: AppColors.surfaceVariant,
                  child: const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                errorWidget: (_, __, ___) => Container(
                  height: 80,
                  color: AppColors.surfaceVariant,
                  child: const Icon(
                    Icons.image_not_supported_outlined,
                    color: AppColors.textTertiary,
                    size: 40,
                  ),
                ),
              ),
            )
          else
            Container(
              height: 80,
              color: AppColors.surfaceVariant,
              child: const Icon(
                Icons.checkroom_outlined,
                color: AppColors.primary,
                size: 40,
              ),
            ),

          // Info + button
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (info.brand != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.primaryContainer,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      info.brand!,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                const SizedBox(height: 6),
                Text(
                  info.name ?? 'Ürün',
                  style: AppTextStyles.bodyMedium
                      .copyWith(fontWeight: FontWeight.w600),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (info.description != null &&
                    info.description!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    info.description!,
                    style: AppTextStyles.bodySmall
                        .copyWith(color: AppColors.textSecondary),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: onImport,
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Gardrop\'a Ekle'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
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
