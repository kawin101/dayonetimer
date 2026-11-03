// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routine.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PhaseTemplate _$PhaseTemplateFromJson(
  Map<String, dynamic> json,
) => _PhaseTemplate(
  id: json['id'] as String,
  name: json['name'] as String,
  duration: Duration(microseconds: (json['duration'] as num).toInt()),
  colorValue: (json['colorValue'] as num).toInt(),
  kind: $enumDecodeNullable(_$PhaseKindEnumMap, json['kind']) ?? PhaseKind.work,
);

Map<String, dynamic> _$PhaseTemplateToJson(_PhaseTemplate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'duration': instance.duration.inMicroseconds,
      'colorValue': instance.colorValue,
      'kind': _$PhaseKindEnumMap[instance.kind]!,
    };

const _$PhaseKindEnumMap = {PhaseKind.work: 'work', PhaseKind.rest: 'rest'};

_Routine _$RoutineFromJson(Map<String, dynamic> json) => _Routine(
  id: json['id'] as String,
  name: json['name'] as String,
  prepare: json['prepare'] == null
      ? null
      : Duration(microseconds: (json['prepare'] as num).toInt()),
  phases: (json['phases'] as List<dynamic>)
      .map((e) => PhaseTemplate.fromJson(e as Map<String, dynamic>))
      .toList(),
  rounds: (json['rounds'] as num).toInt(),
  skipLastRest: json['skipLastRest'] as bool? ?? true,
  cooldown: json['cooldown'] == null
      ? null
      : Duration(microseconds: (json['cooldown'] as num).toInt()),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$RoutineToJson(_Routine instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'prepare': instance.prepare?.inMicroseconds,
  'phases': instance.phases.map((e) => e.toJson()).toList(),
  'rounds': instance.rounds,
  'skipLastRest': instance.skipLastRest,
  'cooldown': instance.cooldown?.inMicroseconds,
  'updatedAt': instance.updatedAt.toIso8601String(),
  'sortOrder': instance.sortOrder,
};
