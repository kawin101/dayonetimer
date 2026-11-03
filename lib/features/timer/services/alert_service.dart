import 'dart:async';
import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:vibration/vibration.dart';

import '../../settings/domain/app_settings.dart';
import '../domain/cue.dart';
import '../domain/timeline.dart';

/// Localized text spoken by the voice announcer.
/// Everything spoken comes from here, in the app language. User-entered
/// names are never sent to TTS: a Thai name read by an English voice (or the
/// reverse) comes out garbled or silent.
class AlertPhrases {
  const AlertPhrases({
    required this.phase,
    required this.round,
    required this.count,
    required this.finished,
  });

  /// Spoken word for each phase type ("Rest" / "พัก").
  final String Function(PhaseType type) phase;
  final String Function(int round) round;

  /// Spoken countdown word for 3, 2, 1.
  final String Function(int secondsLeft) count;
  final String finished;
}

/// Plays cues as sound, vibration and speech, mixing with other apps' audio.
///
/// Android: audio focus is requested only around each cue
/// (transient-may-duck), so music ducks briefly and then returns.
/// iOS: the session stays active with `mixWithOthers` for the whole timer
/// session, kept alive by a silent loop (requires the `audio` background
/// mode), and switches to `duckOthers` only while speaking.
class AlertService {
  static const _beepAsset = 'assets/sounds/beep.wav';
  static const _phaseAsset = 'assets/sounds/phase_change.wav';
  static const _finishAsset = 'assets/sounds/finish.wav';
  static const _silenceAsset = 'assets/sounds/silence.wav';

  AudioSession? _session;
  final _beep = AudioPlayer(
    handleInterruptions: false,
    handleAudioSessionActivation: false,
  );
  final _phase = AudioPlayer(
    handleInterruptions: false,
    handleAudioSessionActivation: false,
  );
  final _finish = AudioPlayer(
    handleInterruptions: false,
    handleAudioSessionActivation: false,
  );
  final _keepAlive = AudioPlayer(
    handleInterruptions: false,
    handleAudioSessionActivation: false,
  );
  final _tts = FlutterTts();

  AppSettings _settings = const AppSettings();
  bool _hasVibrator = false;
  bool _sessionActive = false;
  Timer? _releaseFocus;
  bool _initialized = false;
  final _speechGate = SpeechGate();
  Timer? _unduck;

  static const _iosMix = AudioSessionConfiguration(
    avAudioSessionCategory: AVAudioSessionCategory.playback,
    avAudioSessionCategoryOptions: AVAudioSessionCategoryOptions.mixWithOthers,
    avAudioSessionMode: AVAudioSessionMode.defaultMode,
  );

  static const _android = AudioSessionConfiguration(
    androidAudioAttributes: AndroidAudioAttributes(
      contentType: AndroidAudioContentType.sonification,
      usage: AndroidAudioUsage.assistanceSonification,
    ),
    androidAudioFocusGainType: AndroidAudioFocusGainType.gainTransientMayDuck,
    androidWillPauseWhenDucked: false,
  );

