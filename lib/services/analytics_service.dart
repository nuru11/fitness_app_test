import 'package:flutter/foundation.dart';

/// Alpha telemetry hook — logs only; swap for Firebase/PostHog later (guide.pdf Phase 4).
class FitHabeshaAnalytics {
  FitHabeshaAnalytics._();

  static void logEvent(String name, [Map<String, String>? params]) {
    if (kDebugMode) {
      debugPrint('[FitHabeshaAnalytics] $name ${params ?? {}}');
    }
  }

  static void screen(String name) => logEvent('screen_view', {'screen': name});

  static void workoutComplete(String workoutId) =>
      logEvent('workout_complete', {'workout_id': workoutId});
}
