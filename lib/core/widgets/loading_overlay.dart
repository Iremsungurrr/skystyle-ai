import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../theme/app_colors.dart';

// ── Provider (manuel — kod üretimi yok) ──────────────

/// Global loading overlay controller.
/// null → gizli, String → göster (mesajlı veya mesajsız).
class LoadingNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void show([String? message]) => state = message ?? '';
  void hide() => state = null;
}

final loadingNotifierProvider =
    NotifierProvider<LoadingNotifier, String?>(() => LoadingNotifier());

// ── LoadingOverlay Widget ─────────────────────────────

/// [child]'ı sarar; [loadingNotifierProvider] null değilse üstünü overlay ile kapatır.
class LoadingOverlay extends ConsumerWidget {
  const LoadingOverlay({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loadingMessage = ref.watch(loadingNotifierProvider);
    final isLoading = loadingMessage != null;

    return Stack(
      children: [
        child,
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: isLoading
              ? _OverlayContent(
                  message: loadingMessage.isEmpty ? null : loadingMessage,
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}

class _OverlayContent extends StatelessWidget {
  const _OverlayContent({this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey('loading-overlay'),
      color: Colors.black.withOpacity(0.45),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                  strokeWidth: 3,
                ),
              ),
              if (message != null && message!.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  message!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ── Inline Spinner ────────────────────────────────────

class InlineLoadingIndicator extends StatelessWidget {
  const InlineLoadingIndicator({this.size = 24, this.color, super.key});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        color: color ?? AppColors.primary,
        strokeWidth: 2.5,
      ),
    );
  }
}
