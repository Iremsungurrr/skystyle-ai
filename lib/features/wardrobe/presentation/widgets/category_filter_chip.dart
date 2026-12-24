import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class CategoryFilterChipRow extends StatelessWidget {
  const CategoryFilterChipRow({
    super.key,
    required this.selectedCategory,
    required this.onSelected,
  });

  final String? selectedCategory;
  final ValueChanged<String?> onSelected;

  static const _categories = [
    ('Tümü', null),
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
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final (label, value) = _categories[i];
          final isSelected = selectedCategory == value;

          return _FilterChip(
            label: label,
            isSelected: isSelected,
            color: value != null ? AppColors.forCategory(value) : null,
            onTap: () => onSelected(value),
          )
              .animate(delay: Duration(milliseconds: i * 40))
              .fadeIn(duration: 200.ms)
              .slideX(begin: 0.2, end: 0, duration: 200.ms);
        },
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.color,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: isSelected
              ? AppColors.primary
              : (color?.withOpacity(0.3) ??
                  (isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant)),
          border: Border.all(
            color: isSelected
                ? AppColors.primary
                : (isDark ? AppColors.darkOutline : AppColors.outline),
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.labelSmall.copyWith(
            color: isSelected
                ? Colors.white
                : (isDark ? AppColors.darkOnSurface : AppColors.textSecondary),
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
