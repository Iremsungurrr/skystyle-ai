import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/models/clothing_item_model.dart';

class ClothingItemCard extends StatelessWidget {
  const ClothingItemCard({
    super.key,
    required this.item,
    required this.onTap,
    this.onLongPress,
    this.index = 0,
  });

  final ClothingItemModel item;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final int index;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final categoryColor = AppColors.forCategory(item.category);

    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: isDark ? AppColors.darkSurface : AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.3 : 0.07),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── Image ───────────────────────────────
              Expanded(
                child: _ItemImage(item: item, categoryColor: categoryColor),
              ),

              // ── Info ────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.name,
                            style: AppTextStyles.labelMedium.copyWith(
                              fontWeight: FontWeight.w600,
                              color: isDark
                                  ? AppColors.darkOnSurface
                                  : AppColors.textPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (item.sourceUrl != null)
                          GestureDetector(
                            onTap: () => _launchUrl(item.sourceUrl!),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 4),
                              child: Icon(
                                Icons.open_in_new_rounded,
                                size: 14,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    _CategoryBadge(category: item.category),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    )
        .animate(delay: Duration(milliseconds: index * 60))
        .fadeIn(duration: 300.ms)
        .slideY(begin: 0.15, end: 0, duration: 300.ms);
  }
}

Future<void> _launchUrl(String url) async {
  final uri = Uri.tryParse(url);
  if (uri != null) await launchUrl(uri, mode: LaunchMode.externalApplication);
}

class _ItemImage extends StatelessWidget {
  const _ItemImage({required this.item, required this.categoryColor});

  final ClothingItemModel item;
  final Color categoryColor;

  @override
  Widget build(BuildContext context) {
    if (item.imageUrl != null && item.imageUrl!.isNotEmpty) {
      debugPrint('ClothingCard imageUrl: ${item.imageUrl}');
      return Image.network(
        item.imageUrl!,
        fit: BoxFit.cover,
        width: double.infinity,
        errorBuilder: (_, error, __) {
          debugPrint('ClothingCard load error: $error');
          return _Placeholder(categoryColor: categoryColor);
        },
        loadingBuilder: (_, child, progress) =>
            progress == null ? child : _Placeholder(categoryColor: categoryColor),
      );
    }
    return _Placeholder(categoryColor: categoryColor);
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.categoryColor});

  final Color categoryColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: categoryColor.withOpacity(0.4),
      child: Center(
        child: Icon(
          Icons.checkroom_rounded,
          size: 40,
          color: categoryColor.withOpacity(0.7),
        ),
      ),
    );
  }
}

class _CategoryBadge extends StatelessWidget {
  const _CategoryBadge({required this.category});

  final String category;

  static const _labels = {
    'tops': 'Üst',
    'bottoms': 'Alt',
    'shoes': 'Ayakkabı',
    'accessories': 'Aksesuar',
    'outerwear': 'Dış Giyim',
    'dresses': 'Elbise',
    'bags': 'Çanta',
  };

  @override
  Widget build(BuildContext context) {
    final label = _labels[category] ?? category;
    final color = AppColors.forCategory(category);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: AppTextStyles.labelSmall.copyWith(
          color: AppColors.textSecondary,
          fontSize: 10,
        ),
      ),
    );
  }
}
