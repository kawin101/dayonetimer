/// Time source abstraction so the timer engine never calls `DateTime.now()`
/// directly and can be driven deterministically in tests.
abstract interface class Clock {
  DateTime now();
}

/// Wall-clock time captured once, advanced by a monotonic [Stopwatch].
///
/// Within a process this is immune to the user changing the system time.
/// Monotonic clocks may stop while the device sleeps (iOS suspension), so the
/// app calls [resync] whenever it returns to the foreground. Across a process
/// kill only wall time survives, which is what the persisted session uses.
class MonotonicClock implements Clock {
  MonotonicClock() {
    resync();
  }

  late DateTime _base;
  final Stopwatch _stopwatch = Stopwatch();

  void resync() {
    _base = DateTime.now();
    _stopwatch
      ..reset()
      ..start();
  }

  @override
  DateTime now() => _base.add(_stopwatch.elapsed);
}

/// Manually advanced clock for tests.
class FakeClock implements Clock {
  FakeClock([DateTime? start]) : _now = start ?? DateTime.utc(2026, 1, 1);

  DateTime _now;

  @override
  DateTime now() => _now;

  void advance(Duration d) => _now = _now.add(d);

  void set(DateTime value) => _now = value;
}
