// lib/core/extensions/context_extensions.dart
// BuildContext convenience extensions for SkyStyle.

import 'package:flutter/material.dart';

extension BuildContextExtensions on BuildContext {
  // ---------------------------------------------------------------------------
  // Screen dimensions
  // ---------------------------------------------------------------------------

  /// The logical width of the current screen.
  double get screenWidth => MediaQuery.sizeOf(this).width;

  /// The logical height of the current screen.
  double get screenHeight => MediaQuery.sizeOf(this).height;

  /// The device pixel ratio.
  double get devicePixelRatio => MediaQuery.devicePixelRatioOf(this);

  /// Safe-area padding (e.g. notch, home indicator).
  EdgeInsets get viewPadding => MediaQuery.viewPaddingOf(this);

  // ---------------------------------------------------------------------------
  // Theme shortcuts
  // ---------------------------------------------------------------------------

  /// The current [ThemeData].
  ThemeData get theme => Theme.of(this);

  /// The current [ColorScheme].
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// The current [TextTheme].
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Returns [true] if the current theme brightness is dark.
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  // ---------------------------------------------------------------------------
  // Navigation
  // ---------------------------------------------------------------------------

  /// Pops the top route off the navigator stack if possible.
  void pop<T>([T? result]) => Navigator.of(this).pop(result);

  /// Returns [true] if this context has a route that can be popped.
  bool get canPop => Navigator.of(this).canPop();

  // ---------------------------------------------------------------------------
  // SnackBar
  // ---------------------------------------------------------------------------

  /// Shows a [SnackBar] with [message].
  ///
  /// If [isError] is [true] the background is coloured with the error colour;
  /// otherwise the secondary container colour is used.
  void showSnackBar(
    String message, {
    bool isError = false,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: textTheme.bodyMedium?.copyWith(
              color: isError
                  ? colorScheme.onError
                  : colorScheme.onSecondaryContainer,
            ),
          ),
          backgroundColor: isError
              ? colorScheme.error
              : colorScheme.secondaryContainer,
          duration: duration,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          action: action,
        ),
      );
  }

  // ---------------------------------------------------------------------------
  // Loading dialog
  // ---------------------------------------------------------------------------

  /// Shows a blocking circular progress dialog.
  ///
  /// Dismiss with [hideDialog].
  void showLoadingDialog({String? message}) {
    showDialog<void>(
      context: this,
      barrierDismissible: false,
      builder: (ctx) => PopScope(
        canPop: false,
        child: AlertDialog(
          content: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator.adaptive(),
              const SizedBox(width: 20),
              Flexible(
                child: Text(
                  message ?? 'Loading…',
                  style: textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Pops the top dialog from the navigation stack (typically the loading dialog).
  void hideDialog() {
    if (canPop) Navigator.of(this, rootNavigator: true).pop();
  }
}
