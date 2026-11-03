import 'package:flutter/material.dart';

import '../../../../core/utils/duration_format.dart';

/// The big number: scales to fill the available space so it can be read
/// from across the room. Shows `m:ss` from one minute up.
class CountdownText extends StatelessWidget {
  const CountdownText({
    super.key,
    required this.seconds,
    required this.color,
    this.dimmed = false,
  });

  final int seconds;
  final Color color;
  final bool dimmed;

  @override
  Widget build(BuildContext context) {
    final label = seconds >= 60 ? formatSeconds(seconds) : '$seconds';
    return FittedBox(
      fit: BoxFit.contain,
      child: AnimatedOpacity(
        opacity: dimmed ? 0.55 : 1,
        duration: const Duration(milliseconds: 200),
        child: Text(
          label,
          // Text scaling would only shrink the FittedBox result; ignore it.
          textScaler: TextScaler.noScaling,
          style: TextStyle(
            color: color,
            fontSize: 220,
            height: 1,
            fontWeight: FontWeight.w900,
            shadows: [
              Shadow(color: color.withValues(alpha: 0.25), blurRadius: 24),
            ],
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ),
    );
  }
}
