import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme.dart';
import '../../../../core/l10n/gen/app_localizations.dart';
import '../../application/timer_controller.dart';
import '../../domain/session.dart';
import '../../domain/timer_engine.dart';
import '../../domain/timer_snapshot.dart';

/// Bottom controls, sized for thumbs: reset · previous · play/pause · skip ·
/// add time.
class ControlBar extends ConsumerWidget {
  const ControlBar({
    super.key,
    required this.snap,
    required this.color,
    required this.accent,
  });

  final TimerSnapshot snap;
  final Color color;

  /// Phase color for the main play/pause button.
  final Color accent;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = ref.read(timerControllerProvider.notifier);
    final running = snap.status == TimerStatus.running;
    final idle = snap.status == TimerStatus.idle;
    final active = running || snap.status == TimerStatus.paused;
    final addSeconds = TimerEngine.addTimeStep.inSeconds;

    final mainLabel = running ? l.pause : (idle ? l.start : l.resume);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _RoundButton(
          icon: Icons.restart_alt,
          tooltip: l.reset,
          color: color,
          onPressed: idle ? null : c.reset,
        ),
        _RoundButton(
          icon: Icons.skip_previous,
          tooltip: l.previousPhase,
          color: color,
          onPressed: idle ? null : c.previous,
        ),
        SizedBox(
          width: 96,
          height: 96,
          child: FilledButton(
            style: FilledButton.styleFrom(
              shape: const CircleBorder(),
              backgroundColor: accent,
              foregroundColor: onColor(accent),
              padding: EdgeInsets.zero,
            ),
            onPressed: c.toggle,
            child: Semantics(
              label: mainLabel,
              excludeSemantics: true,
              child: Icon(running ? Icons.pause : Icons.play_arrow, size: 56),
            ),
          ),
        ),
        _RoundButton(
          icon: Icons.skip_next,
          tooltip: l.skipPhase,
          color: color,
          onPressed: c.skip,
        ),
        IconButton(
          icon: FittedBox(
            child: Text(
              '+$addSeconds',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: active ? color : color.withValues(alpha: 0.35),
              ),
            ),
          ),
          tooltip: l.addSeconds(addSeconds),
          constraints: const BoxConstraints.tightFor(width: 56, height: 56),
          onPressed: active ? c.addTime : null,
        ),
      ],
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.tooltip,
    required this.color,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final Color color;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon),
      tooltip: tooltip,
      iconSize: 36,
      color: color,
      disabledColor: color.withValues(alpha: 0.35),
      constraints: const BoxConstraints.tightFor(width: 56, height: 56),
      onPressed: onPressed,
    );
  }
}
