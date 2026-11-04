import 'dart:async';
import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../../core/clock/clock.dart';
import '../../../core/l10n/gen/app_localizations.dart';
import '../../routines/domain/routine.dart';
import '../../settings/application/settings_controller.dart';
import '../../settings/domain/app_settings.dart';
import '../data/session_store.dart';
import '../domain/cue.dart';
import '../domain/session.dart';
import '../domain/timeline.dart';
import '../domain/timer_engine.dart';
import '../domain/timer_snapshot.dart';
import '../services/alert_service.dart';
import '../services/android_foreground_service.dart';
import '../services/ios_notification_scheduler.dart';

final clockProvider = Provider<Clock>((ref) => MonotonicClock());
final sessionStoreProvider = Provider((ref) => SessionStore());
final alertServiceProvider = Provider((ref) {
  final service = AlertService();
  ref.onDispose(service.dispose);
  return service;
});
final foregroundServiceProvider = Provider((ref) => AndroidForegroundService());
final iosSchedulerProvider = Provider((ref) => IosNotificationScheduler());

class TimerViewState {
  const TimerViewState({this.session, this.snapshot});

  /// Null when no routine is loaded into the timer.
  final TimerSession? session;
  final TimerSnapshot? snapshot;

  bool get isActive =>
      session != null &&
      (snapshot?.status == TimerStatus.running ||
          snapshot?.status == TimerStatus.paused);
}

final timerControllerProvider =
    NotifierProvider<TimerController, TimerViewState>(TimerController.new);

/// Glue between the pure [TimerEngine] and the platform: ticks, alerts,
/// persistence, wakelock, background services and app lifecycle.
///
/// Ticks only trigger a recompute from timestamps; their count and spacing
/// never affect the time shown.
class TimerController extends Notifier<TimerViewState> {
  static const _tickInterval = Duration(milliseconds: 100);

  TimerEngine? _engine;
  Timer? _ticker;
  Duration _lastElapsed = Duration.zero;
  DateTime? _lastTickAt;
  AppLifecycleListener? _lifecycle;
  StreamSubscription<AudioInterruptionEvent>? _interruptions;
  bool _inBackground = false;
  bool _initialized = false;
  bool _permissionsRequested = false;

  Clock get _clock => ref.read(clockProvider);
  AlertService get _alerts => ref.read(alertServiceProvider);
  AndroidForegroundService get _fg => ref.read(foregroundServiceProvider);
  IosNotificationScheduler get _ios => ref.read(iosSchedulerProvider);
  SessionStore get _store => ref.read(sessionStoreProvider);
  AppSettings get _settings => ref.read(settingsProvider);

  AppLocalizations get _l10n =>
      lookupAppLocalizations(Locale(_settings.language.code));

  @override
  TimerViewState build() {
    ref.listen(
      settingsProvider,
      (prev, next) => _onSettingsChanged(prev, next),
    );
    // Captured now: Riverpod forbids ref.read inside onDispose.
    final fg = _fg;
    ref.onDispose(() {
      _ticker?.cancel();
      _lifecycle?.dispose();
      _interruptions?.cancel();
      fg.removeMessageListener(_onServiceMessage);
    });
    return const TimerViewState();
  }

  // ------------------------------------------------------------- lifecycle

  /// Call once at startup. Restores a session that was running or paused when
  /// the app was killed; returns true if one was restored.
  Future<bool> init() async {
    if (_initialized) return state.isActive;
    _initialized = true;

    _fg.init();
    await _alerts.init();
    await _alerts.applySettings(_settings);
    await _ios.init();
    await _saveBackgroundStrings();

    _lifecycle = AppLifecycleListener(onStateChange: _onLifecycle);
    _interruptions = _alerts.interruptions.listen(_onInterruption);
    _fg.addMessageListener(_onServiceMessage);

    final restored = await _store.load();
    if (restored == null) return false;
    final engine = _buildEngine(restored.routine);
    final settled = engine.settle(restored, _clock.now());
    if (settled.status == TimerStatus.finished ||
        settled.status == TimerStatus.idle) {
      await _store.save(null);
      await _fg.stop();
      return false;
    }
    _adopt(settled);
    return true;
  }

  void _onLifecycle(AppLifecycleState s) {
    switch (s) {
      case AppLifecycleState.resumed:
        _inBackground = false;
        final clock = _clock;
        if (clock is MonotonicClock) clock.resync();
        unawaited(_ios.cancelAll());
        unawaited(_reloadFromStore());
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        if (_inBackground) return;
        _inBackground = true;
        unawaited(_scheduleIosFallback());
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
        break;
    }
  }

  void _onInterruption(AudioInterruptionEvent event) {
    if (!event.begin || event.type == AudioInterruptionType.duck) return;
    if (_settings.autoPauseOnInterruption &&
        state.snapshot?.status == TimerStatus.running) {
      pause();
    }
  }

  void _onServiceMessage(Object data) {
    if (data == AndroidForegroundService.messageSessionChanged) {
      unawaited(_reloadFromStore());
    }
  }

