import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/session.dart';

/// Persists the running session so it survives the app being killed.
///
/// Uses SharedPreferences with `reload()` on every read because the Android
/// foreground-service isolate reads and writes the same key.
class SessionStore {
  static const _key = 'timer.session.v1';
  static const _stringsKey = 'timer.strings.v1';

  Future<TimerSession?> load() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    final raw = prefs.getString(_key);
    if (raw == null) return null;
    try {
      return TimerSession.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on Object {
      // Corrupt or from an incompatible version: drop it rather than crash.
      await prefs.remove(_key);
      return null;
    }
  }

  Future<void> save(TimerSession? session) async {
    final prefs = await SharedPreferences.getInstance();
    if (session == null) {
      await prefs.remove(_key);
    } else {
      await prefs.setString(_key, jsonEncode(session.toJson()));
    }
  }

  /// Localized strings for the background isolate, which has no
  /// BuildContext and therefore no AppLocalizations.
  Future<void> saveStrings(BackgroundStrings strings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_stringsKey, jsonEncode(strings.toJson()));
  }

  Future<BackgroundStrings> loadStrings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    final raw = prefs.getString(_stringsKey);
    if (raw == null) return BackgroundStrings.fallback;
    return BackgroundStrings.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }
}

class BackgroundStrings {
  const BackgroundStrings({
    required this.prepare,
    required this.cooldown,
    required this.roundTemplate,
    required this.paused,
    required this.finished,
    required this.pause,
    required this.resume,
    required this.next,
  });

  /// `roundTemplate` uses `{current}` and `{total}` placeholders.
  final String prepare, cooldown, roundTemplate, paused, finished;
  final String pause, resume, next;

  static const fallback = BackgroundStrings(
    prepare: 'Prepare',
    cooldown: 'Cooldown',
    roundTemplate: 'Round {current} / {total}',
    paused: 'Paused',
    finished: 'Done!',
    pause: 'Pause',
    resume: 'Resume',
    next: 'Skip',
  );

  String round(int current, int total) => roundTemplate
      .replaceAll('{current}', '$current')
      .replaceAll('{total}', '$total');

  Map<String, dynamic> toJson() => {
    'prepare': prepare,
    'cooldown': cooldown,
    'roundTemplate': roundTemplate,
    'paused': paused,
    'finished': finished,
    'pause': pause,
    'resume': resume,
    'next': next,
  };

  factory BackgroundStrings.fromJson(Map<String, dynamic> j) =>
      BackgroundStrings(
        prepare: j['prepare'] as String? ?? fallback.prepare,
        cooldown: j['cooldown'] as String? ?? fallback.cooldown,
        roundTemplate: j['roundTemplate'] as String? ?? fallback.roundTemplate,
        paused: j['paused'] as String? ?? fallback.paused,
        finished: j['finished'] as String? ?? fallback.finished,
        pause: j['pause'] as String? ?? fallback.pause,
        resume: j['resume'] as String? ?? fallback.resume,
        next: j['next'] as String? ?? fallback.next,
      );
}
