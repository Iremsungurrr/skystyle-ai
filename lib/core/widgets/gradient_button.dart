import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../theme/app_colors.dart';

/// Gradient arka planlı, animasyonlu buton bileşeni.
class GradientButton extends StatelessWidget {
  const GradientButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.gradient,
    this.icon,
    this.isLoading = false,
    this.isDisabled = false,
    this.height = 56,
    this.borderRadius = 16,
    this.textStyle,
  });

  final String label;
  final VoidCallback? onPressed;
  final Gradient? gradient;
  final Widget? icon;
  final bool isLoading;
  final bool isDisabled;
  final double height;
  final double borderRadius;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final effectiveGradient = gradient ??
        const LinearGradient(
          colors: AppColors.primaryGradient,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        );

    return GestureDetector(
      onTap: (isDisabled || isLoading) ? null : onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: height,
        decoration: BoxDecoration(
          gradient: (isDisabled || isLoading)
              ? const LinearGradient(
                  colors: [
                    AppColors.textTertiary,
                    AppColors.textTertiary,
                  ],
                )
              : effectiveGradient,
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: (isDisabled || isLoading)
              ? []
              : [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.35),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation(Colors.white),
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (icon != null) ...[
                      icon!,
                      const SizedBox(width: 8),
                    ],
                    Text(
                      label,
                      style: textStyle ??
                          Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                    ),
                  ],
                ),
        ),
      )
          .animate()
          .scale(
            begin: const Offset(1, 1),
            duration: const Duration(milliseconds: 100),
          ),
    );
  }
}
