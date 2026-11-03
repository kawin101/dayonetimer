/// `m:ss`, or `h:mm:ss` from one hour up. Rounds up to whole seconds so it
/// matches the countdown display.
String formatDuration(Duration d, {bool roundUp = true}) {
  var total = roundUp ? (d.inMicroseconds + 999999) ~/ 1000000 : d.inSeconds;
  if (total < 0) total = 0;
  final h = total ~/ 3600;
  final m = (total % 3600) ~/ 60;
  final s = total % 60;
  final ss = s.toString().padLeft(2, '0');
  if (h > 0) return '$h:${m.toString().padLeft(2, '0')}:$ss';
  return '$m:$ss';
}

String formatSeconds(int seconds) => formatDuration(Duration(seconds: seconds));
