import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/sound_utils.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../providers/outfit_provider.dart';
import '../widgets/weather_summary_card.dart';

class OutfitScreen extends ConsumerWidget {
  const OutfitScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(outfitProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Kombin Öner',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded, color: AppColors.textSecondary),
            tooltip: 'Kombin Geçmişi',
            onPressed: () {
              SoundUtils.playTap();
              context.push(AppRoutes.outfitHistory);
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          _Body(state: state),
          if (state.isLoading) _LoadingOverlay(message: state.loadingMessage),
        ],
      ),
    );
  }
}

// ── Body ──────────────────────────────────────────────

class _Body extends ConsumerWidget {
  const _Body({required this.state});

  final OutfitState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Weather section
          _WeatherSection(state: state),
          const SizedBox(height: 28),

          // Generate button
          if (state.weather != null) ...[
            _GenerateButton(state: state),
            const SizedBox(height: 24),
          ],

          // Error banner
          if (state.status == OutfitStatus.error && state.error != null)
            _ErrorBanner(
              message: state.error!,
              onDismiss: () => ref.read(outfitProvider.notifier).clearError(),
            ),

          // Info cards
          _InfoSection(state: state),
        ],
      ),
    );
  }
}

// ── Weather Section ───────────────────────────────────

class _WeatherSection extends ConsumerWidget {
  const _WeatherSection({required this.state});

  final OutfitState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (state.status == OutfitStatus.loadingWeather) {
      return _WeatherShimmer();
    }

    if (state.weather == null) {
      return _WeatherError(
        onRetry: () => ref.read(outfitProvider.notifier).fetchWeather(),
      );
    }

    return WeatherSummaryCard(
      weather: state.weather!,
      onRefresh: () {
        SoundUtils.playTap();
        ref.read(outfitProvider.notifier).fetchWeather();
      },
    );
  }
}

class _WeatherShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: AppColors.primaryContainer.withOpacity(0.4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: AppColors.primary,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Konum alınıyor...',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    )
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .shimmer(
          duration: 1500.ms,
          color: AppColors.primaryLight.withOpacity(0.3),
        );
  }
}

class _WeatherError extends StatelessWidget {
  const _WeatherError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.errorContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Icon(Icons.location_off_outlined,
              size: 40, color: AppColors.error),
          const SizedBox(height: 12),
          const Text(
            'Konum alınamadı',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Konum iznini kontrol edin',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 16),
          TextButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_rounded, size: 16),
            label: const Text('Tekrar Dene'),
          ),
        ],
      ),
    );
  }
}

// ── Generate Button ───────────────────────────────────

class _GenerateButton extends ConsumerWidget {
  const _GenerateButton({required this.state});

  final OutfitState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GradientButton(
      label: 'Kombin Oluştur',
      isLoading: state.status == OutfitStatus.loadingAI,
      icon: const Icon(Icons.auto_awesome_rounded,
          color: Colors.white, size: 20),
      onPressed: () async {
        SoundUtils.playTap();
        final outfit =
            await ref.read(outfitProvider.notifier).generateOutfit();
        if (outfit != null && context.mounted) {
          context.push(AppRoutes.outfitResult, extra: outfit);
          ref.read(outfitProvider.notifier).resetOutfit();
        }
      },
    )
        .animate()
        .fadeIn(delay: 200.ms, duration: 400.ms)
        .slideY(begin: 0.2, duration: 400.ms, curve: Curves.easeOut);
  }
}

// ── Error Banner ──────────────────────────────────────

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message, required this.onDismiss});

  final String message;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.errorContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: AppColors.error, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: AppColors.error,
                fontSize: 13,
              ),
            ),
          ),
          GestureDetector(
            onTap: onDismiss,
            child: const Icon(Icons.close, color: AppColors.error, size: 18),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 200.ms)
        .slideY(begin: -0.2, duration: 200.ms);
  }
}

// ── Info Section ──────────────────────────────────────

class _InfoSection extends StatelessWidget {
  const _InfoSection({required this.state});

  final OutfitState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Nasıl Çalışır?',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        ..._steps.mapIndexed(
          (i, step) => _StepCard(
            index: i + 1,
            icon: step.$1,
            title: step.$2,
            description: step.$3,
          ).animate().fadeIn(
                delay: (200 + i * 80).ms,
                duration: 400.ms,
              ),
        ),
      ],
    );
  }

  static const _steps = [
    (Icons.location_on_outlined, 'Konumunuzu Alır', 'Bulunduğunuz yerin hava durumunu analiz eder.'),
    (Icons.checkroom_outlined, 'Gardrobu İnceler', 'Ekli kıyafetlerinizi hava koşullarıyla karşılaştırır.'),
    (Icons.auto_awesome_outlined, 'AI Kombin Kurar', 'GPT-4o, size en uygun kombini seçer ve açıklar.'),
  ];
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.index,
    required this.icon,
    required this.title,
    required this.description,
  });

  final int index;
  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Loading Overlay ───────────────────────────────────

class _LoadingOverlay extends StatelessWidget {
  const _LoadingOverlay({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        color: Colors.black.withOpacity(0.45),
        child: Center(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 40),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(
                  width: 42,
                  height: 42,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Bu işlem birkaç saniye sürebilir',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ).animate().fadeIn(duration: 200.ms),
    );
  }
}

// ── Extension ─────────────────────────────────────────

extension _IterableIndexed<T> on Iterable<T> {
  Iterable<R> mapIndexed<R>(R Function(int, T) fn) sync* {
    var i = 0;
    for (final element in this) {
      yield fn(i++, element);
    }
  }
}
