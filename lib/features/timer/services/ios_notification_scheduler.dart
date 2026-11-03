import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../domain/cue.dart';

/// iOS fallback: when the app goes to the background, every upcoming phase
/// change is scheduled as a local notification so the user still gets an
/// alert if iOS suspends the app. Everything is cancelled on return to the
/// foreground, where the in-app timer takes over again.
class IosNotificationScheduler {
  /// iOS keeps at most 64 pending local notifications per app.
  static const maxPending = 60;

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  bool get _supported => Platform.isIOS;

  Future<void> init() async {
    if (!_supported || _initialized) return;
    tzdata.initializeTimeZones();
    await _plugin.initialize(
      settings: const InitializationSettings(
        iOS: DarwinInitializationSettings(
          // Asked explicitly when the first timer starts, not at launch.
          requestAlertPermission: false,
          requestSoundPermission: false,
          requestBadgePermission: false,
        ),
      ),
    );
    _initialized = true;
  }

  Future<void> requestPermission() async {
    if (!_supported) return;
    await init();
    await _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, sound: true);
  }

  /// [title] renders the notification text for each cue.
  Future<void> schedule(
    List<ScheduledCue> cues, {
    required String Function(Cue cue) title,
    required String Function(Cue cue) body,
  }) async {
    if (!_supported) return;
    await init();
    await cancelAll();
    const details = NotificationDetails(
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBanner: true,
        presentSound: true,
        // Default system sound. To use a custom one, add a .caf/.wav (<30s)
        // to the Runner target and set `sound: 'phase_change.wav'`.
        interruptionLevel: InterruptionLevel.active,
        threadIdentifier: 'timer',
      ),
    );
    final now = DateTime.now();
    var id = 1;
    for (final c in cues.take(maxPending)) {
      if (!c.fireAt.isAfter(now)) continue;
      await _plugin.zonedSchedule(
        id: id++,
        scheduledDate: tz.TZDateTime.from(c.fireAt.toUtc(), tz.UTC),
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: title(c.cue),
        body: body(c.cue),
      );
    }
  }

  Future<void> cancelAll() async {
    if (!_supported || !_initialized) return;
    await _plugin.cancelAll();
  }
}
