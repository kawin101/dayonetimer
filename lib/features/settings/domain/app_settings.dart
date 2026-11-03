import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_settings.freezed.dart';
part 'app_settings.g.dart';

enum AppThemeMode { system, light, dark }

enum AppLanguage {
  th('th', 'th-TH'),
  en('en', 'en-US');

  const AppLanguage(this.code, this.ttsLocale);
  final String code;
  final String ttsLocale;
}

@freezed
abstract class AppSettings with _$AppSettings {
  const factory AppSettings({
    @Default(true) bool sound,
    @Default(true) bool vibration,
    @Default(true) bool voice,

    /// Speak "Prepare / Work / Rest / Cooldown" when a phase starts.
    @Default(true) bool voicePhaseName,

    /// Speak "Round N" when a round starts. Off by default: most people
    /// found it noisy.
    @Default(false) bool voiceRoundNumber,
    @Default(true) bool keepScreenOn,
    @Default(true) bool autoPauseOnInterruption,
    @Default(AppThemeMode.dark) AppThemeMode themeMode,
    @Default(AppLanguage.th) AppLanguage language,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsFromJson(json);
}
