// lib/core/utils/color_utils.dart
// Colour conversion, harmony checking, and named-colour utilities.

import 'dart:math' as math;

import 'package:flutter/material.dart';

class ColorUtils {
  ColorUtils._();

  // ---------------------------------------------------------------------------
  // Conversion
  // ---------------------------------------------------------------------------

  /// Converts a CSS hex string (e.g. `'#FF5733'`, `'FF5733'`, `'#F53'`) to a
  /// Flutter [Color].
  ///
  /// Throws [ArgumentError] if the string is not a valid hex colour.
  static Color hexToColor(String hex) {
    final cleaned = hex.replaceFirst('#', '').trim();

    // Expand shorthand: ABC -> AABBCC
    final expanded = cleaned.length == 3
        ? cleaned.split('').map((c) => '$c$c').join()
        : cleaned;

    if (expanded.length != 6 && expanded.length != 8) {
      throw ArgumentError('Invalid hex colour: $hex');
    }

    final withAlpha = expanded.length == 6 ? 'FF$expanded' : expanded;
    final value = int.parse(withAlpha, radix: 16);
    return Color(value);
  }

  /// Converts a Flutter [Color] to an uppercase hex string without the `#`
  /// prefix (e.g. `'FF5733'`).
  static String colorToHex(Color color) {
    return color.value.toRadixString(16).toUpperCase().padLeft(8, '0').substring(2);
  }

  // ---------------------------------------------------------------------------
  // Brightness
  // ---------------------------------------------------------------------------

  /// Returns [true] if [color] is perceptually light.
  ///
  /// Uses the W3C relative luminance formula.
  static bool isLightColor(Color color) {
    // Linearise sRGB components.
    double linearise(double channel) {
      return channel <= 0.03928
          ? channel / 12.92
          : math.pow((channel + 0.055) / 1.055, 2.4).toDouble();
    }

    final r = linearise(color.red / 255);
    final g = linearise(color.green / 255);
    final b = linearise(color.blue / 255);

    final luminance = 0.2126 * r + 0.7152 * g + 0.0722 * b;
    return luminance > 0.179;
  }

  // ---------------------------------------------------------------------------
  // Harmony
  // ---------------------------------------------------------------------------

  /// Returns a list of [count] complementary colours obtained by rotating the
  /// hue of [color] in equal steps.
  ///
  /// Default [count] is 3 (produces a triadic palette including [color]).
  static List<Color> getComplementaryColors(Color color, {int count = 3}) {
    assert(count >= 1, 'count must be >= 1');

    final hsl = HSLColor.fromColor(color);
    final step = 360 / count;

    return List.generate(count, (i) {
      final newHue = (hsl.hue + step * i) % 360;
      return hsl.withHue(newHue).toColor();
    });
  }

  /// Returns [true] if [a] and [b] are harmonious colours.
  ///
  /// Two colours are considered harmonious when:
  /// - Either is achromatic (saturation < 0.15), **or**
  /// - Their hue difference is within 30 degrees (analogous).
  static bool colorsAreHarmonious(Color a, Color b) {
    final hslA = HSLColor.fromColor(a);
    final hslB = HSLColor.fromColor(b);

    const achromaticThreshold = 0.15;

    if (hslA.saturation < achromaticThreshold ||
        hslB.saturation < achromaticThreshold) {
      return true;
    }

    final diff = (hslA.hue - hslB.hue).abs();
    final wrappedDiff = diff > 180 ? 360 - diff : diff;
    return wrappedDiff <= 30;
  }

  // ---------------------------------------------------------------------------
  // Named colour map
  // ---------------------------------------------------------------------------

  /// A map from common colour name strings to their [Color] values.
  ///
  /// Useful for tagging wardrobe items and generating outfit suggestions.
  static const Map<String, Color> colorNameMap = {
    'white': Color(0xFFFFFFFF),
    'black': Color(0xFF000000),
    'beige': Color(0xFFF5F5DC),
    'grey': Color(0xFF808080),
    'navy': Color(0xFF001F5B),
    'red': Color(0xFFE53935),
    'blue': Color(0xFF1E88E5),
    'green': Color(0xFF43A047),
    'yellow': Color(0xFFFDD835),
    'pink': Color(0xFFE91E8C),
    'purple': Color(0xFF8E24AA),
    'orange': Color(0xFFEF6C00),
    'brown': Color(0xFF6D4C41),
    'cream': Color(0xFFFFFDD0),
  };

  /// Returns the nearest colour name for [color] based on minimum Euclidean
  /// distance in RGB space, or `'unknown'` if [colorNameMap] is empty.
  static String nearestColorName(Color color) {
    if (colorNameMap.isEmpty) return 'unknown';

    String nearest = colorNameMap.keys.first;
    double minDistance = double.infinity;

    for (final entry in colorNameMap.entries) {
      final d = _rgbDistance(color, entry.value);
      if (d < minDistance) {
        minDistance = d;
        nearest = entry.key;
      }
    }

    return nearest;
  }

  /// Euclidean distance between two colours in RGB space.
  static double _rgbDistance(Color a, Color b) {
    final dr = (a.red - b.red).toDouble();
    final dg = (a.green - b.green).toDouble();
    final db = (a.blue - b.blue).toDouble();
    return math.sqrt(dr * dr + dg * dg + db * db);
  }
}
