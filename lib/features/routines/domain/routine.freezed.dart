// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'routine.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PhaseTemplate {

 String get id; String get name; Duration get duration;/// ARGB color value; kept as an int so the domain has no Flutter import.
 int get colorValue; PhaseKind get kind;
/// Create a copy of PhaseTemplate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhaseTemplateCopyWith<PhaseTemplate> get copyWith => _$PhaseTemplateCopyWithImpl<PhaseTemplate>(this as PhaseTemplate, _$identity);

  /// Serializes this PhaseTemplate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhaseTemplate&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.colorValue, colorValue) || other.colorValue == colorValue)&&(identical(other.kind, kind) || other.kind == kind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,duration,colorValue,kind);

@override
String toString() {
  return 'PhaseTemplate(id: $id, name: $name, duration: $duration, colorValue: $colorValue, kind: $kind)';
}


}

/// @nodoc
abstract mixin class $PhaseTemplateCopyWith<$Res>  {
  factory $PhaseTemplateCopyWith(PhaseTemplate value, $Res Function(PhaseTemplate) _then) = _$PhaseTemplateCopyWithImpl;
@useResult
$Res call({
 String id, String name, Duration duration, int colorValue, PhaseKind kind
});




}
/// @nodoc
class _$PhaseTemplateCopyWithImpl<$Res>
    implements $PhaseTemplateCopyWith<$Res> {
  _$PhaseTemplateCopyWithImpl(this._self, this._then);

  final PhaseTemplate _self;
  final $Res Function(PhaseTemplate) _then;

/// Create a copy of PhaseTemplate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? duration = null,Object? colorValue = null,Object? kind = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,colorValue: null == colorValue ? _self.colorValue : colorValue // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PhaseKind,
  ));
}

}


/// Adds pattern-matching-related methods to [PhaseTemplate].
extension PhaseTemplatePatterns on PhaseTemplate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhaseTemplate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhaseTemplate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhaseTemplate value)  $default,){
final _that = this;
switch (_that) {
case _PhaseTemplate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhaseTemplate value)?  $default,){
final _that = this;
switch (_that) {
case _PhaseTemplate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  Duration duration,  int colorValue,  PhaseKind kind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhaseTemplate() when $default != null:
return $default(_that.id,_that.name,_that.duration,_that.colorValue,_that.kind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  Duration duration,  int colorValue,  PhaseKind kind)  $default,) {final _that = this;
switch (_that) {
case _PhaseTemplate():
return $default(_that.id,_that.name,_that.duration,_that.colorValue,_that.kind);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  Duration duration,  int colorValue,  PhaseKind kind)?  $default,) {final _that = this;
switch (_that) {
case _PhaseTemplate() when $default != null:
return $default(_that.id,_that.name,_that.duration,_that.colorValue,_that.kind);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhaseTemplate implements PhaseTemplate {
  const _PhaseTemplate({required this.id, required this.name, required this.duration, required this.colorValue, this.kind = PhaseKind.work});
  factory _PhaseTemplate.fromJson(Map<String, dynamic> json) => _$PhaseTemplateFromJson(json);

@override final  String id;
@override final  String name;
@override final  Duration duration;
/// ARGB color value; kept as an int so the domain has no Flutter import.
@override final  int colorValue;
@override@JsonKey() final  PhaseKind kind;

/// Create a copy of PhaseTemplate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhaseTemplateCopyWith<_PhaseTemplate> get copyWith => __$PhaseTemplateCopyWithImpl<_PhaseTemplate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhaseTemplateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhaseTemplate&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.colorValue, colorValue) || other.colorValue == colorValue)&&(identical(other.kind, kind) || other.kind == kind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,duration,colorValue,kind);

@override
String toString() {
  return 'PhaseTemplate(id: $id, name: $name, duration: $duration, colorValue: $colorValue, kind: $kind)';
}


}

/// @nodoc
abstract mixin class _$PhaseTemplateCopyWith<$Res> implements $PhaseTemplateCopyWith<$Res> {
  factory _$PhaseTemplateCopyWith(_PhaseTemplate value, $Res Function(_PhaseTemplate) _then) = __$PhaseTemplateCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, Duration duration, int colorValue, PhaseKind kind
});




}
/// @nodoc
class __$PhaseTemplateCopyWithImpl<$Res>
    implements _$PhaseTemplateCopyWith<$Res> {
  __$PhaseTemplateCopyWithImpl(this._self, this._then);

  final _PhaseTemplate _self;
  final $Res Function(_PhaseTemplate) _then;

/// Create a copy of PhaseTemplate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? duration = null,Object? colorValue = null,Object? kind = null,}) {
  return _then(_PhaseTemplate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,colorValue: null == colorValue ? _self.colorValue : colorValue // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PhaseKind,
  ));
}


}


