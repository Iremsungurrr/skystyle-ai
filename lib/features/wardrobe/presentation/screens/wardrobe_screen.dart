import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../shared/models/clothing_item_model.dart';
import '../providers/wardrobe_provider.dart';
import '../widgets/category_filter_chip.dart';
import '../widgets/clothing_item_card.dart';

class WardrobeScreen extends ConsumerWidget {
  const WardrobeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(wardrobeProvider);
    final notifier = ref.read(wardrobeProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkBackground : AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ────────────────────────────────
            _WardrobeHeader(
              itemCount: state.items.length,
              isDark: isDark,
            ),

            const SizedBox(height: 16),

            // ── Filter Chips ──────────────────────────
            CategoryFilterChipRow(
              selectedCategory: state.filteredCategory,
              onSelected: notifier.setFilter,
            ),

            const SizedBox(height: 16),

            // ── Content ───────────────────────────────
            Expanded(
              child: _WardrobeContent(
                state: state,
                isDark: isDark,
                onRefresh: notifier.loadItems,
              ),
            ),
          ],
        ),
      ),

      // ── FAB ───────────────────────────────────────
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutes.addClothingItem),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: Text(
          'Kıyafet Ekle',
          style: AppTextStyles.labelMedium.copyWith(color: Colors.white),
        ),
      ).animate().scale(delay: 300.ms, duration: 300.ms),
    );
  }
}

// ── Header ────────────────────────────────────────────

class _WardrobeHeader extends StatelessWidget {
  const _WardrobeHeader({
    required this.itemCount,
    required this.isDark,
  });

  final int itemCount;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Gardrobum',
                style: AppTextStyles.headlineMedium.copyWith(
                  color: isDark
                      ? AppColors.darkOnBackground
                      : AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '$itemCount parça',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const Spacer(),
          GlassCard(
            padding: const EdgeInsets.all(10),
            borderRadius: 14,
            child: Icon(
              Icons.tune_rounded,
              size: 22,
              color: isDark ? AppColors.darkOnSurface : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.1, end: 0);
  }
}

// ── Content ───────────────────────────────────────────

class _WardrobeContent extends StatelessWidget {
  const _WardrobeContent({
    required this.state,
    required this.isDark,
    required this.onRefresh,
  });

  final WardrobeState state;
  final bool isDark;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    if (state.isLoading && state.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.error != null && state.items.isEmpty) {
      return _ErrorView(message: state.error!, onRetry: onRefresh);
    }

    final items = state.displayedItems;

    if (items.isEmpty) {
      return _EmptyView(isDark: isDark);
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      color: AppColors.primary,
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.72,
        ),
        itemCount: items.length,
        itemBuilder: (context, i) => ClothingItemCard(
          item: items[i],
          index: i,
          onTap: () => _onItemTap(context, items[i]),
          onLongPress: () => _onItemLongPress(context, items[i]),
        ),
      ),
    );
  }

  void _onItemTap(BuildContext context, ClothingItemModel item) {
    context.push(AppRoutes.editClothingItemPath(item.id), extra: item);
  }

  void _onItemLongPress(BuildContext context, ClothingItemModel item) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _ItemActionsSheet(item: item),
    );
  }
}

// ── Item Actions Sheet ────────────────────────────────

class _ItemActionsSheet extends ConsumerWidget {
  const _ItemActionsSheet({required this.item});

  final ClothingItemModel item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(wardrobeProvider.notifier);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: AppColors.outline,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Text(item.name, style: AppTextStyles.titleMedium),
          const SizedBox(height: 20),
          _SheetAction(
            icon: Icons.edit_rounded,
            label: 'Düzenle',
            onTap: () {
              Navigator.pop(context);
              context.push(AppRoutes.editClothingItemPath(item.id), extra: item);
            },
          ),
          const Divider(height: 1),
          _SheetAction(
            icon: Icons.delete_outline_rounded,
            label: 'Sil',
            color: AppColors.error,
            onTap: () async {
              Navigator.pop(context);
              await notifier.deleteItem(item.id, imageUrl: item.imageUrl);
            },
          ),
        ],
      ),
    );
  }
}

class _SheetAction extends StatelessWidget {
  const _SheetAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: color ?? AppColors.textPrimary),
      title: Text(
        label,
        style: AppTextStyles.bodyMedium.copyWith(
          color: color ?? AppColors.textPrimary,
        ),
      ),
      onTap: onTap,
    );
  }
}

// ── Empty View ────────────────────────────────────────

class _EmptyView extends StatelessWidget {
  const _EmptyView({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: const BoxDecoration(
              color: AppColors.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.checkroom_outlined,
              size: 48,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Gardrobun boş',
            style: AppTextStyles.titleLarge.copyWith(
              color:
                  isDark ? AppColors.darkOnBackground : AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'İlk kıyafetini eklemek için\naşağıdaki butona dokun.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ).animate().fadeIn(duration: 500.ms).scale(begin: const Offset(0.9, 0.9)),
    );
  }
}

// ── Error View ────────────────────────────────────────

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: AppColors.error),
          const SizedBox(height: 12),
          Text(message,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium
                  .copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: onRetry, child: const Text('Yeniden Dene')),
        ],
      ),
    );
  }
}
