import '../../routines/domain/routine.dart';

enum SegmentType { prepare, phase, cooldown }

/// What the user is doing in a segment. Fixed by the app (not free text),
/// so alerts can be spoken in the app language whatever the phase is named.
enum PhaseType { prepare, work, rest, cooldown }

/// One concrete, timed step of a flattened routine.
class Segment {
  const Segment({
    required this.index,
    required this.type,
    required this.name,
    required this.colorValue,
    required this.kind,
    required this.round,
    required this.start,
    required this.duration,
    this.firstWorkInRound = false,
  });

  final int index;
  final SegmentType type;
  final String name;
  final int colorValue;
  final PhaseKind kind;

  /// 1-based round number; null for prepare and cooldown.
  final int? round;

  /// Offset from the start of the routine.
  final Duration start;
  final Duration duration;

  /// The first work phase of a round: where "Round N" is announced.
  final bool firstWorkInRound;

  Duration get end => start + duration;

  PhaseType get phaseType => switch (type) {
    SegmentType.prepare => PhaseType.prepare,
    SegmentType.cooldown => PhaseType.cooldown,
    SegmentType.phase =>
      kind == PhaseKind.work ? PhaseType.work : PhaseType.rest,
  };

  @override
  String toString() => 'Segment($index $type "$name" r$round $start+$duration)';
}

/// Immutable flat list of segments with cumulative offsets.
class Timeline {
  Timeline._(this.segments, this.totalRounds)
    : total = segments.isEmpty ? Duration.zero : segments.last.end;

  /// Default colors for the fixed prepare/cooldown segments.
  static const int prepareColor = 0xFFFFD600;
  static const int cooldownColor = 0xFF00B0FF;

  factory Timeline.fromRoutine(
    Routine routine, {
    String prepareName = 'Prepare',
    String cooldownName = 'Cooldown',
    Map<int, Duration> extraTime = const {},
  }) {
    final segments = <Segment>[];
    var offset = Duration.zero;

    void add(
      SegmentType type,
      String name,
      int color,
      PhaseKind kind,
      int? round,
      Duration duration, {
      bool firstWorkInRound = false,
    }) {
      if (duration <= Duration.zero) return;
      duration += extraTime[segments.length] ?? Duration.zero;
      segments.add(
        Segment(
          index: segments.length,
          type: type,
          name: name,
          colorValue: color,
          kind: kind,
          round: round,
          start: offset,
          duration: duration,
          firstWorkInRound: firstWorkInRound,
        ),
      );
      offset += duration;
    }

    final prepare = routine.prepare;
    if (prepare != null) {
      add(
        SegmentType.prepare,
        prepareName,
        prepareColor,
        PhaseKind.rest,
        null,
        prepare,
      );
    }

    for (var round = 1; round <= routine.rounds; round++) {
      var phases = routine.phases;
      if (round == routine.rounds && routine.skipLastRest) {
        phases = _dropTrailingRest(phases);
      }
      var roundAnnounced = false;
      for (final p in phases) {
        final first = !roundAnnounced && p.kind == PhaseKind.work;
        if (first) roundAnnounced = true;
        add(
          SegmentType.phase,
          p.name,
          p.colorValue,
          p.kind,
          round,
          p.duration,
          firstWorkInRound: first,
        );
      }
    }

    final cooldown = routine.cooldown;
    if (cooldown != null) {
      add(
        SegmentType.cooldown,
        cooldownName,
        cooldownColor,
        PhaseKind.rest,
        null,
        cooldown,
      );
    }

    return Timeline._(List.unmodifiable(segments), routine.rounds);
  }

  /// Removes rest phases at the end of a round, but always keeps at least one
  /// phase so the final round still exists.
  static List<PhaseTemplate> _dropTrailingRest(List<PhaseTemplate> phases) {
    var end = phases.length;
    while (end > 1 && phases[end - 1].kind == PhaseKind.rest) {
      end--;
    }
    return phases.sublist(0, end);
  }

  final List<Segment> segments;
  final Duration total;
  final int totalRounds;

  bool get isEmpty => segments.isEmpty;

  /// Index of the segment active at [elapsed]; boundaries belong to the
  /// segment that starts there. Returns `segments.length` once finished.
  int indexAt(Duration elapsed) {
    if (elapsed < Duration.zero) return 0;
    if (elapsed >= total) return segments.length;
    var lo = 0;
    var hi = segments.length - 1;
    while (lo < hi) {
      final mid = (lo + hi + 1) >> 1;
      if (segments[mid].start <= elapsed) {
        lo = mid;
      } else {
        hi = mid - 1;
      }
    }
    return lo;
  }

  Segment? segmentAt(Duration elapsed) {
    final i = indexAt(elapsed);
    return i < segments.length ? segments[i] : null;
  }
}
