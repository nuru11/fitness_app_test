import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Weekly nudge using periodic notification (no timezone package).
class NotificationService {
  NotificationService._();

  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static bool _ready = false;

  static Future<void> init() async {
    if (_ready) return;
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    const settings = InitializationSettings(android: android, iOS: ios);
    await _plugin.initialize(settings);
    _ready = true;
  }

  /// Repeats approximately every 7 days (OS-dependent for exact timing).
  static Future<void> scheduleWeeklyReminder() async {
    if (!_ready) await init();
    try {
      await _plugin.periodicallyShow(
        92001,
        'FitHabesha',
        'Plan one workout and a Habesha-balanced meal this week.',
        RepeatInterval.weekly,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'fithabesha_wellness',
            'Wellness reminders',
            channelDescription: 'Weekly FitHabesha coaching nudge',
            importance: Importance.defaultImportance,
          ),
          iOS: DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    } catch (e, st) {
      if (kDebugMode) {
        debugPrint('NotificationService.scheduleWeeklyReminder: $e\n$st');
      }
    }
  }
}
