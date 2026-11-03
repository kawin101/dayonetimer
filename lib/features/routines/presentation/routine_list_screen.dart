import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';
import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/utils/duration_format.dart';
import '../../../core/utils/system_insets.dart';
import '../../timer/application/timer_controller.dart';
import '../../timer/domain/timeline.dart';
import '../application/routines_providers.dart';
import '../domain/routine.dart';

class RoutineListScreen extends ConsumerWidget {
  const RoutineListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final routines = ref.watch(routinesProvider);
    final active = ref.watch(
      timerControllerProvider.select((v) => v.isActive ? v.session : null),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l.routines),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: l.settings,
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/routine/new'),
        icon: const Icon(Icons.add),
        label: Text(l.newRoutine),
      ),
      body: routines.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (list) => ListView(
          // 96: room for the FAB above the last card.
          padding: withSystemInsets(
            context,
            const EdgeInsets.fromLTRB(16, 8, 16, 96),
          ),
          children: [
            if (active != null)
              Card(
                color: Theme.of(context).colorScheme.primaryContainer,
                child: ListTile(
                  leading: const Icon(Icons.timer_outlined),
                  title: Text(active.routine.name),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/timer'),
                ),
              ),
            if (list.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 64),
                child: Text(
                  l.noRoutines,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            for (final r in list) _RoutineCard(routine: r),
          ],
        ),
      ),
    );
  }
}

class _RoutineCard extends ConsumerWidget {
  const _RoutineCard({required this.routine});

  final Routine routine;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final total = Timeline.fromRoutine(routine).total;
    final accent = Color(
      routine.phases.isEmpty ? 0xFF37474F : routine.phases.first.colorValue,
    );

    void start() {
      ref.read(timerControllerProvider.notifier).load(routine);
      context.push('/timer');
    }

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: InkWell(
        onTap: start,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 4, 12),
          child: Row(
            children: [
              Semantics(
                button: true,
                label: l.startRoutine(routine.name),
                excludeSemantics: true,
                child: CircleAvatar(
                  radius: 28,
                  backgroundColor: accent,
                  child: Icon(
                    Icons.play_arrow,
                    size: 32,
                    color: onColor(accent),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      routine.name,
                      style: Theme.of(context).textTheme.titleLarge,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${l.roundsCount(routine.rounds)} · ${l.totalTime(formatDuration(total))}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Text(
                      routine.phases
                          .map((p) => '${p.name} ${formatDuration(p.duration)}')
                          .join(' · '),
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              PopupMenuButton<_Action>(
                tooltip: l.moreActions,
                icon: const Icon(Icons.more_vert),
                onSelected: (a) => _onAction(context, ref, a),
                itemBuilder: (context) => [
                  PopupMenuItem(value: _Action.edit, child: Text(l.edit)),
                  PopupMenuItem(
                    value: _Action.duplicate,
                    child: Text(l.duplicate),
                  ),
                  PopupMenuItem(value: _Action.delete, child: Text(l.delete)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _onAction(BuildContext context, WidgetRef ref, _Action a) async {
    final l = AppLocalizations.of(context);
    final repo = ref.read(routineRepositoryProvider);
    switch (a) {
      case _Action.edit:
        await context.push('/routine/${routine.id}/edit');
      case _Action.duplicate:
        await repo.duplicate(routine.id, name: l.copySuffix(routine.name));
      case _Action.delete:
        final ok = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(l.deleteConfirm(routine.name)),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(l.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(l.delete),
              ),
            ],
          ),
        );
        if (ok ?? false) await repo.delete(routine.id);
    }
  }
}

enum _Action { edit, duplicate, delete }
