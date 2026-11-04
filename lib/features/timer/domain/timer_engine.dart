import '../../routines/domain/routine.dart';
import 'cue.dart';
import 'session.dart';
import 'timeline.dart';
import 'timer_snapshot.dart';

/// Pure timer logic for one routine. All time comes in as `now`; nothing here
/// counts ticks, so it cannot drift and survives pause/resume/restore.
///
/// Every command is `(session, now) -> session`.
class TimerEngine {
  TimerEngine(this.timeline, {this.extraTime = const {}});

  factory TimerEngine.forRoutine(
    Routine routine, {
    String prepareName = 'Prepare',
    String cooldownName = 'Cooldown',
    Map<int, Duration> extraTime = const {},
  }) => TimerEngine(
    Timeline.fromRoutine(
      routine,
      prepareName: prepareName,
      cooldownName: cooldownName,
      extraTime: extraTime,
    ),
    extraTime: extraTime,
  );

  final Timeline timeline;

  /// The [TimerSession.extraTime] that [timeline] was built with. A session
  /// with a different value needs a new engine.
  final Map<int, Duration> extraTime;

  /// Going "previous" within this much of a segment's start jumps to the
  /// previous segment; later than that it restarts the current one.
  static const restartThreshold = Duration(seconds: 2);

  static const countdownBeeps = 3;

  /// How much one [addTime] lengthens the current segment.
  static const addTimeStep = Duration(seconds: 20);

  // ---------------------------------------------------------------- queries

  TimerSession initial(Routine routine) => TimerSession(
    routine: routine,
    status: TimerStatus.idle,
    anchorElapsed: Duration.zero,
  );

  /// Elapsed routine time, clamped to [0, total]. A wall clock that moved
  /// backwards (e.g. user changed time before reopening) never rewinds.
  Duration elapsed(TimerSession s, DateTime now) {
    var e = s.anchorElapsed;
    final anchor = s.anchorWallTime;
    if (s.status == TimerStatus.running && anchor != null) {
      final delta = now.difference(anchor);
      if (delta > Duration.zero) e += delta;
    }
    return _clamp(e);
  }

  bool isFinishedAt(TimerSession s, DateTime now) =>
      s.status == TimerStatus.finished ||
      (s.status == TimerStatus.running && elapsed(s, now) >= timeline.total);

  TimerSnapshot snapshot(TimerSession s, DateTime now) {
    final e = elapsed(s, now);
    final finished = isFinishedAt(s, now);
    final i = timeline.indexAt(e);
    final segs = timeline.segments;
    final segment = i < segs.length
        ? segs[i]
        : (segs.isEmpty ? null : segs.last);
    return TimerSnapshot(
      status: finished ? TimerStatus.finished : s.status,
      segment: segment,
      next: i + 1 < segs.length ? segs[i + 1] : null,
      segmentRemaining: finished || segment == null
          ? Duration.zero
          : segment.end - e,
      elapsed: finished ? timeline.total : e,
      total: timeline.total,
      totalRounds: timeline.totalRounds,
    );
  }

  // --------------------------------------------------------------- commands

  /// Starts from idle, resumes from paused, restarts from finished.
  TimerSession start(TimerSession s, DateTime now) {
    if (timeline.isEmpty) return s.copyWith(status: TimerStatus.finished);
    switch (s.status) {
      case TimerStatus.running:
        return s;
      case TimerStatus.finished:
        return s.copyWith(
          status: TimerStatus.running,
          anchorElapsed: Duration.zero,
          anchorWallTime: now,
          extraTime: const {},
        );
      case TimerStatus.idle:
      case TimerStatus.paused:
        return s.copyWith(status: TimerStatus.running, anchorWallTime: now);
    }
  }

  TimerSession resume(TimerSession s, DateTime now) =>
      s.status == TimerStatus.paused ? start(s, now) : s;

  TimerSession pause(TimerSession s, DateTime now) {
    if (s.status != TimerStatus.running) return s;
    final settled = settle(s, now);
    if (settled.status == TimerStatus.finished) return settled;
    return s.copyWith(
      status: TimerStatus.paused,
      anchorElapsed: elapsed(s, now),
      anchorWallTime: null,
    );
  }

  TimerSession reset(TimerSession s) => initial(s.routine);

  /// Jump to the start of the next segment, or finish after the last one.
  /// Keeps running/paused state; skipping from idle leaves it paused.
  TimerSession skip(TimerSession s, DateTime now) {
    final settled = settle(s, now);
    if (settled.status == TimerStatus.finished) return settled;
    final i = timeline.indexAt(elapsed(s, now));
    if (i + 1 >= timeline.segments.length) return _finish(s);
    return _seek(s, timeline.segments[i + 1].start, now);
  }

