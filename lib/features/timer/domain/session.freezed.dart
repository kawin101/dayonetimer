// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TimerSession {

/// Embedded copy so editing/deleting the routine can't corrupt a session.
 Routine get routine; TimerStatus get status; Duration get anchorElapsed; DateTime? get anchorWallTime;/// Time added during this session, by segment index.
 Map<int, Duration> get extraTime;
/// Create a copy of TimerSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimerSessionCopyWith<TimerSession> get copyWith => _$TimerSessionCopyWithImpl<TimerSession>(this as TimerSession, _$identity);

  /// Serializes this TimerSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimerSession&&(identical(other.routine, routine) || other.routine == routine)&&(identical(other.status, status) || other.status == status)&&(identical(other.anchorElapsed, anchorElapsed) || other.anchorElapsed == anchorElapsed)&&(identical(other.anchorWallTime, anchorWallTime) || other.anchorWallTime == anchorWallTime)&&const DeepCollectionEquality().equals(other.extraTime, extraTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,routine,status,anchorElapsed,anchorWallTime,const DeepCollectionEquality().hash(extraTime));

@override
String toString() {
  return 'TimerSession(routine: $routine, status: $status, anchorElapsed: $anchorElapsed, anchorWallTime: $anchorWallTime, extraTime: $extraTime)';
}


}

/// @nodoc
abstract mixin class $TimerSessionCopyWith<$Res>  {
  factory $TimerSessionCopyWith(TimerSession value, $Res Function(TimerSession) _then) = _$TimerSessionCopyWithImpl;
@useResult
$Res call({
 Routine routine, TimerStatus status, Duration anchorElapsed, DateTime? anchorWallTime, Map<int, Duration> extraTime
});


$RoutineCopyWith<$Res> get routine;

}
/// @nodoc
class _$TimerSessionCopyWithImpl<$Res>
    implements $TimerSessionCopyWith<$Res> {
  _$TimerSessionCopyWithImpl(this._self, this._then);

  final TimerSession _self;
  final $Res Function(TimerSession) _then;

/// Create a copy of TimerSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? routine = null,Object? status = null,Object? anchorElapsed = null,Object? anchorWallTime = freezed,Object? extraTime = null,}) {
  return _then(_self.copyWith(
routine: null == routine ? _self.routine : routine // ignore: cast_nullable_to_non_nullable
as Routine,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TimerStatus,anchorElapsed: null == anchorElapsed ? _self.anchorElapsed : anchorElapsed // ignore: cast_nullable_to_non_nullable
as Duration,anchorWallTime: freezed == anchorWallTime ? _self.anchorWallTime : anchorWallTime // ignore: cast_nullable_to_non_nullable
as DateTime?,extraTime: null == extraTime ? _self.extraTime : extraTime // ignore: cast_nullable_to_non_nullable
as Map<int, Duration>,
  ));
}
/// Create a copy of TimerSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoutineCopyWith<$Res> get routine {
  
  return $RoutineCopyWith<$Res>(_self.routine, (value) {
    return _then(_self.copyWith(routine: value));
  });
}
}


