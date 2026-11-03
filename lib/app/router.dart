import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/routines/domain/routine.dart';
import '../features/routines/presentation/routine_editor_screen.dart';
import '../features/routines/presentation/routine_list_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/timer/application/timer_controller.dart';
import '../features/timer/presentation/timer_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    // Created on first build, after main() restored any killed session.
    initialLocation: ref.read(timerControllerProvider).session == null
        ? '/'
        : '/timer',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const RoutineListScreen(),
        routes: [
          GoRoute(
            path: 'routine/new',
            builder: (context, state) => const RoutineEditorScreen(),
          ),
          GoRoute(
            path: 'routine/:id/edit',
            builder: (context, state) => RoutineEditorScreen(
              routineId: state.pathParameters['id'],
              fallback: state.extra as Routine?,
            ),
          ),
          GoRoute(
            path: 'timer',
            redirect: (context, state) =>
                ref.read(timerControllerProvider).session == null ? '/' : null,
            builder: (context, state) => const TimerScreen(),
          ),
          GoRoute(
            path: 'settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
    ],
  );
});
