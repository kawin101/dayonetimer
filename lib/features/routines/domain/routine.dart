import 'package:freezed_annotation/freezed_annotation.dart';

part 'routine.freezed.dart';
part 'routine.g.dart';

enum PhaseKind { work, rest }

/// One phase of a round, e.g. "Stretch 20s".
@freezed
abstract class PhaseTemplate with _$PhaseTemplate {
  const factory PhaseTemplate({
    required String id,
    required String name,
    required Duration duration,

    /// ARGB color value; kept as an int so the domain has no Flutter import.
    required int colorValue,
    @Default(PhaseKind.work) PhaseKind kind,
  }) = _PhaseTemplate;

  factory PhaseTemplate.fromJson(Map<String, dynamic> json) =>
      _$PhaseTemplateFromJson(json);
}

/// A saved preset: optional prepare, [phases] repeated [rounds] times,
/// optional cooldown.
@freezed
abstract class Routine with _$Routine {
  const Routine._();

  const factory Routine({
    required String id,
    required String name,
    Duration? prepare,
    required List<PhaseTemplate> phases,
    required int rounds,
    @Default(true) bool skipLastRest,
    Duration? cooldown,
    required DateTime updatedAt,
    @Default(0) int sortOrder,
  }) = _Routine;

  factory Routine.fromJson(Map<String, dynamic> json) =>
      _$RoutineFromJson(json);

  /// Returns a list of problems; empty means the routine can be saved.
  List<RoutineError> validate() => [
    if (name.trim().isEmpty) RoutineError.emptyName,
    if (phases.isEmpty) RoutineError.noPhases,
    if (rounds < 1) RoutineError.invalidRounds,
    if (phases.any((p) => p.duration <= Duration.zero || p.name.trim().isEmpty))
      RoutineError.invalidPhase,
    if ((prepare ?? Duration.zero) < Duration.zero ||
        (cooldown ?? Duration.zero) < Duration.zero)
      RoutineError.invalidDuration,
  ];
}

enum RoutineError {
  emptyName,
  noPhases,
  invalidRounds,
  invalidPhase,
  invalidDuration,
}
