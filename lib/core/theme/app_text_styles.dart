import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Typography system for SkyStyle.
///
/// - **Playfair Display** (serif) — display & headline scales: editorial luxury feel.
/// - **Inter** (sans-serif) — title, body, label scales: legible, modern.
abstract final class AppTextStyles {
  // ---------------------------------------------------------------------------
  // Internal font helpers
  // ---------------------------------------------------------------------------

  static TextStyle _playfair({
    required double fontSize,
    FontWeight fontWeight = FontWeight.w400,
    double letterSpacing = 0.0,
    double height = 1.2,
    Color? color,
    TextDecoration? decoration,
  }) =>
      GoogleFonts.playfairDisplay(
        fontSize: fontSize,
        fontWeight: fontWeight,
        letterSpacing: letterSpacing,
        height: height,
        color: color,
        decoration: decoration,
      );

  static TextStyle _inter({
    required double fontSize,
    FontWeight fontWeight = FontWeight.w400,
    double letterSpacing = 0.0,
    double height = 1.5,
    Color? color,
    TextDecoration? decoration,
  }) =>
      GoogleFonts.inter(
        fontSize: fontSize,
        fontWeight: fontWeight,
        letterSpacing: letterSpacing,
        height: height,
        color: color,
        decoration: decoration,
      );

  // ---------------------------------------------------------------------------
  // Display scale  (Playfair Display)
  // ---------------------------------------------------------------------------

  /// 57 sp — hero headlines, splash screens.
  static TextStyle get displayLarge => _playfair(
        fontSize: 57,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.25,
        height: 1.12,
      );

  /// 45 sp — section heroes.
  static TextStyle get displayMedium => _playfair(
        fontSize: 45,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.0,
        height: 1.16,
      );

  /// 36 sp — prominent card headings.
  static TextStyle get displaySmall => _playfair(
        fontSize: 36,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.0,
        height: 1.22,
      );

  // ---------------------------------------------------------------------------
  // Headline scale  (Playfair Display)
  // ---------------------------------------------------------------------------

  /// 32 sp — page titles.
  static TextStyle get headlineLarge => _playfair(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.0,
        height: 1.25,
      );

  /// 28 sp — screen headers.
  static TextStyle get headlineMedium => _playfair(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.0,
        height: 1.29,
      );

  /// 24 sp — section headers.
  static TextStyle get headlineSmall => _playfair(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.0,
        height: 1.33,
      );

  // ---------------------------------------------------------------------------
  // Title scale  (Inter SemiBold)
  // ---------------------------------------------------------------------------

  /// 22 sp — dialog titles, large list headings.
  static TextStyle get titleLarge => _inter(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.0,
        height: 1.27,
      );

