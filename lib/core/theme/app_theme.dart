import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// SkyStyle uygulama teması — luxury modern tasarım.
/// Light & Dark mode desteği, glassmorphism uyumlu.
abstract final class AppTheme {
  // ── Light Theme ──────────────────────────────────
  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.light(
          primary: AppColors.primary,
          primaryContainer: AppColors.primaryContainer,
          onPrimary: AppColors.onPrimary,
          secondary: AppColors.accent,
          surface: AppColors.surface,
          onSurface: AppColors.onSurface,
          error: AppColors.error,
          onError: AppColors.onError,
        ),
        textTheme: _buildTextTheme(AppColors.textPrimary),
        appBarTheme: _buildAppBarTheme(
          backgroundColor: AppColors.background,
          foregroundColor: AppColors.textPrimary,
        ),
        inputDecorationTheme: _buildInputTheme(isDark: false),
        elevatedButtonTheme: _buildElevatedButtonTheme(),
        cardTheme: _buildCardTheme(AppColors.surface),
        chipTheme: _buildChipTheme(isDark: false),
        dividerTheme: const DividerThemeData(
          color: AppColors.outline,
          thickness: 0.5,
        ),
        iconTheme: const IconThemeData(color: AppColors.textSecondary),
        bottomNavigationBarTheme: _buildBottomNavTheme(isDark: false),
      );

  // ── Dark Theme ───────────────────────────────────
  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.darkBackground,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primaryLight,
          primaryContainer: AppColors.darkPrimaryContainer,
          onPrimary: AppColors.onPrimary,
          secondary: AppColors.accent,
          surface: AppColors.darkSurface,
          onSurface: AppColors.darkOnSurface,
          error: AppColors.error,
          onError: AppColors.onError,
        ),
        textTheme: _buildTextTheme(AppColors.darkOnBackground),
        appBarTheme: _buildAppBarTheme(
          backgroundColor: AppColors.darkBackground,
          foregroundColor: AppColors.darkOnBackground,
        ),
        inputDecorationTheme: _buildInputTheme(isDark: true),
        elevatedButtonTheme: _buildElevatedButtonTheme(),
        cardTheme: _buildCardTheme(AppColors.darkSurface),
        chipTheme: _buildChipTheme(isDark: true),
        dividerTheme: const DividerThemeData(
          color: AppColors.darkOutline,
          thickness: 0.5,
        ),
        iconTheme: const IconThemeData(color: AppColors.darkOnSurface),
        bottomNavigationBarTheme: _buildBottomNavTheme(isDark: true),
      );

  // ── Text Theme ───────────────────────────────────
  static TextTheme _buildTextTheme(Color color) {
    return GoogleFonts.playfairDisplayTextTheme().copyWith(
      displayLarge: GoogleFonts.playfairDisplay(
        fontSize: 57, fontWeight: FontWeight.w700, color: color,
      ),
      displayMedium: GoogleFonts.playfairDisplay(
        fontSize: 45, fontWeight: FontWeight.w700, color: color,
      ),
      displaySmall: GoogleFonts.playfairDisplay(
        fontSize: 36, fontWeight: FontWeight.w600, color: color,
      ),
      headlineLarge: GoogleFonts.playfairDisplay(
        fontSize: 32, fontWeight: FontWeight.w600, color: color,
      ),
      headlineMedium: GoogleFonts.playfairDisplay(
        fontSize: 28, fontWeight: FontWeight.w600, color: color,
      ),
      headlineSmall: GoogleFonts.playfairDisplay(
        fontSize: 24, fontWeight: FontWeight.w500, color: color,
      ),
      titleLarge: GoogleFonts.inter(
        fontSize: 22, fontWeight: FontWeight.w600, color: color,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 16, fontWeight: FontWeight.w500, color: color,
      ),
      titleSmall: GoogleFonts.inter(
        fontSize: 14, fontWeight: FontWeight.w500, color: color,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 16, fontWeight: FontWeight.w400, color: color,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14, fontWeight: FontWeight.w400, color: color,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12, fontWeight: FontWeight.w400,
        color: color.withOpacity(0.7),
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 14, fontWeight: FontWeight.w600, color: color,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 12, fontWeight: FontWeight.w500, color: color,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 11, fontWeight: FontWeight.w400, color: color,
      ),
    );
  }

  // ── AppBar ───────────────────────────────────────
  static AppBarTheme _buildAppBarTheme({
    required Color backgroundColor,
    required Color foregroundColor,
  }) =>
      AppBarTheme(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.playfairDisplay(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: foregroundColor,
        ),
      );

  // ── Input Decoration ─────────────────────────────
  static InputDecorationTheme _buildInputTheme({required bool isDark}) =>
      InputDecorationTheme(
        filled: true,
        fillColor: isDark
            ? AppColors.darkSurfaceVariant
            : AppColors.surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: isDark ? AppColors.darkOutline : AppColors.outline,
            width: 0.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.error, width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20, vertical: 16,
        ),
        hintStyle: GoogleFonts.inter(
          color: isDark ? AppColors.darkOnSurfaceVariant : AppColors.textTertiary,
          fontSize: 14,
        ),
      );

  // ── ElevatedButton ───────────────────────────────
  static ElevatedButtonThemeData _buildElevatedButtonTheme() =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          elevation: 0,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 16, fontWeight: FontWeight.w600,
          ),
        ),
      );

  // ── Card ─────────────────────────────────────────
  static CardThemeData _buildCardTheme(Color color) => CardThemeData(
        color: color,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
      );

  // ── Chip ─────────────────────────────────────────
  static ChipThemeData _buildChipTheme({required bool isDark}) => ChipThemeData(
        backgroundColor: isDark
            ? AppColors.darkSurfaceVariant
            : AppColors.surfaceVariant,
        labelStyle: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500),
        side: BorderSide(
          color: isDark ? AppColors.darkOutline : AppColors.outline,
          width: 0.5,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      );

  // ── Bottom Nav ───────────────────────────────────
  static BottomNavigationBarThemeData _buildBottomNavTheme({
    required bool isDark,
  }) =>
      BottomNavigationBarThemeData(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: isDark
            ? AppColors.darkOnSurfaceVariant
            : AppColors.textTertiary,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: GoogleFonts.inter(
          fontSize: 10, fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.inter(
          fontSize: 10, fontWeight: FontWeight.w400,
        ),
      );
}
