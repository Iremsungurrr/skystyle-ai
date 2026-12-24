// lib/core/extensions/datetime_extensions.dart
// Handy DateTime extension methods for SkyStyle.

import 'package:intl/intl.dart';

extension DateTimeExtensions on DateTime {
  // ---------------------------------------------------------------------------
  // Comparisons
  // ---------------------------------------------------------------------------

  /// Returns [true] if this [DateTime] falls on today's date (local timezone).
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Returns [true] if this [DateTime] falls on yesterday's date.
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  // ---------------------------------------------------------------------------
  // Formatting
  // ---------------------------------------------------------------------------

  /// Short format: `May 14` (MMM d).
  String get formatShort => DateFormat('MMM d').format(this);

  /// Full format: `Wednesday, 14 May 2026`.
  String get formatFull => DateFormat('EEEE, d MMMM yyyy').format(this);

  /// Time format: `14:35` (24 h).
  String get formatTime => DateFormat('HH:mm').format(this);

  /// Combined date-time: `14 May 2026 at 14:35`.
  String get formatDateTime =>
      DateFormat("d MMM yyyy 'at' HH:mm").format(this);

  // ---------------------------------------------------------------------------
  // Relative representation
  // ---------------------------------------------------------------------------

  /// Returns a human-readable relative string:
  /// - `'Today'` if the date is today
  /// - `'Yesterday'` if the date was yesterday
  /// - `'N days ago'` for up to 29 days
  /// - Falls back to [formatShort] for older dates.
  String get toRelative {
    if (isToday) return 'Today';
    if (isYesterday) return 'Yesterday';

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dateOnly = DateTime(year, month, day);
    final diff = today.difference(dateOnly).inDays;

    if (diff > 0 && diff < 30) return '$diff days ago';
    return formatShort;
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  /// Returns a new [DateTime] at the start of this day (00:00:00.000).
  DateTime get startOfDay => DateTime(year, month, day);

  /// Returns a new [DateTime] at the end of this day (23:59:59.999).
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);
}