  /// 16 sp — card titles, list item headings.
  static TextStyle get titleMedium => _inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.15,
        height: 1.5,
      );

  /// 14 sp — sub-section headings.
  static TextStyle get titleSmall => _inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        height: 1.43,
      );

  // ---------------------------------------------------------------------------
  // Body scale  (Inter Regular)
  // ---------------------------------------------------------------------------

  /// 16 sp — primary reading text.
  static TextStyle get bodyLarge => _inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.5,
        height: 1.5,
      );

  /// 14 sp — standard body text, descriptions.
  static TextStyle get bodyMedium => _inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.25,
        height: 1.43,
      );

  /// 12 sp — supporting text, captions.
  static TextStyle get bodySmall => _inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.4,
        height: 1.33,
      );

  // ---------------------------------------------------------------------------
  // Label scale  (Inter Medium)
  // ---------------------------------------------------------------------------

  /// 14 sp — button labels, tabs.
  static TextStyle get labelLarge => _inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
        height: 1.43,
      );

  /// 12 sp — chips, badges, secondary labels.
  static TextStyle get labelMedium => _inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        height: 1.33,
      );

  /// 11 sp — micro labels, timestamps.
  static TextStyle get labelSmall => _inter(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        height: 1.45,
      );

  // ---------------------------------------------------------------------------
  // Convenience overrides with explicit color
  // ---------------------------------------------------------------------------

  /// Body medium in secondary text color — common for descriptions.
  static TextStyle get bodySecondary => bodyMedium.copyWith(
        color: AppColors.textSecondary,
      );

  /// Body small in tertiary text color — captions, hints.
  static TextStyle get bodyTertiary => bodySmall.copyWith(
        color: AppColors.textTertiary,
      );

  /// Label large styled for buttons (uppercase tracking).
  static TextStyle get buttonLabel => labelLarge.copyWith(
        letterSpacing: 0.5,
        fontWeight: FontWeight.w600,
      );

  /// Price / monetary figure — Playfair bold.
  static TextStyle get price => _playfair(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.0,
        height: 1.2,
      );

  /// Large price display.
  static TextStyle get priceLarge => _playfair(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.0,
        height: 1.2,
      );

  // ---------------------------------------------------------------------------
  // TextTheme  —  light
  // ---------------------------------------------------------------------------

  static TextTheme get lightTextTheme => TextTheme(
        displayLarge: displayLarge.copyWith(color: AppColors.textPrimary),
        displayMedium: displayMedium.copyWith(color: AppColors.textPrimary),
        displaySmall: displaySmall.copyWith(color: AppColors.textPrimary),
        headlineLarge: headlineLarge.copyWith(color: AppColors.textPrimary),
        headlineMedium: headlineMedium.copyWith(color: AppColors.textPrimary),
        headlineSmall: headlineSmall.copyWith(color: AppColors.textPrimary),
        titleLarge: titleLarge.copyWith(color: AppColors.textPrimary),
        titleMedium: titleMedium.copyWith(color: AppColors.textPrimary),
        titleSmall: titleSmall.copyWith(color: AppColors.textSecondary),
        bodyLarge: bodyLarge.copyWith(color: AppColors.textPrimary),
        bodyMedium: bodyMedium.copyWith(color: AppColors.textSecondary),
        bodySmall: bodySmall.copyWith(color: AppColors.textTertiary),
        labelLarge: labelLarge.copyWith(color: AppColors.textPrimary),
        labelMedium: labelMedium.copyWith(color: AppColors.textSecondary),
        labelSmall: labelSmall.copyWith(color: AppColors.textTertiary),
      );

  // ---------------------------------------------------------------------------
  // TextTheme  —  dark
  // ---------------------------------------------------------------------------

  static TextTheme get darkTextTheme => TextTheme(
        displayLarge: displayLarge.copyWith(color: AppColors.darkOnBackground),
        displayMedium:
            displayMedium.copyWith(color: AppColors.darkOnBackground),
        displaySmall: displaySmall.copyWith(color: AppColors.darkOnBackground),
        headlineLarge:
            headlineLarge.copyWith(color: AppColors.darkOnBackground),
        headlineMedium:
            headlineMedium.copyWith(color: AppColors.darkOnBackground),
        headlineSmall:
            headlineSmall.copyWith(color: AppColors.darkOnBackground),
        titleLarge: titleLarge.copyWith(color: AppColors.darkOnBackground),
        titleMedium: titleMedium.copyWith(color: AppColors.darkOnBackground),
        titleSmall: titleSmall.copyWith(color: AppColors.darkOnSurface),
        bodyLarge: bodyLarge.copyWith(color: AppColors.darkOnBackground),
        bodyMedium: bodyMedium.copyWith(color: AppColors.darkOnSurface),
        bodySmall: bodySmall.copyWith(color: AppColors.darkOnSurfaceVariant),
        labelLarge: labelLarge.copyWith(color: AppColors.darkOnBackground),
        labelMedium: labelMedium.copyWith(color: AppColors.darkOnSurface),
        labelSmall: labelSmall.copyWith(color: AppColors.darkOnSurfaceVariant),
      );
}
