// lib/core/extensions/string_extensions.dart
// Commonly used String extension methods.

extension StringExtensions on String {
  // ---------------------------------------------------------------------------
  // Validation
  // ---------------------------------------------------------------------------

  /// Returns [true] if this string is a valid email address.
  bool get isValidEmail {
    if (isEmpty) return false;
    final regex = RegExp(
      r'^[a-zA-Z0-9.!#$%&'
      r"'*+\/=?^_`{|}~-]+"
      r'@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?'
      r'(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)+$',
    );
    return regex.hasMatch(trim());
  }

  /// Returns [true] if this string meets the password requirements:
  /// - Minimum 8 characters
  /// - At least one uppercase letter
  /// - At least one digit
  bool get isValidPassword {
    if (length < 8) return false;
    final hasUpper = RegExp(r'[A-Z]').hasMatch(this);
    final hasDigit = RegExp(r'\d').hasMatch(this);
    return hasUpper && hasDigit;
  }

  // ---------------------------------------------------------------------------
  // Formatting
  // ---------------------------------------------------------------------------

  /// Returns this string with its first character uppercased.
  /// Returns an empty string if the receiver is empty.
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Converts a string to Title Case (first letter of each word uppercased).
  String get titleCase {
    if (isEmpty) return this;
    return split(' ')
        .map((word) => word.isEmpty ? word : word.capitalize)
        .join(' ');
  }

  // ---------------------------------------------------------------------------
  // Null-safety helpers
  // ---------------------------------------------------------------------------

  /// Returns [true] if the string is empty (safe to call on non-nullable String;
  /// mirrors the nullable extension below).
  bool get isNullOrEmpty => isEmpty;
}

extension NullableStringExtensions on String? {
  /// Returns [true] if the string is null or empty.
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  /// Returns the string if non-null and non-empty, otherwise returns [fallback].
  String orElse(String fallback) =>
      (this == null || this!.isEmpty) ? fallback : this!;
}
