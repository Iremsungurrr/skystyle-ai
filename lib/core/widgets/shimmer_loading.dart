import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../theme/app_colors.dart';

// ---------------------------------------------------------------------------
// Shared shimmer wrapper
// ---------------------------------------------------------------------------

class _ShimmerBase extends StatelessWidget {
  const _ShimmerBase({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Shimmer.fromColors(
      baseColor: isDark
          ? AppColors.darkSurfaceVariant
          : AppColors.outlineVariant,
      highlightColor: isDark
          ? AppColors.darkOutline
          : AppColors.surfaceVariant,
      child: child,
    );
  }
}

// ---------------------------------------------------------------------------
// ShimmerCard – rectangular placeholder card
// ---------------------------------------------------------------------------

class ShimmerCard extends StatelessWidget {
  const ShimmerCard({
    this.height = 160,
    this.width,
    this.borderRadius = 16,
    super.key,
  });

  final double height;
  final double? width;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return _ShimmerBase(
      child: Container(
        height: height,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          color: AppColors.outlineVariant,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// ShimmerListItem – list item placeholder (icon + two text lines)
// ---------------------------------------------------------------------------

class ShimmerListItem extends StatelessWidget {
  const ShimmerListItem({
    this.hasLeadingAvatar = true,
    super.key,
  });

  final bool hasLeadingAvatar;

  @override
  Widget build(BuildContext context) {
    return _ShimmerBase(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (hasLeadingAvatar) ...[
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.outlineVariant,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 14,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.outlineVariant,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 12,
                    width: 160,
                    decoration: BoxDecoration(
                      color: AppColors.outlineVariant,
                      borderRadius: BorderRadius.circular(6),
                    ),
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

// ---------------------------------------------------------------------------
// ShimmerGrid – 2-column grid placeholder
// ---------------------------------------------------------------------------

class ShimmerGrid extends StatelessWidget {
  const ShimmerGrid({
    this.itemCount = 6,
    this.crossAxisCount = 2,
    this.itemHeight = 180,
    this.padding,
    super.key,
  });

  final int itemCount;
  final int crossAxisCount;
  final double itemHeight;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return _ShimmerBase(
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: padding ?? const EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: (MediaQuery.sizeOf(context).width / crossAxisCount - 24) /
              itemHeight,
        ),
        itemCount: itemCount,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: AppColors.outlineVariant,
              borderRadius: BorderRadius.circular(16),
            ),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// ShimmerText – text line placeholder
// ---------------------------------------------------------------------------

class ShimmerText extends StatelessWidget {
  const ShimmerText({
    this.width,
    this.height = 14,
    this.borderRadius = 6,
    super.key,
  });

  final double? width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return _ShimmerBase(
      child: Container(
        height: height,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          color: AppColors.outlineVariant,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// ShimmerParagraph – multiple text lines
// ---------------------------------------------------------------------------

class ShimmerParagraph extends StatelessWidget {
  const ShimmerParagraph({
    this.lines = 3,
    this.lastLineWidth = 0.6,
    super.key,
  });

  final int lines;

  /// Width fraction for the last line (e.g. 0.6 = 60% of full width).
  final double lastLineWidth;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(lines, (index) {
        final isLast = index == lines - 1;
        return Padding(
          padding: index < lines - 1
              ? const EdgeInsets.only(bottom: 8)
              : EdgeInsets.zero,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return ShimmerText(
                width: isLast
                    ? constraints.maxWidth * lastLineWidth
                    : null,
              );
            },
          ),
        );
      }),
    );
  }
}
