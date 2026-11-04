import 'package:dayonetimer/app/app.dart';
import 'package:dayonetimer/core/clock/clock.dart';
import 'package:dayonetimer/core/db/app_database.dart';
import 'package:dayonetimer/features/routines/application/routines_providers.dart';
import 'package:dayonetimer/features/routines/domain/routine.dart';
import 'package:dayonetimer/features/settings/application/settings_controller.dart';
import 'package:dayonetimer/features/timer/application/timer_controller.dart';
import 'package:dayonetimer/features/timer/domain/session.dart';
import 'package:dayonetimer/features/timer/presentation/timer_screen.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  final routine = Routine(
    id: 'r',
    name: 'Quick',
    rounds: 1,
    updatedAt: DateTime.utc(2026),
    phases: const [
      PhaseTemplate(
        id: 'w',
        name: 'Go',
        duration: Duration(seconds: 2),
        colorValue: 0xFF00E676,
      ),
    ],
  );

  Future<(ProviderContainer, FakeClock, AppDatabase)> setUpApp() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final db = AppDatabase(NativeDatabase.memory());
    final clock = FakeClock();
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        appDatabaseProvider.overrideWithValue(db),
        clockProvider.overrideWithValue(clock),
      ],
    );
    addTearDown(container.dispose);
    final controller = container.read(timerControllerProvider.notifier);
    controller.load(routine);
    await controller.start();
    return (container, clock, db);
  }

  // Regression: "Done" on the finished screen cleared the session first,
  // which unmounted the button and left a blank white screen.
  testWidgets('Done on the finished screen returns to the routine list', (
    tester,
  ) async {
    final (container, clock, db) = await setUpApp();
    clock.advance(const Duration(seconds: 3));

    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const DayOneApp()),
    );
    await tester.pump(const Duration(milliseconds: 200)); // one tick
    await tester.pumpAndSettle();
    expect(find.text('เสร็จแล้ว!'), findsOneWidget);

    await tester.tap(find.text('เสร็จ'));
    await tester.pumpAndSettle();

    expect(find.byType(TimerScreen), findsNothing);
    expect(find.text('รูทีน'), findsOneWidget); // routine list title
    expect(container.read(timerControllerProvider).session, isNull);

    await db.close();
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('+20 sits right of skip and lengthens the current phase', (
    tester,
  ) async {
    final (container, _, db) = await setUpApp();
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const DayOneApp()),
    );
    await tester.pump(const Duration(milliseconds: 200));

    final add = find.text('+20');
    expect(
      tester.getCenter(add).dx,
      greaterThan(tester.getCenter(find.byIcon(Icons.skip_next)).dx),
    );

    final before = container.read(timerControllerProvider).snapshot!;
    await tester.tap(add);
    await tester.pump(const Duration(milliseconds: 200));

    final after = container.read(timerControllerProvider).snapshot!;
    expect(after.status, TimerStatus.running);
    expect(after.total, before.total + const Duration(seconds: 20));
    expect(
      after.segmentRemaining,
      before.segmentRemaining + const Duration(seconds: 20),
    );
    expect(tester.takeException(), isNull);

    // Stop first: closing the database under a running timer never returns.
    await tester.tap(find.byIcon(Icons.close));
    await tester.pump(const Duration(milliseconds: 500)); // dialog opens
    await tester.tap(find.widgetWithText(FilledButton, 'หยุด'));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    await db.close();
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Stop from a running timer returns to the routine list', (
    tester,
  ) async {
    final (container, _, db) = await setUpApp();
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const DayOneApp()),
    );
    await tester.pump(const Duration(milliseconds: 200));

    await tester.tap(find.byIcon(Icons.close));
    await tester.pump(const Duration(milliseconds: 500)); // dialog opens
    await tester.tap(find.widgetWithText(FilledButton, 'หยุด'));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    expect(tester.takeException(), isNull);
    expect(find.byType(TimerScreen), findsNothing);
    expect(find.text('รูทีน'), findsOneWidget);
    expect(container.read(timerControllerProvider).session, isNull);

    await db.close();
    await tester.pumpWidget(const SizedBox());
  });
}
