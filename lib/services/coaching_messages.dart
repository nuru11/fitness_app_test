import 'package:fitness/data/progress_repository.dart';

/// Rule-based coaching copy (MVP — no ML). See guide.pdf “Virtual Coaching”.
class CoachingMessages {
  CoachingMessages._();

  static String weeklySummary(int completions) {
    if (completions == 0) {
      return 'Start with one short workout this week — small steps build Habesha-strong habits.';
    }
    if (completions < 3) {
      return 'Nice start — you logged $completions workout(s) this week. Aim for one more!';
    }
    if (completions < 5) {
      return 'Strong week: $completions workouts. Keep pairing movement with injera-smart meals.';
    }
    return 'Outstanding — $completions workouts this week! Rest and hydrate with local fruits.';
  }

  static String fromProgressRepo() {
    final n = ProgressRepository.instance.weeklyCompletionCount();
    return weeklySummary(n);
  }
}