/// @nodoc
mixin _$Routine {

 String get id; String get name; Duration? get prepare; List<PhaseTemplate> get phases; int get rounds; bool get skipLastRest; Duration? get cooldown; DateTime get updatedAt; int get sortOrder;
/// Create a copy of Routine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoutineCopyWith<Routine> get copyWith => _$RoutineCopyWithImpl<Routine>(this as Routine, _$identity);

  /// Serializes this Routine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Routine&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.prepare, prepare) || other.prepare == prepare)&&const DeepCollectionEquality().equals(other.phases, phases)&&(identical(other.rounds, rounds) || other.rounds == rounds)&&(identical(other.skipLastRest, skipLastRest) || other.skipLastRest == skipLastRest)&&(identical(other.cooldown, cooldown) || other.cooldown == cooldown)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,prepare,const DeepCollectionEquality().hash(phases),rounds,skipLastRest,cooldown,updatedAt,sortOrder);

@override
String toString() {
  return 'Routine(id: $id, name: $name, prepare: $prepare, phases: $phases, rounds: $rounds, skipLastRest: $skipLastRest, cooldown: $cooldown, updatedAt: $updatedAt, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $RoutineCopyWith<$Res>  {
  factory $RoutineCopyWith(Routine value, $Res Function(Routine) _then) = _$RoutineCopyWithImpl;
@useResult
$Res call({
 String id, String name, Duration? prepare, List<PhaseTemplate> phases, int rounds, bool skipLastRest, Duration? cooldown, DateTime updatedAt, int sortOrder
});




}
/// @nodoc
class _$RoutineCopyWithImpl<$Res>
    implements $RoutineCopyWith<$Res> {
  _$RoutineCopyWithImpl(this._self, this._then);

  final Routine _self;
  final $Res Function(Routine) _then;

/// Create a copy of Routine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? prepare = freezed,Object? phases = null,Object? rounds = null,Object? skipLastRest = null,Object? cooldown = freezed,Object? updatedAt = null,Object? sortOrder = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,prepare: freezed == prepare ? _self.prepare : prepare // ignore: cast_nullable_to_non_nullable
as Duration?,phases: null == phases ? _self.phases : phases // ignore: cast_nullable_to_non_nullable
as List<PhaseTemplate>,rounds: null == rounds ? _self.rounds : rounds // ignore: cast_nullable_to_non_nullable
as int,skipLastRest: null == skipLastRest ? _self.skipLastRest : skipLastRest // ignore: cast_nullable_to_non_nullable
as bool,cooldown: freezed == cooldown ? _self.cooldown : cooldown // ignore: cast_nullable_to_non_nullable
as Duration?,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Routine].
extension RoutinePatterns on Routine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Routine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Routine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Routine value)  $default,){
final _that = this;
switch (_that) {
case _Routine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Routine value)?  $default,){
final _that = this;
switch (_that) {
case _Routine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  Duration? prepare,  List<PhaseTemplate> phases,  int rounds,  bool skipLastRest,  Duration? cooldown,  DateTime updatedAt,  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Routine() when $default != null:
return $default(_that.id,_that.name,_that.prepare,_that.phases,_that.rounds,_that.skipLastRest,_that.cooldown,_that.updatedAt,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  Duration? prepare,  List<PhaseTemplate> phases,  int rounds,  bool skipLastRest,  Duration? cooldown,  DateTime updatedAt,  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _Routine():
return $default(_that.id,_that.name,_that.prepare,_that.phases,_that.rounds,_that.skipLastRest,_that.cooldown,_that.updatedAt,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  Duration? prepare,  List<PhaseTemplate> phases,  int rounds,  bool skipLastRest,  Duration? cooldown,  DateTime updatedAt,  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _Routine() when $default != null:
return $default(_that.id,_that.name,_that.prepare,_that.phases,_that.rounds,_that.skipLastRest,_that.cooldown,_that.updatedAt,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Routine extends Routine {
  const _Routine({required this.id, required this.name, this.prepare, required final  List<PhaseTemplate> phases, required this.rounds, this.skipLastRest = true, this.cooldown, required this.updatedAt, this.sortOrder = 0}): _phases = phases,super._();
  factory _Routine.fromJson(Map<String, dynamic> json) => _$RoutineFromJson(json);

@override final  String id;
@override final  String name;
@override final  Duration? prepare;
 final  List<PhaseTemplate> _phases;
@override List<PhaseTemplate> get phases {
  if (_phases is EqualUnmodifiableListView) return _phases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_phases);
}

@override final  int rounds;
@override@JsonKey() final  bool skipLastRest;
@override final  Duration? cooldown;
@override final  DateTime updatedAt;
@override@JsonKey() final  int sortOrder;

/// Create a copy of Routine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoutineCopyWith<_Routine> get copyWith => __$RoutineCopyWithImpl<_Routine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoutineToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Routine&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.prepare, prepare) || other.prepare == prepare)&&const DeepCollectionEquality().equals(other._phases, _phases)&&(identical(other.rounds, rounds) || other.rounds == rounds)&&(identical(other.skipLastRest, skipLastRest) || other.skipLastRest == skipLastRest)&&(identical(other.cooldown, cooldown) || other.cooldown == cooldown)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,prepare,const DeepCollectionEquality().hash(_phases),rounds,skipLastRest,cooldown,updatedAt,sortOrder);

@override
String toString() {
  return 'Routine(id: $id, name: $name, prepare: $prepare, phases: $phases, rounds: $rounds, skipLastRest: $skipLastRest, cooldown: $cooldown, updatedAt: $updatedAt, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$RoutineCopyWith<$Res> implements $RoutineCopyWith<$Res> {
  factory _$RoutineCopyWith(_Routine value, $Res Function(_Routine) _then) = __$RoutineCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, Duration? prepare, List<PhaseTemplate> phases, int rounds, bool skipLastRest, Duration? cooldown, DateTime updatedAt, int sortOrder
});




}
/// @nodoc
class __$RoutineCopyWithImpl<$Res>
    implements _$RoutineCopyWith<$Res> {
  __$RoutineCopyWithImpl(this._self, this._then);

  final _Routine _self;
  final $Res Function(_Routine) _then;

/// Create a copy of Routine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? prepare = freezed,Object? phases = null,Object? rounds = null,Object? skipLastRest = null,Object? cooldown = freezed,Object? updatedAt = null,Object? sortOrder = null,}) {
  return _then(_Routine(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,prepare: freezed == prepare ? _self.prepare : prepare // ignore: cast_nullable_to_non_nullable
as Duration?,phases: null == phases ? _self._phases : phases // ignore: cast_nullable_to_non_nullable
as List<PhaseTemplate>,rounds: null == rounds ? _self.rounds : rounds // ignore: cast_nullable_to_non_nullable
as int,skipLastRest: null == skipLastRest ? _self.skipLastRest : skipLastRest // ignore: cast_nullable_to_non_nullable
as bool,cooldown: freezed == cooldown ? _self.cooldown : cooldown // ignore: cast_nullable_to_non_nullable
as Duration?,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
