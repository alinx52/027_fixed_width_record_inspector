import 'dart:async';

import 'package:flutter/services.dart';

/// Short, system-respecting haptic cues. Android skips them when the user has
/// turned touch feedback off, so the app needs no separate setting.
abstract final class AppHaptics {
  /// A choice changed: a segment, chip, toggle, menu item, or stepper value.
  static void selection() => _play(HapticFeedback.selectionClick);

  /// The primary action produced a result, or a rhythmic tap was registered.
  static void success() => _play(HapticFeedback.mediumImpact);

  /// The primary action was blocked by invalid or incomplete input.
  static void error() => _play(HapticFeedback.heavyImpact);

  static void _play(Future<void> Function() effect) {
    unawaited(effect().catchError((Object _) {}));
  }
}
