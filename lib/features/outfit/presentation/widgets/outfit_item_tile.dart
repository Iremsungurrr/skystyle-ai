import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/models/clothing_item_model.dart';

class OutfitItemTile extends StatelessWidget {
  const OutfitItemTile({
    super.key,
    required this.item,
    this.size = 80,
  });

  final ClothingItemModel item;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.forCategory(item.category),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.outlineVariant,
              width: 1,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: item.imageUrl != null
                ? CachedNetworkImage(
                    imageUrl: item.imageUrl!,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => _Placeholder(item: item),
                    errorWidget: (_, __, ___) => _Placeholder(item: item),
                  )
                : _Placeholder(item: item),
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: size,
          child: Text(
            item.name,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.item});

  final ClothingItemModel item;

  static const _categoryIcons = <String, IconData>{
    'tops': Icons.dry_cleaning_outlined,
    'bottoms': Icons.airline_seat_legroom_normal_outlined,
    'shoes': Icons.directions_run_outlined,
    'accessories': Icons.watch_outlined,
    'outerwear': Icons.dry_outlined,
    'dresses': Icons.woman_outlined,
    'bags': Icons.shopping_bag_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final icon = _categoryIcons[item.category] ?? Icons.checkroom_outlined;

    return Center(
      child: Icon(
        icon,
        size: 32,
        color: AppColors.textSecondary.withOpacity(0.6),
      ),
    );
  }
}
