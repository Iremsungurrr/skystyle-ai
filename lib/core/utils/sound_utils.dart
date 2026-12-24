import 'package:flutter/services.dart';

abstract final class SoundUtils {
  static Future<void> playTap() async {
    unawaited(SystemSound.play(SystemSoundType.click));
    unawaited(HapticFeedback.lightImpact());
  }
}

// Ignore unused-future warning for fire-and-forget calls.
void unawaited(Future<void> future) {}
