import 'timeline.dart';

/// An alert the engine asks the app to play. Pure data; the alert service
/// decides how (sound, vibration, voice).
sealed class Cue {
  const Cue(this.at);

  /// Routine-elapsed time at which the cue fires.
  final Duration at;
}

/// Beep during the last seconds of a segment; [secondsLeft] is 3, 2 or 1.
class CountdownBeep extends Cue {
  const CountdownBeep(super.at, this.secondsLeft, this.segment);
  final int secondsLeft;
  final Segment segment;

  @override
  String toString() => 'Beep($secondsLeft @$at)';
}

class PhaseStarted extends Cue {
  const PhaseStarted(super.at, this.segment);
  final Segment segment;

  @override
  String toString() => 'PhaseStarted(${segment.name} r${segment.round} @$at)';
}

class RoutineFinished extends Cue {
  const RoutineFinished(super.at);

  @override
  String toString() => 'Finished(@$at)';
}

/// A cue placed on the wall clock, used for iOS notification scheduling.
class ScheduledCue {
  const ScheduledCue(this.fireAt, this.cue);
  final DateTime fireAt;
  final Cue cue;
}
