import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

// ---------------------------------------------------------------------------
// Error type enum
// ---------------------------------------------------------------------------
enum AppErrorType {
  generic,
  noInternet,
  empty,
  notFound,
  server,
}

// ---------------------------------------------------------------------------
// AppErrorWidget
// ---------------------------------------------------------------------------

/// Reusable error / empty-state display widget.
///
/// Use [AppErrorWidget.fullScreen] for full-page errors and
/// [AppErrorWidget.inline] for embedded error cards.
class AppErrorWidget extends StatelessWidget {
  const AppErrorWidget._({
    required this.title,
    required this.message,
    required this.type,
    required this.fullScreen,
    this.onRetry,
    this.retryLabel,
    super.key,
  });

  /// Full-screen variant – fills the available space.
  factory AppErrorWidget.fullScreen({
    AppErrorType type = AppErrorType.generic,
    String? title,
    String? message,
    VoidCallback? onRetry,
    String? retryLabel,
    Key? key,
  }) {
    final defaults = _defaultsFor(type);
    return AppErrorWidget._(
      title: title ?? defaults.$1,
      message: message ?? defaults.$2,
      type: type,
      fullScreen: true,
      onRetry: onRetry,
      retryLabel: retryLabel,
      key: key,
    );
  }

  /// Inline variant – compact, fits inside a column or card.
  factory AppErrorWidget.inline({
    AppErrorType type = AppErrorType.generic,
    String? title,
    String? message,
    VoidCallback? onRetry,
    String? retryLabel,
    Key? key,
  }) {
    final defaults = _defaultsFor(type);
    return AppErrorWidget._(
      title: title ?? defaults.$1,
      message: message ?? defaults.$2,
      type: type,
      fullScreen: false,
      onRetry: onRetry,
      retryLabel: retryLabel,
      key: key,
    );
  }

  final String title;
  final String message;
  final AppErrorType type;
  final bool fullScreen;
  final VoidCallback? onRetry;
  final String? retryLabel;

  static (String, String) _defaultsFor(AppErrorType type) {
    switch (type) {
      case AppErrorType.noInternet:
        return (
          'No Internet Connection',
          'Please check your connection and try again.',
        );
      case AppErrorType.empty:
        return (
          'Nothing here yet',
          'Add some items to get started.',
        );
      case AppErrorType.notFound:
        return (
          'Not Found',
          'The item you are looking for could not be found.',
        );
      case AppErrorType.server:
        return (
          'Server Error',
          'Something went wrong on our end. Please try again later.',
        );
      case AppErrorType.generic:
        return (
          'Something went wrong',
          'An unexpected error occurred. Please try again.',
        );
    }
  }

  String _emojiFor(AppErrorType type) {
    switch (type) {
      case AppErrorType.noInternet:
        return '📡';
      case AppErrorType.empty:
        return '🗂️';
      case AppErrorType.notFound:
        return '🔍';
      case AppErrorType.server:
        return '🛠️';
      case AppErrorType.generic:
        return '⚠️';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final content = Column(
      mainAxisSize: fullScreen ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _IllustrationWidget(
          emoji: _emojiFor(type),
          type: type,
          compact: !fullScreen,
        ),
        SizedBox(height: fullScreen ? 24 : 16),
        Text(
          title,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            message,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        if (onRetry != null) ...[
          SizedBox(height: fullScreen ? 32 : 20),
          _RetryButton(
            label: retryLabel ?? 'Try Again',
            onRetry: onRetry!,
          ),
        ],
      ],
    );

    if (fullScreen) {
      return SizedBox.expand(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.sizeOf(context).height * 0.6,
            ),
            child: content,
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: content,
    );
  }
}

// ---------------------------------------------------------------------------
// Private sub-widgets
// ---------------------------------------------------------------------------

class _IllustrationWidget extends StatelessWidget {
  const _IllustrationWidget({
    required this.emoji,
    required this.type,
    required this.compact,
  });

  final String emoji;
  final AppErrorType type;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final size = compact ? 56.0 : 96.0;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _backgroundColorFor(type),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          emoji,
          style: TextStyle(fontSize: compact ? 28 : 48),
        ),
      ),
    );
  }

  Color _backgroundColorFor(AppErrorType type) {
    switch (type) {
      case AppErrorType.noInternet:
        return AppColors.warningContainer;
      case AppErrorType.empty:
        return AppColors.primaryContainer;
      case AppErrorType.notFound:
        return AppColors.infoContainer;
      case AppErrorType.server:
        return AppColors.errorContainer;
      case AppErrorType.generic:
        return AppColors.surfaceVariant;
    }
  }
}

class _RetryButton extends StatelessWidget {
  const _RetryButton({
    required this.label,
    required this.onRetry,
  });

  final String label;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onRetry,
      icon: const Icon(Icons.refresh_rounded, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        minimumSize: const Size(160, 44),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 0,
      ),
    );
  }
}
