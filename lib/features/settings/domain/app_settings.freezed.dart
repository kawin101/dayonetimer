// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppSettings {

 bool get sound; bool get vibration; bool get voice;/// Speak "Prepare / Work / Rest / Cooldown" when a phase starts.
 bool get voicePhaseName;/// Speak "Round N" when a round starts. Off by default: most people
/// found it noisy.
 bool get voiceRoundNumber; bool get keepScreenOn; bool get autoPauseOnInterruption; AppThemeMode get themeMode; AppLanguage get language;
/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<AppSettings> get copyWith => _$AppSettingsCopyWithImpl<AppSettings>(this as AppSettings, _$identity);

  /// Serializes this AppSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettings&&(identical(other.sound, sound) || other.sound == sound)&&(identical(other.vibration, vibration) || other.vibration == vibration)&&(identical(other.voice, voice) || other.voice == voice)&&(identical(other.voicePhaseName, voicePhaseName) || other.voicePhaseName == voicePhaseName)&&(identical(other.voiceRoundNumber, voiceRoundNumber) || other.voiceRoundNumber == voiceRoundNumber)&&(identical(other.keepScreenOn, keepScreenOn) || other.keepScreenOn == keepScreenOn)&&(identical(other.autoPauseOnInterruption, autoPauseOnInterruption) || other.autoPauseOnInterruption == autoPauseOnInterruption)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.language, language) || other.language == language));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sound,vibration,voice,voicePhaseName,voiceRoundNumber,keepScreenOn,autoPauseOnInterruption,themeMode,language);

@override
String toString() {
  return 'AppSettings(sound: $sound, vibration: $vibration, voice: $voice, voicePhaseName: $voicePhaseName, voiceRoundNumber: $voiceRoundNumber, keepScreenOn: $keepScreenOn, autoPauseOnInterruption: $autoPauseOnInterruption, themeMode: $themeMode, language: $language)';
}


}

/// @nodoc
abstract mixin class $AppSettingsCopyWith<$Res>  {
  factory $AppSettingsCopyWith(AppSettings value, $Res Function(AppSettings) _then) = _$AppSettingsCopyWithImpl;
@useResult
$Res call({
 bool sound, bool vibration, bool voice, bool voicePhaseName, bool voiceRoundNumber, bool keepScreenOn, bool autoPauseOnInterruption, AppThemeMode themeMode, AppLanguage language
});




}
/// @nodoc
class _$AppSettingsCopyWithImpl<$Res>
    implements $AppSettingsCopyWith<$Res> {
  _$AppSettingsCopyWithImpl(this._self, this._then);

  final AppSettings _self;
  final $Res Function(AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sound = null,Object? vibration = null,Object? voice = null,Object? voicePhaseName = null,Object? voiceRoundNumber = null,Object? keepScreenOn = null,Object? autoPauseOnInterruption = null,Object? themeMode = null,Object? language = null,}) {
  return _then(_self.copyWith(
sound: null == sound ? _self.sound : sound // ignore: cast_nullable_to_non_nullable
as bool,vibration: null == vibration ? _self.vibration : vibration // ignore: cast_nullable_to_non_nullable
as bool,voice: null == voice ? _self.voice : voice // ignore: cast_nullable_to_non_nullable
as bool,voicePhaseName: null == voicePhaseName ? _self.voicePhaseName : voicePhaseName // ignore: cast_nullable_to_non_nullable
as bool,voiceRoundNumber: null == voiceRoundNumber ? _self.voiceRoundNumber : voiceRoundNumber // ignore: cast_nullable_to_non_nullable
as bool,keepScreenOn: null == keepScreenOn ? _self.keepScreenOn : keepScreenOn // ignore: cast_nullable_to_non_nullable
as bool,autoPauseOnInterruption: null == autoPauseOnInterruption ? _self.autoPauseOnInterruption : autoPauseOnInterruption // ignore: cast_nullable_to_non_nullable
as bool,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as AppLanguage,
  ));
}

}