  Stream<AudioInterruptionEvent> get interruptions =>
      _session?.interruptionEventStream ?? const Stream.empty();

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;
    try {
      final session = await AudioSession.instance;
      await session.configure(Platform.isIOS ? _iosMix : _android);
      _session = session;
      await Future.wait([
        _beep.setAsset(_beepAsset),
        _phase.setAsset(_phaseAsset),
        _finish.setAsset(_finishAsset),
        _keepAlive.setAsset(_silenceAsset),
      ]);
      await _keepAlive.setLoopMode(LoopMode.one);
      _hasVibrator = await Vibration.hasVibrator();
      // Not awaiting completion: with it, Android's flutter_tts silently drops
      // any utterance requested while another is still playing (so "Rest"
      // was lost right after "One"). Overlaps are resolved by [SpeechGate].
      await _tts.awaitSpeakCompletion(false);
      _tts.setCompletionHandler(_scheduleUnduck);
      _tts.setErrorHandler((msg) => debugPrint('TTS error: $msg'));
      if (Platform.isIOS) {
        await _tts.setSharedInstance(true);
        // Otherwise TTS deactivates our shared session after each utterance.
        await _tts.autoStopSharedSession(false);
      }
    } on Object catch (e, st) {
      // Alerts are best-effort; the timer itself must keep working.
      debugPrint('AlertService.init failed: $e\n$st');
    }
  }

  Future<void> applySettings(AppSettings settings) async {
    final languageChanged = settings.language != _settings.language;
    _settings = settings;
    if (languageChanged || !_ttsLanguageSet) {
      _ttsLanguageSet = true;
      try {
        final locale = settings.language.ttsLocale;
        if (await _tts.isLanguageAvailable(locale) != true) {
          // e.g. Thai voice data not installed: speech would be silent.
          debugPrint('TTS voice for $locale is not available on this device');
        }
        await _tts.setLanguage(locale);
      } on Object catch (e) {
        debugPrint('TTS language ${settings.language.ttsLocale} failed: $e');
      }
    }
  }

  bool _ttsLanguageSet = false;

  /// Called when a timer session starts running (iOS keeps audio alive).
  Future<void> beginSession() async {
    if (!Platform.isIOS || _sessionActive) return;
    _sessionActive = true;
    try {
      await _session?.setActive(true);
      unawaited(_keepAlive.play());
    } on Object catch (e) {
      debugPrint('beginSession failed: $e');
    }
  }

  /// Called on pause/finish/reset so iOS can suspend us and other apps get
  /// a clean session.
  Future<void> endSession() async {
    if (!Platform.isIOS || !_sessionActive) return;
    _sessionActive = false;
    try {
      await _keepAlive.pause();
      await _session?.setActive(
        false,
        avAudioSessionSetActiveOptions:
            AVAudioSessionSetActiveOptions.notifyOthersOnDeactivation,
      );
    } on Object catch (e) {
      debugPrint('endSession failed: $e');
    }
  }

  /// [chime] false skips the phase/finish sound (not beeps, vibration, voice).
  Future<void> play(Cue cue, AlertPhrases phrases, {bool chime = true}) async {
    try {
      switch (cue) {
        case CountdownBeep(:final secondsLeft):
          await _sound(_beep, const Duration(milliseconds: 200));
          _vibrate(const [0, 60]);
          await _speak(phrases.count(secondsLeft), important: false);
        case PhaseStarted(:final segment):
          if (chime) await _sound(_phase, const Duration(milliseconds: 450));
          _vibrate(const [0, 250]);
          await _speak(
            phaseAnnouncement(
              segment,
              phrases,
              phaseName: _settings.voicePhaseName,
              roundNumber: _settings.voiceRoundNumber,
            ),
            important: true,
          );
        case RoutineFinished():
          if (chime) await _sound(_finish, const Duration(milliseconds: 1200));
          _vibrate(const [0, 400, 150, 400, 150, 600]);
          await _speak(phrases.finished, important: true);
      }
    } on Object catch (e) {
      debugPrint('Alert failed: $e');
    }
  }

  /// What to say when [segment] starts; empty means stay silent.
  ///
  /// [phaseName] speaks the phase type ("Prepare", "Work", "Rest",
  /// "Cooldown"), never the user's name for it. [roundNumber] adds
  /// "Round N" on the work phase that opens each round, so a rest is never
  /// announced as a round.
  static String phaseAnnouncement(
    Segment segment,
    AlertPhrases phrases, {
    required bool phaseName,
    required bool roundNumber,
  }) {
    final round = segment.round;
    return [
      if (roundNumber && segment.firstWorkInRound && round != null)
        phrases.round(round),
      if (phaseName) phrases.phase(segment.phaseType),
    ].join(', ');
  }

  Future<void> _sound(AudioPlayer player, Duration length) async {
    if (!_settings.sound) return;
    await _acquireFocus(length);
    await player.seek(Duration.zero);
    unawaited(player.play());
  }

  void _vibrate(List<int> pattern) {
    if (!_settings.vibration || !_hasVibrator) return;
    unawaited(Vibration.vibrate(pattern: pattern));
  }

  /// [important] phrases (phase names, finish) always play and cut off
  /// whatever is speaking; countdown words are dropped rather than talk over
  /// an announcement.
  Future<void> _speak(String text, {required bool important}) async {
    if (!_settings.voice || text.isEmpty) return;
    if (!_speechGate.admit(text, important: important, now: DateTime.now())) {
      return;
    }
    _unduck?.cancel();
    // The newest phrase is the most current. iOS queues utterances, so flush
    // first; Android's default QUEUE_FLUSH already replaces the current one.
    if (Platform.isIOS) await _tts.stop();
    if (Platform.isIOS) {
      await _tts.setIosAudioCategory(
        IosTextToSpeechAudioCategory.playback,
        [
          IosTextToSpeechAudioCategoryOptions.mixWithOthers,
          IosTextToSpeechAudioCategoryOptions.duckOthers,
        ],
        IosTextToSpeechAudioMode.voicePrompt,
      );
    }
    // focus: true makes the Android TTS engine duck other audio itself.
    await _tts.speak(text, focus: Platform.isAndroid);
  }

  /// iOS: once speech ends, drop `duckOthers` so music returns to full
  /// volume. Debounced so back-to-back words don't pump the volume.
  void _scheduleUnduck() {
    if (!Platform.isIOS) return;
    _unduck?.cancel();
    _unduck = Timer(const Duration(milliseconds: 300), () {
      unawaited(_session?.configure(_iosMix));
    });
  }

  /// Android only: hold transient focus while a clip plays, then release so
  /// ducked music returns to full volume.
  Future<void> _acquireFocus(Duration length) async {
    if (!Platform.isAndroid) return;
    _releaseFocus?.cancel();
    if (!_sessionActive) {
      _sessionActive = await _session?.setActive(true) ?? false;
    }
    _releaseFocus = Timer(length + const Duration(milliseconds: 300), () {
      _sessionActive = false;
      unawaited(_session?.setActive(false));
    });
  }

  Future<void> dispose() async {
    _releaseFocus?.cancel();
    _unduck?.cancel();
    await Future.wait([
      _beep.dispose(),
      _phase.dispose(),
      _finish.dispose(),
      _keepAlive.dispose(),
    ]);
    await _tts.stop();
  }
}

/// Decides which utterance wins when speech overlaps. Pure, so it is tested
/// without a TTS engine.
class SpeechGate {
  DateTime _importantUntil = DateTime.fromMillisecondsSinceEpoch(0);

  /// Whether [text] should be spoken now (interrupting anything current).
  bool admit(String text, {required bool important, required DateTime now}) {
    if (important) {
      _importantUntil = now.add(estimate(text));
      return true;
    }
    return !now.isBefore(_importantUntil);
  }

  /// Rough speaking time; generous so a countdown word never clips the end
  /// of an announcement.
  static Duration estimate(String text) {
    final ms = 500 + 90 * text.runes.length;
    return Duration(milliseconds: ms > 4000 ? 4000 : ms);
  }
}
