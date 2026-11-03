import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'core/l10n/gen/app_localizations.dart';
import 'features/routines/application/routines_providers.dart';
import 'features/settings/application/settings_controller.dart';
import 'features/timer/application/timer_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
  );

  await _seedOnFirstLaunch(container, prefs);
  await container.read(timerControllerProvider.notifier).init();

  runApp(
    UncontrolledProviderScope(container: container, child: const DayOneApp()),
  );
}

/// Adds the example routine once, named in the user's language.
Future<void> _seedOnFirstLaunch(
  ProviderContainer container,
  SharedPreferences prefs,
) async {
  const key = 'seeded.v1';
  if (prefs.getBool(key) ?? false) return;
  final repo = container.read(routineRepositoryProvider);
  if (await repo.isEmpty()) {
    final language = container.read(settingsProvider).language;
    final l = lookupAppLocalizations(Locale(language.code));
    await repo.save(
      defaultRoutine(
        name: l.defaultRoutineName,
        stretch: l.defaultStretch,
        rest: l.defaultRest,
      ),
    );
  }
  await prefs.setBool(key, true);
}
