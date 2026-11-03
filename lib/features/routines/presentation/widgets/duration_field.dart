import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/l10n/gen/app_localizations.dart';
import '../../../../core/utils/duration_format.dart';

/// `−  m:ss  +` with 5-second steps; tapping the value opens a picker.
/// When [optional] is true, stepping below 5s turns it off (null).
class DurationField extends StatelessWidget {
  const DurationField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.optional = false,
    this.step = const Duration(seconds: 5),
    this.min = const Duration(seconds: 1),
  });

  final String label;
  final Duration? value;
  final ValueChanged<Duration?> onChanged;
  final bool optional;
  final Duration step;
  final Duration min;

  static const max = Duration(minutes: 59, seconds: 59);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final v = value;
    final text = v == null ? l.off : formatDuration(v, roundUp: false);

    void decrease() {
      if (v == null) return;
      final next = v - step;
      if (next < min) {
        onChanged(optional ? null : min);
      } else {
        onChanged(next);
      }
    }

    void increase() {
      final next = v == null ? step : v + step;
      onChanged(next > max ? max : next);
    }

    return Row(
      children: [
        Expanded(
          child: Text(label, style: Theme.of(context).textTheme.titleMedium),
        ),
        IconButton.filledTonal(
          tooltip: l.decrease(label),
          iconSize: 28,
          onPressed: v == null ? null : decrease,
          icon: const Icon(Icons.remove),
        ),
        Semantics(
          button: true,
          label: '$label $text',
          hint: l.pickDuration,
          excludeSemantics: true,
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () => _pick(context),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 88, minHeight: 48),
              child: Center(
                child: Text(
                  text,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
            ),
          ),
        ),
        IconButton.filledTonal(
          tooltip: l.increase(label),
          iconSize: 28,
          onPressed: increase,
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }

  Future<void> _pick(BuildContext context) async {
    final l = AppLocalizations.of(context);
    var picked = value ?? const Duration(seconds: 30);
    final result = await showModalBottomSheet<Duration?>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: Theme.of(context).textTheme.titleLarge),
            SizedBox(
              height: 216,
              child: CupertinoTimerPicker(
                mode: CupertinoTimerPickerMode.ms,
                initialTimerDuration: picked,
                onTimerDurationChanged: (d) => picked = d,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  if (optional)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context, Duration.zero),
                        child: Text(l.off),
                      ),
                    ),
                  if (optional) const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: () => Navigator.pop(context, picked),
                      child: Text(l.done),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    if (result == null) return;
    if (result < min) {
      onChanged(optional ? null : min);
    } else {
      onChanged(result);
    }
  }
}

/// `−  n  +` integer stepper for the round count.
class CountField extends StatelessWidget {
  const CountField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.min = 1,
    this.max = 999,
  });

  final String label;
  final int value;
  final ValueChanged<int> onChanged;
  final int min;
  final int max;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Row(
      children: [
        Expanded(
          child: Text(label, style: Theme.of(context).textTheme.titleMedium),
        ),
        IconButton.filledTonal(
          tooltip: l.decrease(label),
          iconSize: 28,
          onPressed: value > min ? () => onChanged(value - 1) : null,
          icon: const Icon(Icons.remove),
        ),
        Semantics(
          label: '$label $value',
          excludeSemantics: true,
          child: SizedBox(
            width: 88,
            child: Text(
              '$value',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ),
        IconButton.filledTonal(
          tooltip: l.increase(label),
          iconSize: 28,
          onPressed: value < max ? () => onChanged(value + 1) : null,
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}
