import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme.dart';
import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/utils/duration_format.dart';
import '../../../core/utils/system_insets.dart';
import '../../timer/domain/timeline.dart';
import '../application/routines_providers.dart';
import '../domain/routine.dart';
import 'widgets/duration_field.dart';

class RoutineEditorScreen extends ConsumerStatefulWidget {
  const RoutineEditorScreen({super.key, this.routineId, this.fallback});

  /// Null creates a new routine.
  final String? routineId;

  /// Used when [routineId] is no longer in the database, e.g. the timer's
  /// copy of a routine that was deleted while the timer was open. Saving
  /// recreates it.
  final Routine? fallback;

  @override
  ConsumerState<RoutineEditorScreen> createState() =>
      _RoutineEditorScreenState();
}

class _RoutineEditorScreenState extends ConsumerState<RoutineEditorScreen> {
  Routine? _draft;
  Routine? _original;
  final _name = TextEditingController();
  final _phaseNames = <String, TextEditingController>{};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Not in initState: _load reads AppLocalizations, which is an inherited
    // widget and may not be looked up until initState has returned.
    if (!_loadStarted) {
      _loadStarted = true;
      _load();
    }
  }

  bool _loadStarted = false;

  Future<void> _load() async {
    final id = widget.routineId;
    final existing = id == null
        ? null
        : await ref.read(routineRepositoryProvider).get(id);
    if (!mounted) return;
    final l = AppLocalizations.of(context);
    final routine =
        existing ??
        widget.fallback ??
        Routine(
          id: newId(),
          name: '',
          prepare: const Duration(seconds: 10),
          rounds: 8,
          updatedAt: DateTime.now(),
          phases: [
            PhaseTemplate(
              id: newId(),
              name: l.kindWork,
              duration: const Duration(seconds: 30),
              colorValue: phaseColors[0],
            ),
            PhaseTemplate(
              id: newId(),
              name: l.kindRest,
              duration: const Duration(seconds: 15),
              colorValue: phaseColors[1],
              kind: PhaseKind.rest,
            ),
          ],
        );
    _name.text = routine.name;
    for (final p in routine.phases) {
      _phaseNames[p.id] = TextEditingController(text: p.name);
    }
    setState(() {
      _draft = routine;
      _original = routine;
    });
  }

  @override
  void dispose() {
    _name.dispose();
    for (final c in _phaseNames.values) {
      c.dispose();
    }
    super.dispose();
  }

  /// Draft with text field contents applied.
  Routine _current() {
    final d = _draft!;
    return d.copyWith(
      name: _name.text,
      phases: [
        for (final p in d.phases) p.copyWith(name: _phaseNames[p.id]!.text),
      ],
    );
  }

  void _update(Routine Function(Routine) f) =>
      setState(() => _draft = f(_current()));

  void _updatePhase(int index, PhaseTemplate Function(PhaseTemplate) f) =>
      _update((r) {
        final phases = [...r.phases];
        phases[index] = f(phases[index]);
        return r.copyWith(phases: phases);
      });

  void _addPhase() {
    final l = AppLocalizations.of(context);
    final n = _draft!.phases.length;
    final phase = PhaseTemplate(
      id: newId(),
      name: l.defaultPhaseName(n + 1),
      duration: const Duration(seconds: 20),
      colorValue: defaultColorFor(PhaseKind.work),
    );
    _phaseNames[phase.id] = TextEditingController(text: phase.name);
    _update((r) => r.copyWith(phases: [...r.phases, phase]));
  }

  void _removePhase(int index) => _update((r) {
    final phases = [...r.phases];
    _phaseNames.remove(phases.removeAt(index).id)?.dispose();
    return r.copyWith(phases: phases);
  });

  Future<void> _save() async {
    final l = AppLocalizations.of(context);
    final routine = _current();
    final errors = routine.validate();
    if (errors.isNotEmpty) {
      final message = switch (errors.first) {
        RoutineError.emptyName => l.errorName,
        RoutineError.noPhases => l.errorPhases,
        RoutineError.invalidRounds => l.errorRounds,
        RoutineError.invalidPhase ||
        RoutineError.invalidDuration => l.errorPhase,
      };
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
      return;
    }
    await ref.read(routineRepositoryProvider).save(routine);
    _original = routine;
    // Returned so an open timer can pick up the edited routine.
    if (mounted) Navigator.of(context).pop(routine);
  }

  bool get _dirty => _draft != null && _current() != _original;

  Future<bool> _confirmDiscard() async {
    final l = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.unsavedTitle),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l.discard),
          ),
        ],
      ),
    );
    return ok ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final draft = _draft;
    if (draft == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final total = Timeline.fromRoutine(draft).total;

    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (await _confirmDiscard() && context.mounted) {
          _original = _current();
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.routineId == null ? l.newRoutine : l.editRoutine),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilledButton(onPressed: _save, child: Text(l.save)),
            ),
          ],
        ),
        body: ReorderableListView.builder(
          padding: withSystemInsets(
            context,
            const EdgeInsets.fromLTRB(16, 8, 16, 32),
          ),
          buildDefaultDragHandles: false,
          header: _Header(
            nameController: _name,
            draft: draft,
            total: total,
            onChanged: _update,
          ),
          footer: _Footer(
            draft: draft,
            onAddPhase: _addPhase,
            onChanged: _update,
          ),
          itemCount: draft.phases.length,
          onReorder: (from, to) => _update((r) {
            final phases = [...r.phases];
            final item = phases.removeAt(from);
            phases.insert(to > from ? to - 1 : to, item);
            return r.copyWith(phases: phases);
          }),
          itemBuilder: (context, i) {
            final p = draft.phases[i];
            return _PhaseCard(
              key: ValueKey(p.id),
              index: i,
              phase: p,
              nameController: _phaseNames[p.id]!,
              canRemove: draft.phases.length > 1,
              onChanged: (f) => _updatePhase(i, f),
              onRemove: () => _removePhase(i),
            );
          },
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.nameController,
    required this.draft,
    required this.total,
    required this.onChanged,
  });

  final TextEditingController nameController;
  final Routine draft;
  final Duration total;
  final void Function(Routine Function(Routine)) onChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: nameController,
          textCapitalization: TextCapitalization.sentences,
          style: Theme.of(context).textTheme.titleLarge,
          decoration: InputDecoration(
            labelText: l.name,
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l.totalTime(formatDuration(total)),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        DurationField(
          label: l.prepare,
          value: draft.prepare,
          optional: true,
          onChanged: (d) => onChanged((r) => r.copyWith(prepare: d)),
        ),
        const Divider(height: 32),
        Text(l.phasesPerRound, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
      ],
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({
    required this.draft,
    required this.onAddPhase,
    required this.onChanged,
  });

  final Routine draft;
  final VoidCallback onAddPhase;
  final void Function(Routine Function(Routine)) onChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: onAddPhase,
          icon: const Icon(Icons.add),
          label: Text(l.addPhase),
        ),
        const Divider(height: 32),
        CountField(
          label: l.rounds,
          value: draft.rounds,
          onChanged: (n) => onChanged((r) => r.copyWith(rounds: n)),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l.skipLastRest),
          value: draft.skipLastRest,
          onChanged: (v) => onChanged((r) => r.copyWith(skipLastRest: v)),
        ),
        const SizedBox(height: 8),
        DurationField(
          label: l.cooldown,
          value: draft.cooldown,
          optional: true,
          onChanged: (d) => onChanged((r) => r.copyWith(cooldown: d)),
        ),
      ],
    );
  }
}

