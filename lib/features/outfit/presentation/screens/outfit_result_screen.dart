import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/sound_utils.dart';
import '../../../../shared/models/outfit_model.dart';
import '../providers/outfit_provider.dart';
import '../widgets/outfit_item_tile.dart';
import '../widgets/weather_summary_card.dart';

class OutfitResultScreen extends ConsumerStatefulWidget {
  const OutfitResultScreen({super.key, required this.outfit});

  final OutfitModel outfit;

  @override
  ConsumerState<OutfitResultScreen> createState() => _OutfitResultScreenState();
}

class _OutfitResultScreenState extends ConsumerState<OutfitResultScreen> {
  bool _saving = false;
  bool _saved = false;
  bool _sharing = false;
  final _screenshotController = ScreenshotController();

  @override
  Widget build(BuildContext context) {
    final outfit = widget.outfit;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: AppColors.textPrimary, size: 20),
          onPressed: () {
            SoundUtils.playTap();
            context.pop();
          },
        ),
        title: const Text(
          'Kombin Sonucu',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        actions: [
          // Paylaş butonu
          IconButton(
            icon: _sharing
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: AppColors.primary),
                  )
                : const Icon(Icons.ios_share_rounded,
                    color: AppColors.primary, size: 22),
            tooltip: 'Paylaş',
            onPressed: _sharing ? null : _handleShare,
          ),
          // Kaydet butonu
          if (!_saved)
            TextButton.icon(
              onPressed: _saving ? null : _handleSave,
              icon: _saving
                  ? const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: AppColors.primary),
                    )
                  : const Icon(Icons.bookmark_add_outlined, size: 18),
              label: Text(_saving ? '' : 'Kaydet'),
              style: TextButton.styleFrom(foregroundColor: AppColors.primary),
            )
          else
            const Padding(
              padding: EdgeInsets.only(right: 12),
              child: Icon(Icons.bookmark_rounded,
                  color: AppColors.primary, size: 22),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Score chips
            _ScoreRow(outfit: outfit),
            const SizedBox(height: 20),

            // Paylaşılabilir kart (screenshot ile yakalanır)
            Screenshot(
              controller: _screenshotController,
              child: _ShareableCard(outfit: outfit),
            ),
            const SizedBox(height: 20),

            // AI Explanation
            _AIExplanationCard(outfit: outfit),
            const SizedBox(height: 20),

            // Style notes
            if (outfit.styleNotes.isNotEmpty) ...[
              _StyleNotesCard(outfit: outfit),
              const SizedBox(height: 20),
            ],

            // Yeni kombin butonu
            OutlinedButton.icon(
              onPressed: () {
                SoundUtils.playTap();
                context.pop();
              },
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Yeni Kombin Oluştur'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleShare() async {
    SoundUtils.playTap();
    setState(() => _sharing = true);
    try {
      final imageBytes = await _screenshotController.capture(pixelRatio: 3.0);
      if (imageBytes == null) return;

      final dir = await getTemporaryDirectory();
      final file = File(
          '${dir.path}/skystyle_kombin_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(imageBytes);

      final outfit = widget.outfit;
      final text =
          'SkyStyle ile bugünkü kombinim ✨\n'
          '${outfit.weather.weatherIcon} ${outfit.weather.temperature.toStringAsFixed(0)}°C — ${outfit.weather.location}\n'
          '${outfit.items.length} parça • Puan: ${outfit.matchScore.toInt()}/100';

      await Share.shareXFiles(
        [XFile(file.path)],
        text: text,
        subject: 'SkyStyle Kombini',
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Paylaşım başarısız')),
        );
      }
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  Future<void> _handleSave() async {
    SoundUtils.playTap();
    setState(() => _saving = true);
    final ok = await ref.read(outfitProvider.notifier).saveOutfit(widget.outfit);
    setState(() {
      _saving = false;
      _saved = ok;
    });
    if (ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Kombin kaydedildi'),
          backgroundColor: AppColors.success,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}

// ── Shareable Card (screenshot içeriği) ──────────────

class _ShareableCard extends StatelessWidget {
  const _ShareableCard({required this.outfit});

  final OutfitModel outfit;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hava kartı
          WeatherSummaryCard(weather: outfit.weather),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Kıyafetler
                Row(
                  children: [
                    const Icon(Icons.checkroom_outlined,
                        size: 18, color: AppColors.primary),
                    const SizedBox(width: 8),
                    Text(
                      'Kombin (${outfit.items.length} parça)',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 14,
                  runSpacing: 10,
                  children: outfit.items
                      .map((item) => OutfitItemTile(item: item, size: 72))
                      .toList(),
                ),
                const SizedBox(height: 16),
                // SkyStyle watermark
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: AppColors.primaryGradient,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'SkyStyle AI',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: 150.ms, duration: 400.ms)
        .slideY(begin: 0.1, duration: 400.ms, curve: Curves.easeOut);
  }
}

// ── Score Row ─────────────────────────────────────────

class _ScoreRow extends StatelessWidget {
  const _ScoreRow({required this.outfit});
  final OutfitModel outfit;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _ScoreChip(label: 'Genel', score: outfit.matchScore,
            color: AppColors.primary),
        const SizedBox(width: 8),
        _ScoreChip(label: 'Hava', score: outfit.weatherCompatibilityScore,
            color: const Color(0xFF2196F3)),
        const SizedBox(width: 8),
        _ScoreChip(label: 'Stil', score: outfit.styleCompatibilityScore,
            color: const Color(0xFFD4A853)),
      ],
    )
        .animate()
        .fadeIn(duration: 400.ms)
        .slideX(begin: -0.1, duration: 400.ms, curve: Curves.easeOut);
  }
}

class _ScoreChip extends StatelessWidget {
  const _ScoreChip(
      {required this.label, required this.score, required this.color});
  final String label;
  final double score;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Text('${score.toInt()}',
                style: TextStyle(
                    color: color, fontSize: 22, fontWeight: FontWeight.w700)),
            Text(label,
                style: TextStyle(
                    color: color.withValues(alpha: 0.8),
                    fontSize: 11,
                    fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}

// ── AI Explanation ────────────────────────────────────

class _AIExplanationCard extends StatelessWidget {
  const _AIExplanationCard({required this.outfit});
  final OutfitModel outfit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF7F4FF), Color(0xFFFAF9F7)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primaryContainer),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.auto_awesome,
                    size: 18, color: AppColors.primary),
              ),
              const SizedBox(width: 10),
              const Text('AI Açıklaması',
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: AppColors.textPrimary)),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            outfit.aiExplanation.isNotEmpty
                ? outfit.aiExplanation
                : 'Bu kombin hava koşullarına ve stil tercihlerinize uygundur.',
            style: const TextStyle(
                fontSize: 14, color: AppColors.textSecondary, height: 1.6),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: 250.ms, duration: 400.ms)
        .slideY(begin: 0.1, duration: 400.ms, curve: Curves.easeOut);
  }
}

// ── Style Notes ───────────────────────────────────────

class _StyleNotesCard extends StatelessWidget {
  const _StyleNotesCard({required this.outfit});
  final OutfitModel outfit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.style_outlined, size: 18, color: AppColors.accent),
              SizedBox(width: 8),
              Text('Stil Notları',
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: AppColors.textPrimary)),
            ],
          ),
          const SizedBox(height: 12),
          ...outfit.styleNotes.map(
            (note) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    margin: const EdgeInsets.only(top: 6, right: 10),
                    decoration: const BoxDecoration(
                        color: AppColors.accent, shape: BoxShape.circle),
                  ),
                  Expanded(
                    child: Text(note,
                        style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                            height: 1.5)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: 320.ms, duration: 400.ms)
        .slideY(begin: 0.1, duration: 400.ms, curve: Curves.easeOut);
  }
}
