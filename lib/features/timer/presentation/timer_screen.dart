import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';
import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/utils/duration_format.dart';
import '../../routines/domain/routine.dart';
import '../application/timer_controller.dart';
import '../domain/session.dart';
import '../domain/timer_snapshot.dart';
import 'widgets/control_bar.dart';
import 'widgets/countdown_text.dart';

class TimerScreen extends ConsumerWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(timerControllerProvider);
    final snap = view.snapshot;
    final session = view.session;
    final l = AppLocalizations.of(context);

    if (snap == null || session == null) {
      // Session was closed while this route is still up: never leave the
      // user on a blank screen.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go('/');
      });
      return const Scaffold(body: SizedBox.shrink());
    }

    final finished = snap.status == TimerStatus.finished;
    // Neon phase color for accents; the screen is a deep, dark tint of it.
    final accent = finished
        ? AppColors.work
        : Color(snap.segment?.colorValue ?? AppColors.work.toARGB32());
    const fg = Colors.white;

    return PopScope(
      canPop: !view.isActive,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) {
          // Also fires while the navigator rebuilds (e.g. context.go('/')),
          // when modifying providers is not allowed: close after the frame.
          final controller = ref.read(timerControllerProvider.notifier);
          unawaited(Future.microtask(controller.close));
          return;
        }
        if (await _confirmStop(context) && context.mounted) {
          _leave(context, ref);
        }
      },
      child: TweenAnimationBuilder<Color?>(
        tween: ColorTween(end: accent),
        duration: const Duration(milliseconds: 350),
        builder: (context, color, child) => DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.lerp(color, AppColors.black, 0.45)!,
                Color.lerp(color, AppColors.black, 0.88)!,
              ],
            ),
          ),
          child: child,
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            foregroundColor: fg,
            // The theme's title style carries its own color; override it.
            titleTextStyle: Theme.of(
              context,
            ).appBarTheme.titleTextStyle?.copyWith(color: fg),
            title: Text(session.routine.name),
            // Big full-width tabs under the title instead of small icons:
            // easy to hit when tired and sweaty.
            bottom: _ActionBanner(
              accent: accent,
              actions: [
                _BannerAction(
                  icon: Icons.edit,
                  label: l.editRoutine,
                  onTap: () => _editRoutine(context, ref),
                ),
                // Pushed on top, so the running timer keeps going underneath.
                _BannerAction(
                  icon: Icons.settings,
                  label: l.settings,
                  onTap: () => context.push('/settings'),
                ),
              ],
            ),
            leading: IconButton(
              icon: const Icon(Icons.close),
              tooltip: l.stop,
              iconSize: 28,
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ),
          body: SafeArea(
            child: DefaultTextStyle.merge(
              style: TextStyle(color: fg),
              child: IconTheme.merge(
                data: IconThemeData(color: fg),
                child: finished
                    ? _FinishedView(fg: fg, accent: accent)
                    : _RunningView(snap: snap, fg: fg, accent: accent),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Pauses (the phases may change), opens the editor, then applies the
  /// saved routine to this timer.
  Future<void> _editRoutine(BuildContext context, WidgetRef ref) async {
    final controller = ref.read(timerControllerProvider.notifier);
    final session = ref.read(timerControllerProvider).session;
    if (session == null) return;
    if (ref.read(timerControllerProvider).snapshot?.status ==
        TimerStatus.running) {
      controller.pause();
    }
    final edited = await context.push<Routine>(
      '/routine/${session.routine.id}/edit',
      extra: session.routine,
    );
    if (edited != null) controller.replaceRoutine(edited);
  }

  /// Navigate first, then discard the session (deferred: navigating pops
  /// this route mid-build, when providers may not be modified). Closing
  /// first rebuilt this screen without a session, unmounting the button
  /// whose context we navigate with and leaving a blank white screen.
  static void _leave(BuildContext context, WidgetRef ref) {
    final controller = ref.read(timerControllerProvider.notifier);
    context.go('/');
    unawaited(Future.microtask(controller.close));
  }

  Future<bool> _confirmStop(BuildContext context) async {
    final l = AppLocalizations.of(context);
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.stopTimerTitle),
        content: Text(l.stopTimerBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l.keepGoing),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l.stop),
          ),
        ],
      ),
    );
    return result ?? false;
  }
}

class _BannerAction {
  const _BannerAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;
}

class _ActionBanner extends StatelessWidget implements PreferredSizeWidget {
  const _ActionBanner({required this.accent, required this.actions});

  final Color accent;
  final List<_BannerAction> actions;

  static const _height = 76.0;

