import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/auth_provider.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/sound_utils.dart';
import '../../../core/widgets/glass_card.dart';
import '../../outfit/presentation/providers/outfit_provider.dart';
import '../../outfit/presentation/widgets/weather_summary_card.dart';
import '../../wardrobe/presentation/providers/wardrobe_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserSyncProvider);
    final outfitState = ref.watch(outfitProvider);
    final wardrobeState = ref.watch(wardrobeProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting
              _Greeting(name: user?.displayName)
                  .animate()
                  .fadeIn(duration: 400.ms)
                  .slideY(begin: -0.1, duration: 400.ms),

              const SizedBox(height: 24),

              // Weather card
              if (outfitState.weather != null) ...[
                WeatherSummaryCard(
                  weather: outfitState.weather!,
                  onRefresh: () => ref.read(outfitProvider.notifier).fetchWeather(),
                ),
                const SizedBox(height: 20),
              ] else if (outfitState.status == OutfitStatus.loadingWeather) ...[
                _WeatherLoadingCard(),
                const SizedBox(height: 20),
              ],

              // Generate outfit CTA
              _GenerateCta()
                  .animate()
                  .fadeIn(delay: 200.ms, duration: 400.ms)
                  .slideY(begin: 0.1, duration: 400.ms),

              const SizedBox(height: 20),

              // Stats row
              _StatsRow(
                wardrobeCount: wardrobeState.items.length,
                outfitCount: outfitState.history.length,
              )
                  .animate()
                  .fadeIn(delay: 300.ms, duration: 400.ms),

              const SizedBox(height: 24),

              // Recent outfits
              if (outfitState.history.isNotEmpty) ...[
                _SectionHeader(
                  title: 'Son Kombinler',
                  onSeeAll: () => context.push(AppRoutes.outfitHistory),
                )
                    .animate()
                    .fadeIn(delay: 350.ms, duration: 400.ms),
                const SizedBox(height: 12),
                _RecentOutfits(outfitState: outfitState),
              ],

              // Empty wardrobe hint
              if (wardrobeState.items.isEmpty)
                _EmptyWardrobeHint()
                    .animate()
                    .fadeIn(delay: 400.ms, duration: 400.ms),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Greeting ──────────────────────────────────────────

class _Greeting extends StatelessWidget {
  const _Greeting({this.name});
  final String? name;

  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 12) return 'Günaydın';
    if (h < 18) return 'İyi günler';
    return 'İyi akşamlar';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$_greeting${name != null ? ', ${name!.split(' ').first}' : ''}',
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Bugün ne giymek istersin?',
          style: TextStyle(
            fontSize: 15,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

// ── Weather Loading ───────────────────────────────────

class _WeatherLoadingCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: AppColors.primaryContainer.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Center(
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: AppColors.primary,
        ),
      ),
    )
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .shimmer(
          duration: 1500.ms,
          color: AppColors.primaryLight.withValues(alpha: 0.3),
        );
  }
}

// ── Generate CTA ──────────────────────────────────────

class _GenerateCta extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(
      outfitProvider.select((s) => s.status == OutfitStatus.loadingAI),
    );

    return GestureDetector(
      onTap: () {
        SoundUtils.playTap();
        context.go(AppRoutes.outfit);
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: AppColors.purpleToGoldGradient,
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'AI Kombin Öner',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Hava durumuna göre kombin al',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.auto_awesome_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Stats Row ─────────────────────────────────────────

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.wardrobeCount, required this.outfitCount});
  final int wardrobeCount;
  final int outfitCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.checkroom_outlined,
            value: '$wardrobeCount',
            label: 'Kıyafet',
            color: AppColors.primary,
            onTap: () => context.go(AppRoutes.wardrobe),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            icon: Icons.style_outlined,
            value: '$outfitCount',
            label: 'Kombin',
            color: AppColors.accent,
            onTap: () => context.push(AppRoutes.outfitHistory),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
    required this.onTap,
  });
  final IconData icon;
  final String value;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        SoundUtils.playTap();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.outlineVariant),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Section Header ────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.onSeeAll});
  final String title;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        if (onSeeAll != null)
          GestureDetector(
            onTap: () {
              SoundUtils.playTap();
              onSeeAll!();
            },
            child: const Text(
              'Tümü',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }
}

// ── Recent Outfits ────────────────────────────────────

class _RecentOutfits extends ConsumerWidget {
  const _RecentOutfits({required this.outfitState});
  final OutfitState outfitState;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recent = outfitState.history.take(3).toList();

    return Column(
      children: recent.mapIndexed((i, outfit) {
        return GestureDetector(
          onTap: () {
            SoundUtils.playTap();
            context.push(AppRoutes.outfitResult, extra: outfit);
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: Row(
              children: [
                Text(outfit.weather.weatherIcon,
                    style: const TextStyle(fontSize: 28)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${outfit.items.length} parçalı kombin',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        '${outfit.weather.temperature.toStringAsFixed(0)}°C  •  ${outfit.weather.weatherDescription}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primaryContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${outfit.matchScore.toInt()}',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          )
              .animate()
              .fadeIn(delay: (i * 80).ms, duration: 300.ms),
        );
      }).toList(),
    );
  }
}

// ── Empty Wardrobe Hint ───────────────────────────────

class _EmptyWardrobeHint extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          const Icon(Icons.add_circle_outline,
              color: AppColors.primary, size: 32),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Gardrop boş',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Kıyafet ekleyerek AI kombin önerisi alabilirsin.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    SoundUtils.playTap();
                    context.go(AppRoutes.wardrobe);
                  },
                  child: const Text(
                    'Kıyafet Ekle →',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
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

// ── Extension ─────────────────────────────────────────

extension _IterableIndexed<T> on Iterable<T> {
  List<R> mapIndexed<R>(R Function(int, T) fn) {
    var i = 0;
    return map((e) => fn(i++, e)).toList();
  }
}
