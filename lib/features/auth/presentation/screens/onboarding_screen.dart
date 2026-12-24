import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/gradient_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0D0D1A), Color(0xFF1A1A30), Color(0xFF0D0D1A)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              children: [
                const Spacer(),

                // İkon
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: AppColors.primaryGradient,
                    ),
                    borderRadius: BorderRadius.circular(36),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.5),
                        blurRadius: 40,
                        offset: const Offset(0, 16),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.checkroom_rounded,
                    color: Colors.white,
                    size: 56,
                  ),
                ).animate().fadeIn(duration: 800.ms).scale(begin: const Offset(0.7, 0.7)),

                const SizedBox(height: 40),

                Text(
                  'Gardrobunu\nAI ile Keşfet',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                      ),
                  textAlign: TextAlign.center,
                ).animate().fadeIn(delay: 200.ms, duration: 700.ms).slideY(begin: 0.4),

                const SizedBox(height: 20),

                Text(
                  'Hava durumuna, konumuna ve\nstil DNA\'na göre kişisel kombin önerileri al.',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.white60,
                        height: 1.6,
                      ),
                  textAlign: TextAlign.center,
                ).animate().fadeIn(delay: 400.ms, duration: 700.ms),

                const Spacer(),

                // Özellikler
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _FeatureChip(icon: Icons.wb_sunny_rounded, label: 'Hava Durumu'),
                    SizedBox(width: 12),
                    _FeatureChip(icon: Icons.auto_awesome, label: 'AI Kombin'),
                    SizedBox(width: 12),
                    _FeatureChip(icon: Icons.style_rounded, label: 'Stil DNA'),
                  ],
                ).animate().fadeIn(delay: 600.ms),

                const SizedBox(height: 48),

                GradientButton(
                  label: 'Başlayalım',
                  onPressed: () => context.go(AppRoutes.login),
                ).animate().fadeIn(delay: 800.ms).slideY(begin: 0.5),

                const SizedBox(height: 16),

                TextButton(
                  onPressed: () => context.go(AppRoutes.register),
                  child: Text(
                    'Hesabın yok mu? Kayıt ol',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.primaryLight,
                        ),
                  ),
                ).animate().fadeIn(delay: 900.ms),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  const _FeatureChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.12)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.primaryLight, size: 16),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
