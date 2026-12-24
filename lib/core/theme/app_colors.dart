import 'package:flutter/material.dart';

/// Central color palette for the SkyStyle luxury fashion app.
/// Design language: white, black, beige, soft purple accents.
abstract final class AppColors {
  // ---------------------------------------------------------------------------
  // Primary – soft purple
  // ---------------------------------------------------------------------------
  static const Color primary = Color(0xFF6B4EFF);
  static const Color primaryLight = Color(0xFF9B7FFF);
  static const Color primaryDark = Color(0xFF4A2ECC);
  static const Color primaryContainer = Color(0xFFEDE8FF);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryContainer = Color(0xFF21005D);

  // ---------------------------------------------------------------------------
  // Neutrals
  // ---------------------------------------------------------------------------
  static const Color background = Color(0xFFFAF9F7); // off-white
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF5F3EE); // warm beige
  static const Color onBackground = Color(0xFF1A1A1A);
  static const Color onSurface = Color(0xFF2D2D2D);
  static const Color onSurfaceVariant = Color(0xFF49454F);
  static const Color outline = Color(0xFFD9D4C7);
  static const Color outlineVariant = Color(0xFFEAE6DE);

  // ---------------------------------------------------------------------------
  // Accent – gold
  // ---------------------------------------------------------------------------
  static const Color accent = Color(0xFFD4A853);
  static const Color accentLight = Color(0xFFF0C97A);
  static const Color accentDark = Color(0xFFB8892F);
  static const Color onAccent = Color(0xFF1A1A1A);

  // ---------------------------------------------------------------------------
  // Text
  // ---------------------------------------------------------------------------
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF6B6B6B);
  static const Color textTertiary = Color(0xFF9E9E9E);
  static const Color textDisabled = Color(0xFFBDBDBD);
  static const Color textOnDark = Color(0xFFF5F5F5);

  // ---------------------------------------------------------------------------
  // Status
  // ---------------------------------------------------------------------------
  static const Color success = Color(0xFF4CAF50);
  static const Color successContainer = Color(0xFFDFF2DF);
  static const Color onSuccess = Color(0xFFFFFFFF);

  static const Color error = Color(0xFFE53935);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color onErrorContainer = Color(0xFF410002);

  static const Color warning = Color(0xFFFF9800);
  static const Color warningContainer = Color(0xFFFFEDD5);
  static const Color onWarning = Color(0xFFFFFFFF);

  static const Color info = Color(0xFF2196F3);
  static const Color infoContainer = Color(0xFFDCEEFD);
  static const Color onInfo = Color(0xFFFFFFFF);

  // ---------------------------------------------------------------------------
  // Dark theme variants
  // ---------------------------------------------------------------------------
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkSurfaceVariant = Color(0xFF2A2A2A);
  static const Color darkOnBackground = Color(0xFFF5F5F5);
  static const Color darkOnSurface = Color(0xFFE0E0E0);
  static const Color darkOnSurfaceVariant = Color(0xFFCAC4D0);
  static const Color darkOutline = Color(0xFF3D3D3D);
  static const Color darkOutlineVariant = Color(0xFF2C2C2C);
  static const Color darkPrimaryContainer = Color(0xFF3D2B9E);
  static const Color darkOnPrimaryContainer = Color(0xFFEDE8FF);

  // ---------------------------------------------------------------------------
  // Category colors (clothing categories)
  // ---------------------------------------------------------------------------
  static const Color categoryTops = Color(0xFFFFE0B2);
  static const Color categoryBottoms = Color(0xFFB3E5FC);
  static const Color categoryShoes = Color(0xFFE8F5E9);
  static const Color categoryAccessories = Color(0xFFF3E5F5);
  static const Color categoryOuterwear = Color(0xFFE0F2F1);
  static const Color categoryDresses = Color(0xFFFCE4EC);
  static const Color categoryBags = Color(0xFFFFF8E1);

  // ---------------------------------------------------------------------------
  // Gradients
  // ---------------------------------------------------------------------------
  static const List<Color> primaryGradient = [
    Color(0xFF6B4EFF),
    Color(0xFF9B7FFF),
  ];

  static const List<Color> goldGradient = [
    Color(0xFFD4A853),
    Color(0xFFF0C97A),
  ];

  static const List<Color> darkGradient = [
    Color(0xFF1A1A1A),
    Color(0xFF2D2D2D),
  ];

  static const List<Color> lightGradient = [
    Color(0xFFFAF9F7),
    Color(0xFFF5F3EE),
  ];

  static const List<Color> purpleToGoldGradient = [
    Color(0xFF6B4EFF),
    Color(0xFFD4A853),
  ];

  // ---------------------------------------------------------------------------
  // Utility – category color lookup
  // ---------------------------------------------------------------------------
  static Color forCategory(String category) {
    switch (category.toLowerCase()) {
      case 'tops':
      case 'top':
        return categoryTops;
      case 'bottoms':
      case 'bottom':
      case 'pants':
      case 'skirts':
        return categoryBottoms;
      case 'shoes':
      case 'footwear':
        return categoryShoes;
      case 'accessories':
      case 'accessory':
        return categoryAccessories;
      case 'outerwear':
      case 'jackets':
      case 'coats':
        return categoryOuterwear;
      case 'dresses':
      case 'dress':
        return categoryDresses;
      case 'bags':
      case 'bag':
      case 'handbags':
        return categoryBags;
      default:
        return surfaceVariant;
    }
  }
}
