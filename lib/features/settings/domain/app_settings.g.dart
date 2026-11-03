// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppSettings _$AppSettingsFromJson(Map<String, dynamic> json) => _AppSettings(
  sound: json['sound'] as bool? ?? true,
  vibration: json['vibration'] as bool? ?? true,
  voice: json['voice'] as bool? ?? true,
  voicePhaseName: json['voicePhaseName'] as bool? ?? true,
  voiceRoundNumber: json['voiceRoundNumber'] as bool? ?? false,
  keepScreenOn: json['keepScreenOn'] as bool? ?? true,
  autoPauseOnInterruption: json['autoPauseOnInterruption'] as bool? ?? true,
  themeMode:
      $enumDecodeNullable(_$AppThemeModeEnumMap, json['themeMode']) ??
      AppThemeMode.dark,
  language:
      $enumDecodeNullable(_$AppLanguageEnumMap, json['language']) ??
      AppLanguage.th,
);

Map<String, dynamic> _$AppSettingsToJson(_AppSettings instance) =>
    <String, dynamic>{
      'sound': instance.sound,
      'vibration': instance.vibration,
      'voice': instance.voice,
      'voicePhaseName': instance.voicePhaseName,
      'voiceRoundNumber': instance.voiceRoundNumber,
      'keepScreenOn': instance.keepScreenOn,
      'autoPauseOnInterruption': instance.autoPauseOnInterruption,
      'themeMode': _$AppThemeModeEnumMap[instance.themeMode]!,
      'language': _$AppLanguageEnumMap[instance.language]!,
    };

const _$AppThemeModeEnumMap = {
  AppThemeMode.system: 'system',
  AppThemeMode.light: 'light',
  AppThemeMode.dark: 'dark',
};

const _$AppLanguageEnumMap = {AppLanguage.th: 'th', AppLanguage.en: 'en'};
