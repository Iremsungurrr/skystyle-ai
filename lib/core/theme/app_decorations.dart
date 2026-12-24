import 'dart:ui';

import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Reusable [BoxDecoration] factories and helpers for SkyStyle.
///
/// All methods are static so they can be used anywhere without instantiation:
/// ```dart
/// Container(
///   decoration: AppDecorations.cardDecoration,
/// )
/// ```
abstract final class AppDecorations {
  // ---------------------------------------------------------------------------
  // Card decorations
  // ---------------------------------------------------------------------------

  /// Standard card: white surface, 16 px radius, soft drop shadow.
  static BoxDecoration get cardDecoration => BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
        ],
      );

  /// Elevated card: stronger shadow for floating / featured cards.
  static BoxDecoration get elevatedCardDecoration => BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.10),
            blurRadius: 24,
            offset: const Offset(0, 8),
            spreadRadius: 0,
          ),
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
            spreadRadius: 0,
          ),
        ],
      );

  /// Dark-mode card decoration.
  static BoxDecoration get darkCardDecoration => BoxDecoration(
        color: AppColors.darkSurface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
        ],
      );

  // ---------------------------------------------------------------------------
  // Glassmorphism
  // ---------------------------------------------------------------------------

  /// Frosted-glass effect.  Wrap the returned [BoxDecoration] in a
  /// [ClipRRect] with the same border-radius, then add a [BackdropFilter]
  /// child with [ImageFilter.blur] for the blur to take effect.
  ///
  /// Example:
  /// ```dart
  /// ClipRRect(
  ///   borderRadius: BorderRadius.circular(16),
  ///   child: BackdropFilter(
  ///     filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
  ///     child: Container(
  ///       decoration: AppDecorations.glassmorphism(Brightness.light),
  ///     ),
  ///   ),
  /// )
  /// ```
  static BoxDecoration glassmorphism(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return BoxDecoration(
      color: isDark
          ? Colors.white.withValues(alpha: 0.08)
          : Colors.white.withValues(alpha: 0.60),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: isDark
            ? Colors.white.withValues(alpha: 0.12)
            : Colors.white.withValues(alpha: 0.80),
        width: 1,
      ),
      boxShadow: isDark
          ? [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.20),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ]
          : [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.06),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
    );
  }

  // ---------------------------------------------------------------------------
  // Gradient decorations
  // ---------------------------------------------------------------------------

  /// A box decoration with a linear gradient (top-left → bottom-right).
  static BoxDecoration gradientDecoration(
    List<Color> colors, {
    double borderRadius = 16,
    AlignmentGeometry begin = Alignment.topLeft,
    AlignmentGeometry end = Alignment.bottomRight,
  }) =>
      BoxDecoration(
        gradient: LinearGradient(colors: colors, begin: begin, end: end),
        borderRadius: BorderRadius.circular(borderRadius),
      );

  /// Primary soft-purple gradient (brand).
  static BoxDecoration get primaryGradientDecoration =>
      gradientDecoration(AppColors.primaryGradient);

  /// Gold / accent gradient.
  static BoxDecoration get goldGradientDecoration =>
      gradientDecoration(AppColors.goldGradient);

  /// Dark gradient for overlays or hero backgrounds.
  static BoxDecoration get darkGradientDecoration =>
      gradientDecoration(AppColors.darkGradient);

  /// Light/beige gradient for section backgrounds.
  static BoxDecoration get lightGradientDecoration =>
      gradientDecoration(AppColors.lightGradient);

  /// Purple-to-gold gradient for premium / featured items.
  static BoxDecoration get premiumGradientDecoration =>
      gradientDecoration(AppColors.purpleToGoldGradient);

  // ---------------------------------------------------------------------------
  // Category decorations
  // ---------------------------------------------------------------------------

  /// Returns a decoration whose background matches the given clothing
  /// [category] string (case-insensitive).  Falls back to [AppColors.surfaceVariant].
  static BoxDecoration categoryDecoration(
    String category, {
    double borderRadius = 12,
    bool hasBorder = false,
  }) {
    final bgColor = AppColors.forCategory(category);
    // Derive a subtle border color by darkening the background slightly.
    final borderColor = Color.fromARGB(
      255,
      (bgColor.r * 0.85).round(),
      (bgColor.g * 0.85).round(),
      (bgColor.b * 0.85).round(),
    );
    return BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(borderRadius),
      border: hasBorder ? Border.all(color: borderColor, width: 1) : null,
    );
  }

  // ---------------------------------------------------------------------------
  // Outline / border decorations
  // ---------------------------------------------------------------------------

  /// A transparent container with a colored border.
  static BoxDecoration outlineDecoration(
    Color color, {
    double borderRadius = 12,
    double borderWidth = 1.5,
    Color? backgroundColor,
  }) =>
      BoxDecoration(
        color: backgroundColor ?? Colors.transparent,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: color, width: borderWidth),
      );

  /// Primary-colored outline.
  static BoxDecoration get primaryOutlineDecoration =>
      outlineDecoration(AppColors.primary);

  /// Subtle neutral outline (for inactive states).
  static BoxDecoration get neutralOutlineDecoration =>
      outlineDecoration(AppColors.outline, borderWidth: 1);

  /// Error / danger outline.
  static BoxDecoration get errorOutlineDecoration =>
      outlineDecoration(AppColors.error);

  // ---------------------------------------------------------------------------
  // Input / field decorations
  // ---------------------------------------------------------------------------

  /// Filled input field background — matches [InputDecorationTheme].
  static BoxDecoration get inputDecoration => BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
      );

  static BoxDecoration get darkInputDecoration => BoxDecoration(
        color: AppColors.darkSurfaceVariant,
        borderRadius: BorderRadius.circular(12),
      );

  // ---------------------------------------------------------------------------
  // Image overlay / scrim helpers
  // ---------------------------------------------------------------------------

  /// Gradient scrim for image overlays — opaque at bottom, transparent at top.
  static BoxDecoration get imageScrimDecoration => BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            Colors.black.withValues(alpha: 0.6),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      );

  /// Subtle vignette overlay for product images.
  static BoxDecoration get vignetteDecoration => const BoxDecoration(
        gradient: RadialGradient(
          colors: [
            Colors.transparent,
            Color(0x33000000),
          ],
          radius: 0.9,
        ),
      );

  // ---------------------------------------------------------------------------
  // Badge / pill decorations
  // ---------------------------------------------------------------------------

  /// Rounded pill badge — uses primary color.
  static BoxDecoration get badgeDecoration => BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(100),
      );

  /// Gold accent badge.
  static BoxDecoration get goldBadgeDecoration => BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(100),
      );

  /// Surface-colored badge with border (for tags / chips).
  static BoxDecoration get tagDecoration => BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: AppColors.outlineVariant),
      );

  // ---------------------------------------------------------------------------
  // Bottom sheet handle
  // ---------------------------------------------------------------------------

  /// Drag handle indicator for bottom sheets.
  static BoxDecoration get dragHandleDecoration => BoxDecoration(
        color: AppColors.outline,
        borderRadius: BorderRadius.circular(100),
      );
}
