import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/gen/app_localizations.dart';
import '../application/settings_controller.dart';
import '../domain/app_settings.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(settingsProvider);
    final c = ref.read(settingsProvider.notifier);
    final heading = Theme.of(context).textTheme.titleSmall?.copyWith(
      color: Theme.of(context).colorScheme.primary,
    );

    Widget section(String title) => Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Semantics(header: true, child: Text(title, style: heading)),
    );

    return Scaffold(
      appBar: AppBar(title: Text(l.settings)),
      body: ListView(
        children: [
          section(l.alerts),
          SwitchListTile(
            secondary: const Icon(Icons.volume_up_outlined),
            title: Text(l.sound),
            value: s.sound,
            onChanged: (v) => c.update((s) => s.copyWith(sound: v)),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.vibration),
            title: Text(l.vibration),
            value: s.vibration,
            onChanged: (v) => c.update((s) => s.copyWith(vibration: v)),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.record_voice_over_outlined),
            title: Text(l.voice),
            value: s.voice,
            onChanged: (v) => c.update((s) => s.copyWith(voice: v)),
          ),
          // Sub-options of voice; disabled (not hidden) when voice is off.
          SwitchListTile(
            contentPadding: const EdgeInsets.only(left: 72, right: 16),
            title: Text(l.voicePhaseNameSetting),
            value: s.voicePhaseName,
            onChanged: s.voice
                ? (v) => c.update((s) => s.copyWith(voicePhaseName: v))
                : null,
          ),
          SwitchListTile(
            contentPadding: const EdgeInsets.only(left: 72, right: 16),
            title: Text(l.voiceRoundNumberSetting),
            value: s.voiceRoundNumber,
            onChanged: s.voice
                ? (v) => c.update((s) => s.copyWith(voiceRoundNumber: v))
                : null,
          ),
          SwitchListTile(
            secondary: const Icon(Icons.phone_paused_outlined),
            title: Text(l.autoPause),
            value: s.autoPauseOnInterruption,
            onChanged: (v) =>
                c.update((s) => s.copyWith(autoPauseOnInterruption: v)),
          ),
          section(l.display),
          SwitchListTile(
            secondary: const Icon(Icons.light_mode_outlined),
            title: Text(l.keepScreenOn),
            value: s.keepScreenOn,
            onChanged: (v) => c.update((s) => s.copyWith(keepScreenOn: v)),
          ),
          ListTile(
            leading: const Icon(Icons.palette_outlined),
            title: Text(l.theme),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SegmentedButton<AppThemeMode>(
              segments: [
                ButtonSegment(
                  value: AppThemeMode.system,
                  label: Text(l.themeSystem),
                ),
                ButtonSegment(
                  value: AppThemeMode.light,
                  label: Text(l.themeLight),
                ),
                ButtonSegment(
                  value: AppThemeMode.dark,
                  label: Text(l.themeDark),
                ),
              ],
              selected: {s.themeMode},
              onSelectionChanged: (v) =>
                  c.update((s) => s.copyWith(themeMode: v.first)),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(l.language),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            child: SegmentedButton<AppLanguage>(
              segments: const [
                ButtonSegment(value: AppLanguage.th, label: Text('ไทย')),
                ButtonSegment(value: AppLanguage.en, label: Text('English')),
              ],
              selected: {s.language},
              onSelectionChanged: (v) =>
                  c.update((s) => s.copyWith(language: v.first)),
            ),
          ),
        ],
      ),
    );
  }
}
