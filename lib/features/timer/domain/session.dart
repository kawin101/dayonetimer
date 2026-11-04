import 'package:freezed_annotation/freezed_annotation.dart';

import '../../routines/domain/routine.dart';

part 'session.freezed.dart';
part 'session.g.dart';

enum TimerStatus { idle, running, paused, finished }

/// The only mutable timer state, and the only thing persisted.
///
/// running: elapsed = anchorElapsed + (now - anchorWallTime)
/// otherwise: elapsed = anchorElapsed
@freezed
abstract class TimerSession with _$TimerSession {
  const factory TimerSession({
    /// Embedded copy so editing/deleting the routine can't corrupt a session.
    required Routine routine,
    required TimerStatus status,
    required Duration anchorElapsed,
    DateTime? anchorWallTime,

    /// Time added during this session, by segment index.
    @Default(<int, Duration>{}) Map<int, Duration> extraTime,
  }) = _TimerSession;

  factory TimerSession.fromJson(Map<String, dynamic> json) =>
      _$TimerSessionFromJson(json);
}
