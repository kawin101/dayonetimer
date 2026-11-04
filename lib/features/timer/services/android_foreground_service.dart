import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';

import '../../../core/utils/duration_format.dart';
import '../data/session_store.dart';
import '../domain/session.dart';
import '../domain/timer_engine.dart';
import '../domain/timer_snapshot.dart';

/// Android foreground service that keeps the process alive while a session
/// is active and shows an ongoing notification.
///
/// The service isolate is self-sufficient: it reads the persisted session and
/// computes the notification with the same pure [TimerEngine], so the
/// notification keeps counting even if the UI isolate is gone. Notification
/// buttons are applied to the stored session here, then the main isolate is
/// told to reload.
class AndroidForegroundService {
  static const _serviceId = 4217;
  static const buttonToggle = 'toggle';
  static const buttonSkip = 'skip';
  static const messageSessionChanged = 'sessionChanged';

  bool get _supported => Platform.isAndroid;

  void init() {
    if (!_supported) return;
    FlutterForegroundTask.initCommunicationPort();
    FlutterForegroundTask.init(
      androidNotificationOptions: AndroidNotificationOptions(
        channelId: 'timer_running',
        channelName: 'Timer',
        channelDescription: 'Shows the running interval timer',
        channelImportance: NotificationChannelImportance.LOW,
        priority: NotificationPriority.LOW,
        onlyAlertOnce: true,
        visibility: NotificationVisibility.VISIBILITY_PUBLIC,
      ),
      iosNotificationOptions: const IOSNotificationOptions(
        showNotification: false,
      ),
      foregroundTaskOptions: ForegroundTaskOptions(
        eventAction: ForegroundTaskEventAction.repeat(500),
        allowWakeLock: true,
        // Keep counting if the user swipes the app away from recents.
        stopWithTask: false,
      ),
    );
  }

  Future<void> requestPermission() async {
    if (!_supported) return;
    final permission =
        await FlutterForegroundTask.checkNotificationPermission();
    if (permission != NotificationPermission.granted) {
      await FlutterForegroundTask.requestNotificationPermission();
    }
  }

  Future<void> start() async {
    if (!_supported) return;
    if (await FlutterForegroundTask.isRunningService) {
      // Push a fresh notification immediately instead of waiting for a tick.
      FlutterForegroundTask.sendDataToTask(messageSessionChanged);
      return;
    }
    await FlutterForegroundTask.startService(
      serviceId: _serviceId,
      serviceTypes: [ForegroundServiceTypes.specialUse],
      notificationTitle: ' ',
      notificationText: ' ',
      callback: startTimerTaskCallback,
    );
  }

  Future<void> stop() async {
    if (!_supported) return;
    if (await FlutterForegroundTask.isRunningService) {
      await FlutterForegroundTask.stopService();
    }
  }

  void addMessageListener(void Function(Object data) onData) {
    if (_supported) FlutterForegroundTask.addTaskDataCallback(onData);
  }

  void removeMessageListener(void Function(Object data) onData) {
    if (_supported) FlutterForegroundTask.removeTaskDataCallback(onData);
  }
}

@pragma('vm:entry-point')
void startTimerTaskCallback() {
  FlutterForegroundTask.setTaskHandler(TimerTaskHandler());
}

class TimerTaskHandler extends TaskHandler {
  final _store = SessionStore();
  TimerSession? _session;
  TimerEngine? _engine;
  BackgroundStrings _strings = BackgroundStrings.fallback;
  String? _lastNotificationKey;
  int _reloadCounter = 0;

  @override
  Future<void> onStart(DateTime timestamp, TaskStarter starter) => _reload();

  Future<void> _reload() async {
    _strings = await _store.loadStrings();
    final session = await _store.load();
    if (session?.routine != _session?.routine ||
        !mapEquals(session?.extraTime, _session?.extraTime)) {
      _engine = session == null
          ? null
          : TimerEngine.forRoutine(
              session.routine,
              prepareName: _strings.prepare,
              cooldownName: _strings.cooldown,
              extraTime: session.extraTime,
            );
    }
    _session = session;
    _lastNotificationKey = null;
    _render(DateTime.now());
  }

  @override
  void onRepeatEvent(DateTime timestamp) {
    // The main isolate notifies us of changes, but re-read every few seconds
    // in case that message was lost (e.g. UI isolate died mid-send).
    if (++_reloadCounter % 6 == 0) {
      unawaited(_reload());
    } else {
      _render(DateTime.now());
    }
  }

  void _render(DateTime now) {
    final session = _session;
    final engine = _engine;
    if (session == null || engine == null) return;
    final snap = engine.snapshot(session, now);
    final key = '${snap.status}|${snap.segment?.index}|${snap.displaySeconds}';
    if (key == _lastNotificationKey) return;
    _lastNotificationKey = key;

    FlutterForegroundTask.updateService(
      notificationTitle: _title(snap),
      notificationText: _text(snap),
      notificationButtons: [
        if (snap.status != TimerStatus.finished)
          NotificationButton(
            id: AndroidForegroundService.buttonToggle,
            text: snap.status == TimerStatus.running
                ? _strings.pause
                : _strings.resume,
          ),
        if (snap.status != TimerStatus.finished)
          NotificationButton(
            id: AndroidForegroundService.buttonSkip,
            text: _strings.next,
          ),
      ],
    );
  }

  String _title(TimerSnapshot snap) {
    if (snap.status == TimerStatus.finished) return _strings.finished;
    final name = snap.segment?.name ?? '';
    final time = formatSeconds(snap.displaySeconds);
    return snap.status == TimerStatus.paused
        ? '$name  $time  (${_strings.paused})'
        : '$name  $time';
  }

  String _text(TimerSnapshot snap) {
    final round = snap.round;
    final roundText = round == null
        ? ''
        : '${_strings.round(round, snap.totalRounds)}  ·  ';
    return '$roundText${formatDuration(snap.totalRemaining)}';
  }

  @override
  void onNotificationButtonPressed(String id) {
    unawaited(_applyButton(id));
  }

  Future<void> _applyButton(String id) async {
    await _reload();
    final session = _session;
    final engine = _engine;
    if (session == null || engine == null) return;
    final now = DateTime.now();
    final updated = switch (id) {
      AndroidForegroundService.buttonToggle =>
        session.status == TimerStatus.running
            ? engine.pause(session, now)
            : engine.start(session, now),
      AndroidForegroundService.buttonSkip => engine.skip(session, now),
      _ => session,
    };
    _session = updated;
    await _store.save(updated);
    _lastNotificationKey = null;
    _render(now);
    FlutterForegroundTask.sendDataToMain(
      AndroidForegroundService.messageSessionChanged,
    );
  }

  @override
  void onReceiveData(Object data) {
    if (data == AndroidForegroundService.messageSessionChanged) {
      unawaited(_reload());
    }
  }

  @override
  void onNotificationPressed() => FlutterForegroundTask.launchApp('/timer');

  @override
  Future<void> onDestroy(DateTime timestamp, bool isTimeout) async {}
}