class _PhaseCard extends StatelessWidget {
  const _PhaseCard({
    super.key,
    required this.index,
    required this.phase,
    required this.nameController,
    required this.canRemove,
    required this.onChanged,
    required this.onRemove,
  });

  final int index;
  final PhaseTemplate phase;
  final TextEditingController nameController;
  final bool canRemove;
  final void Function(PhaseTemplate Function(PhaseTemplate)) onChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final color = Color(phase.colorValue);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: color, width: 3),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                ReorderableDragStartListener(
                  index: index,
                  child: const Padding(
                    padding: EdgeInsets.all(12),
                    child: Icon(Icons.drag_indicator),
                  ),
                ),
                Expanded(
                  child: TextField(
                    controller: nameController,
                    decoration: InputDecoration(labelText: l.phaseName),
                  ),
                ),
                IconButton(
                  tooltip: l.removePhase(phase.name),
                  onPressed: canRemove ? onRemove : null,
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SegmentedButton<PhaseKind>(
              segments: [
                ButtonSegment(value: PhaseKind.work, label: Text(l.kindWork)),
                ButtonSegment(value: PhaseKind.rest, label: Text(l.kindRest)),
              ],
              selected: {phase.kind},
              // Switching kind also swaps green/red if the color was still
              // the other kind's default.
              onSelectionChanged: (s) => onChanged(
                (p) => p.copyWith(
                  kind: s.first,
                  colorValue: p.colorValue == defaultColorFor(p.kind)
                      ? defaultColorFor(s.first)
                      : p.colorValue,
                ),
              ),
            ),
            const SizedBox(height: 8),
            DurationField(
              label: l.duration,
              value: phase.duration,
              onChanged: (d) => onChanged((p) => p.copyWith(duration: d!)),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 4,
              runSpacing: 4,
              children: [
                for (final (i, c) in phaseColors.indexed)
                  _ColorDot(
                    color: Color(c),
                    selected: c == phase.colorValue,
                    label: l.colorOption(i + 1),
                    onTap: () => onChanged((p) => p.copyWith(colorValue: c)),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ColorDot extends StatelessWidget {
  const _ColorDot({
    required this.color,
    required this.selected,
    required this.label,
    required this.onTap,
  });

  final Color color;
  final bool selected;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onTap,
        radius: 26,
        child: SizedBox(
          width: 48,
          height: 48,
          child: Center(
            child: CircleAvatar(
              radius: 18,
              backgroundColor: color,
              child: selected
                  ? Icon(Icons.check, color: onColor(color), size: 20)
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}
