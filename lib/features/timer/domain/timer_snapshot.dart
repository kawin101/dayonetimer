import 'session.dart';
import 'timeline.dart';

/// Everything the UI needs for one frame. Derived, never stored.
class TimerSnapshot {
  const TimerSnapshot({
    required this.status,
    required this.segment,
    required this.next,
    required this.segmentRemaining,
    required this.elapsed,
    required this.total,
    required this.totalRounds,
  });

  final TimerStatus status;

  /// Current segment; the last one when finished; null for an empty routine.
  final Segment? segment;
  final Segment? next;
  final Duration segmentRemaining;
  final Duration elapsed;
  final Duration total;
  final int totalRounds;

  Duration get totalRemaining => total - elapsed;

  double get progress => total == Duration.zero
      ? 0
      : (elapsed.inMicroseconds / total.inMicroseconds).clamp(0.0, 1.0);

  int? get round => segment?.round;

  /// Whole seconds shown on screen, rounded up: "3" from 3.0s down to 2.001s.
  int get displaySeconds => _ceilSeconds(segmentRemaining);

  int get totalRemainingSeconds => _ceilSeconds(totalRemaining);

  /// True when both snapshots render identically at whole-second
  /// resolution, so the UI does not need to rebuild.
  bool looksSameAs(TimerSnapshot other) =>
      status == other.status &&
      segment?.index == other.segment?.index &&
      displaySeconds == other.displaySeconds &&
      totalRemainingSeconds == other.totalRemainingSeconds &&
      elapsed.inSeconds == other.elapsed.inSeconds;

  static int _ceilSeconds(Duration d) =>
      d <= Duration.zero ? 0 : (d.inMicroseconds + 999999) ~/ 1000000;
}