  /// The Android notification buttons edit the stored session directly.
  Future<void> _reloadFromStore() async {
    final stored = await _store.load();
    final current = state.session;
    if (stored == null || current == null || stored == current) return;
    if (stored.routine.id != current.routine.id) return;
    _adopt(stored);
  }

  void _onSettingsChanged(AppSettings? prev, AppSettings next) {
    unawaited(_alerts.applySettings(next));
    if (prev?.language != next.language) {
      unawaited(_saveBackgroundStrings());
      final session = state.session;
      if (session != null) {
        _buildEngine(session.routine, extraTime: session.extraTime);
        _emit(session);
      }
    }
    _syncWakelock();
  }

  // -------------------------------------------------------------- commands

  /// Loads a routine into the timer, replacing any current session.
  void load(Routine routine) {
    final current = state.session;
    if (current != null &&
        current.routine == routine &&
        state.snapshot?.status != TimerStatus.finished) {
      return; // already loaded; keep progress
    }
    final engine = _buildEngine(routine);
    _apply(engine.initial(routine));
  }

  /// Applies an edited routine to the loaded session. An idle or finished
  /// session starts fresh; an active one keeps its elapsed time (clamped to
  /// the new length) and stays paused, since the phases may have moved.
  void replaceRoutine(Routine routine) {
    final s = state.session;
    final old = _engine;
    if (s == null || old == null || s.routine.id != routine.id) return;
    final status = state.snapshot?.status;
    final elapsed = old.elapsed(s, _clock.now());
    final engine = _buildEngine(routine);
    final active =
        status == TimerStatus.running || status == TimerStatus.paused;
    if (!active || elapsed >= engine.timeline.total) {
      _apply(engine.initial(routine));
      return;
    }
    _apply(
      TimerSession(
        routine: routine,
        status: TimerStatus.paused,
        anchorElapsed: elapsed,
      ),
    );
  }

  Future<void> start() async {
    final s = state.session;
    final engine = _engine;
    if (s == null || engine == null) return;
    await _requestPermissionsOnce();
    final now = _clock.now();
    final fromBeginning =
        s.status == TimerStatus.idle || engine.isFinishedAt(s, now);
    _apply(engine.start(s, now));
    if (fromBeginning && engine.timeline.segments.isNotEmpty) {
      _playCues([PhaseStarted(Duration.zero, engine.timeline.segments.first)]);
    }
  }

  void pause() => _command((e, s, now) => e.pause(s, now));

  void resume() => unawaited(start());

  void toggle() {
    switch (state.snapshot?.status) {
      case TimerStatus.running:
        pause();
      case TimerStatus.paused:
      case TimerStatus.idle:
      case TimerStatus.finished:
        unawaited(start());
      case null:
        break;
    }
  }

  void skip() => _command((e, s, now) => e.skip(s, now), announce: true);

  void previous() =>
      _command((e, s, now) => e.previous(s, now), announce: true);

  void reset() => _command((e, s, now) => e.reset(s));

  void addTime() => _command((e, s, now) => e.addTime(s, now));

  /// Leaves the timer screen: discards the session.
  Future<void> close() async {
    _ticker?.cancel();
    _ticker = null;
    state = const TimerViewState();
    _engine = null;
    await _store.save(null);
    await _sync(null);
  }

  void _command(
    TimerSession Function(TimerEngine, TimerSession, DateTime) f, {
    bool announce = false,
  }) {
    final s = state.session;
    final engine = _engine;
    if (s == null || engine == null) return;
    final before = engine.snapshot(s, _clock.now()).segment;
    final next = f(engine, s, _clock.now());
    _apply(next);
    final after = state.snapshot;
    if (announce &&
        after != null &&
        after.status == TimerStatus.running &&
        after.segment != null &&
        after.segment != before) {
      _playCues([PhaseStarted(after.elapsed, after.segment!)]);
    }
  }

  // --------------------------------------------------------------- internals

  TimerEngine _buildEngine(
    Routine routine, {
    Map<int, Duration> extraTime = const {},
  }) {
    final l = _l10n;
    return _engine = TimerEngine.forRoutine(
      routine,
      prepareName: l.prepare,
      cooldownName: l.cooldown,
      extraTime: extraTime,
    );
  }

  /// Take over a session that changed elsewhere (restore, service button).
  void _adopt(TimerSession session) {
    if (_engine == null || state.session?.routine != session.routine) {
      _buildEngine(session.routine, extraTime: session.extraTime);
    }
    _setLocal(session);
    unawaited(_sync(session));
  }

  /// Local state + persistence + platform services for a new session value.
  void _apply(TimerSession session) {
    _setLocal(session);
    final status = state.snapshot?.status;
    unawaited(
      _store.save(
        status == TimerStatus.running || status == TimerStatus.paused
            ? session
            : null,
      ),
    );
    unawaited(_sync(session));
  }