/// Adds pattern-matching-related methods to [AppSettings].
extension AppSettingsPatterns on AppSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppSettings value)  $default,){
final _that = this;
switch (_that) {
case _AppSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool sound,  bool vibration,  bool voice,  bool voicePhaseName,  bool voiceRoundNumber,  bool keepScreenOn,  bool autoPauseOnInterruption,  AppThemeMode themeMode,  AppLanguage language)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.sound,_that.vibration,_that.voice,_that.voicePhaseName,_that.voiceRoundNumber,_that.keepScreenOn,_that.autoPauseOnInterruption,_that.themeMode,_that.language);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool sound,  bool vibration,  bool voice,  bool voicePhaseName,  bool voiceRoundNumber,  bool keepScreenOn,  bool autoPauseOnInterruption,  AppThemeMode themeMode,  AppLanguage language)  $default,) {final _that = this;
switch (_that) {
case _AppSettings():
return $default(_that.sound,_that.vibration,_that.voice,_that.voicePhaseName,_that.voiceRoundNumber,_that.keepScreenOn,_that.autoPauseOnInterruption,_that.themeMode,_that.language);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool sound,  bool vibration,  bool voice,  bool voicePhaseName,  bool voiceRoundNumber,  bool keepScreenOn,  bool autoPauseOnInterruption,  AppThemeMode themeMode,  AppLanguage language)?  $default,) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.sound,_that.vibration,_that.voice,_that.voicePhaseName,_that.voiceRoundNumber,_that.keepScreenOn,_that.autoPauseOnInterruption,_that.themeMode,_that.language);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppSettings implements AppSettings {
  const _AppSettings({this.sound = true, this.vibration = true, this.voice = true, this.voicePhaseName = true, this.voiceRoundNumber = false, this.keepScreenOn = true, this.autoPauseOnInterruption = true, this.themeMode = AppThemeMode.dark, this.language = AppLanguage.th});
  factory _AppSettings.fromJson(Map<String, dynamic> json) => _$AppSettingsFromJson(json);

@override@JsonKey() final  bool sound;
@override@JsonKey() final  bool vibration;
@override@JsonKey() final  bool voice;
/// Speak "Prepare / Work / Rest / Cooldown" when a phase starts.
@override@JsonKey() final  bool voicePhaseName;
/// Speak "Round N" when a round starts. Off by default: most people
/// found it noisy.
@override@JsonKey() final  bool voiceRoundNumber;
@override@JsonKey() final  bool keepScreenOn;
@override@JsonKey() final  bool autoPauseOnInterruption;
@override@JsonKey() final  AppThemeMode themeMode;
@override@JsonKey() final  AppLanguage language;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppSettingsCopyWith<_AppSettings> get copyWith => __$AppSettingsCopyWithImpl<_AppSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppSettings&&(identical(other.sound, sound) || other.sound == sound)&&(identical(other.vibration, vibration) || other.vibration == vibration)&&(identical(other.voice, voice) || other.voice == voice)&&(identical(other.voicePhaseName, voicePhaseName) || other.voicePhaseName == voicePhaseName)&&(identical(other.voiceRoundNumber, voiceRoundNumber) || other.voiceRoundNumber == voiceRoundNumber)&&(identical(other.keepScreenOn, keepScreenOn) || other.keepScreenOn == keepScreenOn)&&(identical(other.autoPauseOnInterruption, autoPauseOnInterruption) || other.autoPauseOnInterruption == autoPauseOnInterruption)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.language, language) || other.language == language));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sound,vibration,voice,voicePhaseName,voiceRoundNumber,keepScreenOn,autoPauseOnInterruption,themeMode,language);

@override
String toString() {
  return 'AppSettings(sound: $sound, vibration: $vibration, voice: $voice, voicePhaseName: $voicePhaseName, voiceRoundNumber: $voiceRoundNumber, keepScreenOn: $keepScreenOn, autoPauseOnInterruption: $autoPauseOnInterruption, themeMode: $themeMode, language: $language)';
}


}

/// @nodoc
abstract mixin class _$AppSettingsCopyWith<$Res> implements $AppSettingsCopyWith<$Res> {
  factory _$AppSettingsCopyWith(_AppSettings value, $Res Function(_AppSettings) _then) = __$AppSettingsCopyWithImpl;
@override @useResult
$Res call({
 bool sound, bool vibration, bool voice, bool voicePhaseName, bool voiceRoundNumber, bool keepScreenOn, bool autoPauseOnInterruption, AppThemeMode themeMode, AppLanguage language
});




}
/// @nodoc
class __$AppSettingsCopyWithImpl<$Res>
    implements _$AppSettingsCopyWith<$Res> {
  __$AppSettingsCopyWithImpl(this._self, this._then);

  final _AppSettings _self;
  final $Res Function(_AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sound = null,Object? vibration = null,Object? voice = null,Object? voicePhaseName = null,Object? voiceRoundNumber = null,Object? keepScreenOn = null,Object? autoPauseOnInterruption = null,Object? themeMode = null,Object? language = null,}) {
  return _then(_AppSettings(
sound: null == sound ? _self.sound : sound // ignore: cast_nullable_to_non_nullable
as bool,vibration: null == vibration ? _self.vibration : vibration // ignore: cast_nullable_to_non_nullable
as bool,voice: null == voice ? _self.voice : voice // ignore: cast_nullable_to_non_nullable
as bool,voicePhaseName: null == voicePhaseName ? _self.voicePhaseName : voicePhaseName // ignore: cast_nullable_to_non_nullable
as bool,voiceRoundNumber: null == voiceRoundNumber ? _self.voiceRoundNumber : voiceRoundNumber // ignore: cast_nullable_to_non_nullable
as bool,keepScreenOn: null == keepScreenOn ? _self.keepScreenOn : keepScreenOn // ignore: cast_nullable_to_non_nullable
as bool,autoPauseOnInterruption: null == autoPauseOnInterruption ? _self.autoPauseOnInterruption : autoPauseOnInterruption // ignore: cast_nullable_to_non_nullable
as bool,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as AppLanguage,
  ));
}


}

// dart format on