  /// Restart the current segment, or go to the previous one if we are within
  /// [restartThreshold] of its start. From finished, goes to the last segment.
  TimerSession previous(TimerSession s, DateTime now) {
    if (timeline.isEmpty || s.status == TimerStatus.idle) return s;
    final segs = timeline.segments;
    if (isFinishedAt(s, now)) {
      return _seek(
        s.copyWith(status: TimerStatus.paused),
        segs.last.start,
        now,
      );
    }
    final e = elapsed(s, now);
    final i = timeline.indexAt(e);
    final current = segs[i];
    final target = (e - current.start) > restartThreshold || i == 0
        ? current.start
        : segs[i - 1].start;
    return _seek(s, target, now);
  }

  /// Lengthens the current segment by [addTimeStep], keeping running/paused
  /// state. Does nothing before the start or after the finish.
  TimerSession addTime(TimerSession s, DateTime now) {
    final settled = settle(s, now);
    if (settled.status != TimerStatus.running &&
        settled.status != TimerStatus.paused) {
      return settled;
    }
    final i = timeline.indexAt(elapsed(s, now));
    if (i >= timeline.segments.length) return s;
    final extra = s.extraTime[i] ?? Duration.zero;
    return s.copyWith(extraTime: {...s.extraTime, i: extra + addTimeStep});
  }

  /// Converts a running session that has passed the end into a finished one.
  /// Call on every tick/restore; returns [s] unchanged otherwise.
  TimerSession settle(TimerSession s, DateTime now) =>
      s.status == TimerStatus.running && elapsed(s, now) >= timeline.total
      ? _finish(s)
      : s;

  TimerSession _finish(TimerSession s) => s.copyWith(
    status: TimerStatus.finished,
    anchorElapsed: timeline.total,
    anchorWallTime: null,
  );

  TimerSession _seek(TimerSession s, Duration target, DateTime now) {
    final status = s.status == TimerStatus.running
        ? TimerStatus.running
        : TimerStatus.paused;
    return s.copyWith(
      status: status,
      anchorElapsed: _clamp(target),
      anchorWallTime: status == TimerStatus.running ? now : null,
    );
  }

  Duration _clamp(Duration d) => d < Duration.zero
      ? Duration.zero
      : (d > timeline.total ? timeline.total : d);

  // ------------------------------------------------------------------- cues

  /// All cues whose time lies in the half-open interval (from, to], in order.
  /// Independent of tick rate: one call over 10s yields the same cues as
  /// a hundred calls over 100ms each.
  List<Cue> cuesBetween(Duration from, Duration to) {
    if (to <= from || timeline.isEmpty) return const [];
    final cues = <Cue>[];
    bool inRange(Duration t) => t > from && t <= to;

    final first = timeline.indexAt(from);
    for (var i = first; i < timeline.segments.length; i++) {
      final seg = timeline.segments[i];
      if (seg.start > to) break;
      for (var n = countdownBeeps; n >= 1; n--) {
        final t = seg.end - Duration(seconds: n);
        if (t > seg.start && inRange(t)) cues.add(CountdownBeep(t, n, seg));
      }
      if (inRange(seg.end)) {
        final nextIndex = i + 1;
        cues.add(
          nextIndex < timeline.segments.length
              ? PhaseStarted(seg.end, timeline.segments[nextIndex])
              : RoutineFinished(seg.end),
        );
      }
    }
    return cues;
  }

  /// After a long gap (app was suspended, restored after kill) the backlog of
  /// cues is stale; keep only the most recent phase-level cue so the user
  /// hears where they are now, not a burst of old beeps.
  static List<Cue> forPlayback(
    List<Cue> cues,
    Duration gap, {
    Duration maxGap = const Duration(milliseconds: 1500),
  }) {
    if (gap <= maxGap || cues.isEmpty) return cues;
    final latest = cues.lastWhere(
      (c) => c is! CountdownBeep,
      orElse: () => cues.last,
    );
    return latest is CountdownBeep ? const [] : [latest];
  }

  /// Phase changes and finish placed on the wall clock, for scheduling
  /// local notifications while the app may be suspended.
  List<ScheduledCue> upcomingCues(
    TimerSession s,
    DateTime now, {
    int limit = 64,
  }) {
    if (s.status != TimerStatus.running) return const [];
    final e = elapsed(s, now);
    return cuesBetween(e, timeline.total)
        .where((c) => c is! CountdownBeep)
        .take(limit)
        .map((c) => ScheduledCue(now.add(c.at - e), c))
        .toList();
  }
}