/// Adds pattern-matching-related methods to [TimerSession].
extension TimerSessionPatterns on TimerSession {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimerSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimerSession() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimerSession value)  $default,){
final _that = this;
switch (_that) {
case _TimerSession():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimerSession value)?  $default,){
final _that = this;
switch (_that) {
case _TimerSession() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Routine routine,  TimerStatus status,  Duration anchorElapsed,  DateTime? anchorWallTime,  Map<int, Duration> extraTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimerSession() when $default != null:
return $default(_that.routine,_that.status,_that.anchorElapsed,_that.anchorWallTime,_that.extraTime);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Routine routine,  TimerStatus status,  Duration anchorElapsed,  DateTime? anchorWallTime,  Map<int, Duration> extraTime)  $default,) {final _that = this;
switch (_that) {
case _TimerSession():
return $default(_that.routine,_that.status,_that.anchorElapsed,_that.anchorWallTime,_that.extraTime);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Routine routine,  TimerStatus status,  Duration anchorElapsed,  DateTime? anchorWallTime,  Map<int, Duration> extraTime)?  $default,) {final _that = this;
switch (_that) {
case _TimerSession() when $default != null:
return $default(_that.routine,_that.status,_that.anchorElapsed,_that.anchorWallTime,_that.extraTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimerSession implements TimerSession {
  const _TimerSession({required this.routine, required this.status, required this.anchorElapsed, this.anchorWallTime, final  Map<int, Duration> extraTime = const <int, Duration>{}}): _extraTime = extraTime;
  factory _TimerSession.fromJson(Map<String, dynamic> json) => _$TimerSessionFromJson(json);

/// Embedded copy so editing/deleting the routine can't corrupt a session.
@override final  Routine routine;
@override final  TimerStatus status;
@override final  Duration anchorElapsed;
@override final  DateTime? anchorWallTime;
/// Time added during this session, by segment index.
 final  Map<int, Duration> _extraTime;
/// Time added during this session, by segment index.
@override@JsonKey() Map<int, Duration> get extraTime {
  if (_extraTime is EqualUnmodifiableMapView) return _extraTime;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_extraTime);
}


/// Create a copy of TimerSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimerSessionCopyWith<_TimerSession> get copyWith => __$TimerSessionCopyWithImpl<_TimerSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimerSessionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimerSession&&(identical(other.routine, routine) || other.routine == routine)&&(identical(other.status, status) || other.status == status)&&(identical(other.anchorElapsed, anchorElapsed) || other.anchorElapsed == anchorElapsed)&&(identical(other.anchorWallTime, anchorWallTime) || other.anchorWallTime == anchorWallTime)&&const DeepCollectionEquality().equals(other._extraTime, _extraTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,routine,status,anchorElapsed,anchorWallTime,const DeepCollectionEquality().hash(_extraTime));

@override
String toString() {
  return 'TimerSession(routine: $routine, status: $status, anchorElapsed: $anchorElapsed, anchorWallTime: $anchorWallTime, extraTime: $extraTime)';
}


}

/// @nodoc
abstract mixin class _$TimerSessionCopyWith<$Res> implements $TimerSessionCopyWith<$Res> {
  factory _$TimerSessionCopyWith(_TimerSession value, $Res Function(_TimerSession) _then) = __$TimerSessionCopyWithImpl;
@override @useResult
$Res call({
 Routine routine, TimerStatus status, Duration anchorElapsed, DateTime? anchorWallTime, Map<int, Duration> extraTime
});


@override $RoutineCopyWith<$Res> get routine;

}
/// @nodoc
class __$TimerSessionCopyWithImpl<$Res>
    implements _$TimerSessionCopyWith<$Res> {
  __$TimerSessionCopyWithImpl(this._self, this._then);

  final _TimerSession _self;
  final $Res Function(_TimerSession) _then;

/// Create a copy of TimerSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? routine = null,Object? status = null,Object? anchorElapsed = null,Object? anchorWallTime = freezed,Object? extraTime = null,}) {
  return _then(_TimerSession(
routine: null == routine ? _self.routine : routine // ignore: cast_nullable_to_non_nullable
as Routine,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TimerStatus,anchorElapsed: null == anchorElapsed ? _self.anchorElapsed : anchorElapsed // ignore: cast_nullable_to_non_nullable
as Duration,anchorWallTime: freezed == anchorWallTime ? _self.anchorWallTime : anchorWallTime // ignore: cast_nullable_to_non_nullable
as DateTime?,extraTime: null == extraTime ? _self._extraTime : extraTime // ignore: cast_nullable_to_non_nullable
as Map<int, Duration>,
  ));
}

/// Create a copy of TimerSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoutineCopyWith<$Res> get routine {
  
  return $RoutineCopyWith<$Res>(_self.routine, (value) {
    return _then(_self.copyWith(routine: value));
  });
}
}

// dart format on
