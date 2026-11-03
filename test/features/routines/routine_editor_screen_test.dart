import 'package:dayonetimer/core/db/app_database.dart';
import 'package:dayonetimer/core/l10n/gen/app_localizations.dart';
import 'package:dayonetimer/features/routines/application/routines_providers.dart';
import 'package:dayonetimer/features/routines/presentation/routine_editor_screen.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  Future<void> pumpEditor(WidgetTester tester, {String? routineId}) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: RoutineEditorScreen(routineId: routineId),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  // Regression: creating a routine threw during initState (localizations
  // looked up too early) and the screen spun forever.
  testWidgets('new routine screen loads with default phases', (tester) async {
    await pumpEditor(tester);
    expect(tester.takeException(), isNull);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('New routine'), findsOneWidget);
    expect(find.text('Phases per round'), findsOneWidget);
  });

  // Regression: the last row (Cooldown) sat behind Android's 3-button
  // navigation bar because the list's explicit padding ignored it.
  testWidgets('last row stays above the system navigation bar', (tester) async {
    const navBar = 48.0; // logical px, typical 3-button bar
    tester.view.devicePixelRatio = 3;
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.padding = const FakeViewPadding(bottom: navBar * 3);
    addTearDown(tester.view.reset);

    await pumpEditor(tester);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -5000));
    await tester.pumpAndSettle();

    final screenHeight = 2340 / 3;
    final plus = find.byTooltip('Increase Cooldown');
    expect(plus, findsOneWidget);
    expect(
      tester.getRect(plus).bottom,
      lessThanOrEqualTo(screenHeight - navBar),
    );
  });
}