  @override
  Size get preferredSize => const Size.fromHeight(_height + 8);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      child: Material(
        color: Colors.black.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: SizedBox(
          height: _height,
          child: Row(
            children: [
              for (final (i, a) in actions.indexed) ...[
                if (i > 0)
                  VerticalDivider(
                    width: 1,
                    indent: 14,
                    endIndent: 14,
                    color: Colors.white.withValues(alpha: 0.2),
                  ),
                Expanded(
                  child: Semantics(
                    button: true,
                    label: a.label,
                    excludeSemantics: true,
                    child: InkWell(
                      onTap: a.onTap,
                      splashColor: accent.withValues(alpha: 0.3),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(a.icon, size: 30, color: accent),
                          const SizedBox(width: 10),
                          Flexible(
                            child: Text(
                              a.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _RunningView extends ConsumerWidget {
  const _RunningView({
    required this.snap,
    required this.fg,
    required this.accent,
  });

  final TimerSnapshot snap;
  final Color fg;
  final Color accent;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final controller = ref.read(timerControllerProvider.notifier);
    final segment = snap.segment;
    final round = snap.round;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          // Live region: screen readers announce phase changes, not every
          // second of the countdown.
          Semantics(
            liveRegion: true,
            child: Column(
              children: [
                Text(
                  segment?.name ?? '',
                  style: text.displayMedium?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  round == null ? ' ' : l.roundOf(round, snap.totalRounds),
                  style: text.titleLarge?.copyWith(
                    color: fg,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: controller.toggle,
              child: Semantics(
                button: true,
                label: l.secondsLeft(snap.displaySeconds, segment?.name ?? ''),
                hint: snap.status == TimerStatus.running ? l.pause : l.resume,
                excludeSemantics: true,
                child: Center(
                  child: CountdownText(
                    seconds: snap.displaySeconds,
                    color: fg,
                    dimmed: snap.status != TimerStatus.running,
                  ),
                ),
              ),
            ),
          ),
          if (snap.status == TimerStatus.paused)
            Text(
              l.paused,
              style: text.titleLarge?.copyWith(
                color: accent,
                fontWeight: FontWeight.w800,
              ),
            ),
          if (snap.next != null)
            Text(
              l.nextPhase(snap.next!.name),
              style: text.titleMedium?.copyWith(
                color: fg.withValues(alpha: 0.85),
              ),
            ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: snap.progress,
              minHeight: 10,
              color: accent,
              backgroundColor: fg.withValues(alpha: 0.15),
              semanticsLabel: l.elapsed,
              semanticsValue: '${(snap.progress * 100).round()}%',
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _TimeLabel(
                label: l.elapsed,
                value: formatDuration(snap.elapsed, roundUp: false),
              ),
              const Spacer(),
              _TimeLabel(
                label: l.remaining,
                value: formatDuration(snap.totalRemaining),
                end: true,
              ),
            ],
          ),
          const SizedBox(height: 16),
          ControlBar(snap: snap, color: fg, accent: accent),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _TimeLabel extends StatelessWidget {
  const _TimeLabel({
    required this.label,
    required this.value,
    this.end = false,
  });

  final String label;
  final String value;
  final bool end;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: end
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: text.labelLarge?.copyWith(
              color: DefaultTextStyle.of(context).style.color,
            ),
          ),
          Text(
            value,
            style: text.titleLarge?.copyWith(
              color: DefaultTextStyle.of(context).style.color,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _FinishedView extends ConsumerStatefulWidget {
  const _FinishedView({required this.fg, required this.accent});
  final Color fg;
  final Color accent;

  @override
  ConsumerState<_FinishedView> createState() => _FinishedViewState();
}

class _FinishedViewState extends ConsumerState<_FinishedView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      SemanticsService.announce(
        AppLocalizations.of(context).finished,
        Directionality.of(context),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fg = widget.fg;
    final accent = widget.accent;
    final controller = ref.read(timerControllerProvider.notifier);
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(Icons.emoji_events, size: 120, color: accent),
          const SizedBox(height: 16),
          Text(
            l.finished,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              color: accent,
              fontWeight: FontWeight.w900,
            ),
          ),
          const Spacer(),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: accent,
              foregroundColor: onColor(accent),
              minimumSize: const Size.fromHeight(64),
            ),
            onPressed: controller.start,
            icon: const Icon(Icons.replay),
            label: Text(l.restart),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: fg,
              side: BorderSide(color: fg),
              minimumSize: const Size.fromHeight(64),
            ),
            onPressed: () => TimerScreen._leave(context, ref),
            child: Text(l.done),
          ),
        ],
      ),
    );
  }
}