  void _setLocal(TimerSession session) {
    if (!mapEquals(_engine!.extraTime, session.extraTime)) {
      _buildEngine(session.routine, extraTime: session.extraTime);
    }
    final now = _clock.now();
    _lastElapsed = _engine!.elapsed(session, now);
    _lastTickAt = now;
    _emit(session);
    final running = state.snapshot?.status == TimerStatus.running;
    if (running) {
      _ticker ??= Timer.periodic(_tickInterval, (_) => _tick());
    } else {
      _ticker?.cancel();
      _ticker = null;
    }
    _syncWakelock();
  }

  void _emit(TimerSession session) {
    state = TimerViewState(
      session: session,
      snapshot: _engine!.snapshot(session, _clock.now()),
    );
  }

  Future<void> _sync(TimerSession? session) async {
    final status = state.snapshot?.status;
    try {
      switch (status) {
        case TimerStatus.running:
          await _alerts.beginSession();
          await _fg.start();
          if (_inBackground) await _scheduleIosFallback();
        case TimerStatus.paused:
          await _alerts.endSession();
          await _fg.start(); // keep the notification with a Resume button
          await _ios.cancelAll();
        case TimerStatus.idle:
        case TimerStatus.finished:
        case null:
          await _alerts.endSession();
          await _fg.stop();
          await _ios.cancelAll();
      }
    } on Object catch (e) {
      debugPrint('Timer service sync failed: $e');
    }
  }

  void _tick() {
    final engine = _engine;
    final s = state.session;
    if (engine == null || s == null) return;
    final now = _clock.now();
    final elapsed = engine.elapsed(s, now);
    final gap = now.difference(_lastTickAt ?? now);
    final cues = engine.cuesBetween(_lastElapsed, elapsed);
    _lastElapsed = elapsed;
    _lastTickAt = now;
    _playCues(TimerEngine.forPlayback(cues, gap));

    final settled = engine.settle(s, now);
    if (settled != s) {
      _apply(settled);
      return;
    }
    // Ticks run at 10 Hz for cue accuracy, but the screen only changes once
    // per second; skip identical frames so widgets rebuild ~1x/s.
    final snap = engine.snapshot(s, now);
    final previous = state.snapshot;
    if (previous == null || !snap.looksSameAs(previous)) {
      state = TimerViewState(session: s, snapshot: snap);
    }
  }

  void _playCues(List<Cue> cues) {
    if (cues.isEmpty) return;
    final l = _l10n;
    final phrases = AlertPhrases(
      phase: (type) => switch (type) {
        PhaseType.prepare => l.voicePrepare,
        PhaseType.work => l.voiceWork,
        PhaseType.rest => l.voiceRest,
        PhaseType.cooldown => l.voiceCooldown,
      },
      round: (n) => l.voiceRound(n),
      count: (n) => switch (n) {
        3 => l.voiceThree,
        2 => l.voiceTwo,
        _ => l.voiceOne,
      },
      finished: l.voiceFinished,
    );
    // On iOS in the background the scheduled notification already plays a
    // sound at each phase change; skip our chime so it isn't doubled.
    final chime = !(Platform.isIOS && _inBackground);
    for (final cue in cues) {
      unawaited(_alerts.play(cue, phrases, chime: chime));
    }
  }

  void _syncWakelock() {
    final on =
        _settings.keepScreenOn && state.snapshot?.status == TimerStatus.running;
    unawaited(WakelockPlus.toggle(enable: on).catchError((_) {}));
  }

  Future<void> _scheduleIosFallback() async {
    if (!Platform.isIOS) return;
    final s = state.session;
    final engine = _engine;
    if (s == null || engine == null || s.status != TimerStatus.running) return;
    final l = _l10n;
    final upcoming = engine.upcomingCues(
      s,
      _clock.now(),
      limit: IosNotificationScheduler.maxPending,
    );
    await _ios.schedule(
      upcoming,
      title: (cue) => switch (cue) {
        PhaseStarted(:final segment) when segment.round != null =>
          '${segment.name} · ${l.roundOf(segment.round!, engine.timeline.totalRounds)}',
        PhaseStarted(:final segment) => segment.name,
        _ => l.notifFinished,
      },
      body: (_) => l.notifPhaseBody(s.routine.name),
    );
  }

  Future<void> _requestPermissionsOnce() async {
    if (_permissionsRequested) return;
    _permissionsRequested = true;
    try {
      await _fg.requestPermission();
      await _ios.requestPermission();
    } on Object catch (e) {
      debugPrint('Permission request failed: $e');
    }
  }

  Future<void> _saveBackgroundStrings() {
    final l = _l10n;
    return _store.saveStrings(
      BackgroundStrings(
        prepare: l.prepare,
        cooldown: l.cooldown,
        roundTemplate: l
            .roundOf(1000001, 1000002)
            .replaceAll('1000001', '{current}')
            .replaceAll('1000002', '{total}'),
        paused: l.paused,
        finished: l.finished,
        pause: l.pause,
        resume: l.resume,
        next: l.skipPhase,
      ),
    );
  }
}
