// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TimerSession _$TimerSessionFromJson(
  Map<String, dynamic> json,
) => _TimerSession(
  routine: Routine.fromJson(json['routine'] as Map<String, dynamic>),
  status: $enumDecode(_$TimerStatusEnumMap, json['status']),
  anchorElapsed: Duration(microseconds: (json['anchorElapsed'] as num).toInt()),
  anchorWallTime: json['anchorWallTime'] == null
      ? null
      : DateTime.parse(json['anchorWallTime'] as String),
  extraTime:
      (json['extraTime'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry(int.parse(k), Duration(microseconds: (e as num).toInt())),
      ) ??
      const <int, Duration>{},
);

Map<String, dynamic> _$TimerSessionToJson(_TimerSession instance) =>
    <String, dynamic>{
      'routine': instance.routine.toJson(),
      'status': _$TimerStatusEnumMap[instance.status]!,
      'anchorElapsed': instance.anchorElapsed.inMicroseconds,
      'anchorWallTime': instance.anchorWallTime?.toIso8601String(),
      'extraTime': instance.extraTime.map(
        (k, e) => MapEntry(k.toString(), e.inMicroseconds),
      ),
    };

const _$TimerStatusEnumMap = {
  TimerStatus.idle: 'idle',
  TimerStatus.running: 'running',
  TimerStatus.paused: 'paused',
  TimerStatus.finished: 'finished',
};
