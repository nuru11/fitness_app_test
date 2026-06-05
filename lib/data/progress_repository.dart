import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Logged workout completion (local-first MVP).
class WorkoutLogEntry {
  WorkoutLogEntry({
    required this.workoutId,
    required this.title,
    required this.completedAt,
  });

  final String workoutId;
  final String title;
  final DateTime completedAt;

  Map<String, dynamic> toJson() => {
        'workoutId': workoutId,
        'title': title,
        'completedAt': completedAt.toIso8601String(),
      };

  factory WorkoutLogEntry.fromJson(Map<String, dynamic> json) {
    return WorkoutLogEntry(
      workoutId: json['workoutId'] as String? ?? '',
      title: json['title'] as String? ?? '',
      completedAt: DateTime.tryParse(json['completedAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}

class ProgressRepository {
  ProgressRepository._();
  static final ProgressRepository instance = ProgressRepository._();

  static const _keyLogs = 'fithabesha_workout_logs';

  List<WorkoutLogEntry> _logs = [];

  List<WorkoutLogEntry> get logs => List.unmodifiable(_logs);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_keyLogs);
    if (raw == null || raw.isEmpty) {
      _logs = [];
      return;
    }
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      _logs = list
          .map((e) => WorkoutLogEntry.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      _logs = [];
    }
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _keyLogs,
      jsonEncode(_logs.map((e) => e.toJson()).toList()),
    );
  }

  Future<void> recordWorkoutComplete({
    required String workoutId,
    required String title,
  }) async {
    _logs.add(WorkoutLogEntry(
      workoutId: workoutId,
      title: title,
      completedAt: DateTime.now(),
    ));
    await _persist();
  }

  /// Completions whose local date falls in the current calendar week (Mon–Sun).
  int weeklyCompletionCount() {
    final now = DateTime.now();
    final start = now.subtract(Duration(days: now.weekday - 1));
    final startDay = DateTime(start.year, start.month, start.day);
    return _logs.where((e) {
      final d = DateTime(
        e.completedAt.year,
        e.completedAt.month,
        e.completedAt.day,
      );
      return !d.isBefore(startDay);
    }).length;
  }

  /// Last 7 days counts for simple chart (index 0 = oldest day).
  List<int> last7DayCounts() {
    final now = DateTime.now();
    final counts = List<int>.filled(7, 0);
    for (var i = 0; i < 7; i++) {
      final day = DateTime(now.year, now.month, now.day)
          .subtract(Duration(days: 6 - i));
      counts[i] = _logs.where((e) {
        final d = DateTime(
          e.completedAt.year,
          e.completedAt.month,
          e.completedAt.day,
        );
        return d == day;
      }).length;
    }
    return counts;
  }
}
