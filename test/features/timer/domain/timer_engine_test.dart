import 'dart:convert';

import 'package:dayonetimer/core/clock/clock.dart';
import 'package:dayonetimer/features/routines/domain/routine.dart';
import 'package:dayonetimer/features/timer/domain/cue.dart';
import 'package:dayonetimer/features/timer/domain/session.dart';
import 'package:dayonetimer/features/timer/domain/timeline.dart';
import 'package:dayonetimer/features/timer/domain/timer_engine.dart';
import 'package:flutter_test/flutter_test.dart';

Duration s(num seconds) => Duration(microseconds: (seconds * 1e6).round());

Routine stretchRoutine({
  int rounds = 26,
  bool skipLastRest = true,
  Duration? prepare = const Duration(seconds: 10),
  Duration? cooldown,
}) => Routine(
  id: 'r1',
  name: 'Stretch',
  prepare: prepare,
  rounds: rounds,
  skipLastRest: skipLastRest,
  cooldown: cooldown,
  updatedAt: DateTime.utc(2026),
  phases: const [
    PhaseTemplate(
      id: 'p1',
      name: 'Stretch',
      duration: Duration(seconds: 20),
      colorValue: 0xFF2E7D32,
    ),
    PhaseTemplate(
      id: 'p2',
      name: 'Rest',
      duration: Duration(seconds: 10),
      colorValue: 0xFFC62828,
      kind: PhaseKind.rest,
    ),
  ],
);

void main() {
  group('Timeline', () {
    test('example routine: prepare + 26 rounds, no rest after last', () {
      final t = Timeline.fromRoutine(stretchRoutine());
      expect(t.segments.length, 1 + 25 * 2 + 1);
      expect(t.total, s(10 + 25 * 30 + 20));
      expect(t.segments.first.type, SegmentType.prepare);
      expect(t.segments.first.round, isNull);
      expect(t.segments.last.name, 'Stretch');
      expect(t.segments.last.round, 26);
      expect(t.totalRounds, 26);
    });

    test('offsets are contiguous', () {
      final t = Timeline.fromRoutine(stretchRoutine(cooldown: s(30)));
      for (var i = 1; i < t.segments.length; i++) {
        expect(t.segments[i].start, t.segments[i - 1].end);
        expect(t.segments[i].index, i);
      }
      expect(t.segments.last.type, SegmentType.cooldown);
    });

    test('skipLastRest=false keeps final rest', () {
      final t = Timeline.fromRoutine(stretchRoutine(skipLastRest: false));
      expect(t.segments.length, 1 + 26 * 2);
      expect(t.segments.last.name, 'Rest');
      expect(t.total, s(10 + 26 * 30));
    });

    test('skipLastRest never removes the whole final round', () {
      final r = stretchRoutine(rounds: 2).copyWith(
        phases: const [
          PhaseTemplate(
            id: 'x',
            name: 'Rest',
            duration: Duration(seconds: 5),
            colorValue: 0,
            kind: PhaseKind.rest,
          ),
        ],
      );
      final t = Timeline.fromRoutine(r);
      expect(t.segments.where((x) => x.round == 2), hasLength(1));
    });

    test('no prepare, single round', () {
      final t = Timeline.fromRoutine(stretchRoutine(rounds: 1, prepare: null));
      expect(t.segments.map((x) => x.name), ['Stretch']);
      expect(t.total, s(20));
    });

    test('zero-length prepare is dropped', () {
      final t = Timeline.fromRoutine(stretchRoutine(prepare: Duration.zero));
      expect(t.segments.first.type, SegmentType.phase);
    });

    test('indexAt boundaries belong to the starting segment', () {
      final t = Timeline.fromRoutine(stretchRoutine());
      expect(t.indexAt(Duration.zero), 0);
      expect(t.indexAt(s(9.999)), 0);
      expect(t.indexAt(s(10)), 1);
      expect(t.indexAt(s(30)), 2);
      expect(t.indexAt(t.total - s(0.001)), t.segments.length - 1);
      expect(t.indexAt(t.total), t.segments.length);
    });
  });

  group('TimerEngine round counting', () {
    final engine = TimerEngine.forRoutine(stretchRoutine());
    final clock = FakeClock();

    test('round counter at points in time', () {
      var session = engine.start(engine.initial(stretchRoutine()), clock.now());
      final t0 = clock.now();
      expect(engine.snapshot(session, t0).round, isNull); // prepare
      expect(engine.snapshot(session, t0.add(s(10))).round, 1);
      expect(engine.snapshot(session, t0.add(s(35))).round, 1); // rest r1
      expect(engine.snapshot(session, t0.add(s(40))).round, 2);
      expect(engine.snapshot(session, t0.add(s(10 + 4 * 30))).round, 5);
      final last = engine.snapshot(session, t0.add(s(10 + 25 * 30 + 1)));
      expect(last.round, 26);
      expect(last.next, isNull);
      session = engine.settle(session, t0.add(s(10000)));
      expect(session.status, TimerStatus.finished);
    });
  });

  group('TimerEngine timing', () {
    late FakeClock clock;
    late TimerEngine engine;
    late TimerSession session;

    setUp(() {
      clock = FakeClock();
      engine = TimerEngine.forRoutine(stretchRoutine());
      session = engine.initial(stretchRoutine());
    });

    test('idle does not advance', () {
      clock.advance(s(100));
      expect(engine.elapsed(session, clock.now()), Duration.zero);
      expect(engine.snapshot(session, clock.now()).displaySeconds, 10);
    });

    test('displaySeconds rounds up', () {
      session = engine.start(session, clock.now());
      clock.advance(s(7.001));
      expect(engine.snapshot(session, clock.now()).displaySeconds, 3);
      clock.advance(s(0.999));
      expect(engine.snapshot(session, clock.now()).displaySeconds, 2);
    });

    test('remaining time is computed from timestamps, not ticks', () {
      session = engine.start(session, clock.now());
      // One huge jump == many small ones.
      clock.advance(s(123.456));
      final snap = engine.snapshot(session, clock.now());
      expect(snap.elapsed, s(123.456));
      // 123.456 - 10 prepare = 113.456 -> round 4, offset 23.456 into it (rest)
      expect(snap.round, 4);
      expect(snap.segment!.name, 'Rest');
      expect(snap.segmentRemaining, s(6.544));
      expect(snap.totalRemaining, snap.total - s(123.456));
    });

    test('no drift over a full routine with jittery ticks', () {
      session = engine.start(session, clock.now());
      final start = clock.now();
      var ticks = 0;
      while (engine.snapshot(session, clock.now()).status ==
          TimerStatus.running) {
        // Irregular tick intervals between 37ms and 213ms.
        clock.advance(Duration(milliseconds: 37 + (ticks * 53) % 177));
        ticks++;
      }
      final finishedAfter = clock.now().difference(start);
      expect(finishedAfter >= engine.timeline.total, isTrue);
      expect(finishedAfter - engine.timeline.total < s(0.25), isTrue);
    });

    test('pause freezes time, resume continues exactly', () {
      session = engine.start(session, clock.now());
      clock.advance(s(15));
      session = engine.pause(session, clock.now());
      expect(session.status, TimerStatus.paused);
      expect(session.anchorElapsed, s(15));

      clock.advance(const Duration(hours: 3));
      expect(engine.elapsed(session, clock.now()), s(15));

      session = engine.resume(session, clock.now());
      clock.advance(s(5.5));
      expect(engine.elapsed(session, clock.now()), s(20.5));
    });

    test('many pause/resume cycles accumulate only running time', () {
      session = engine.start(session, clock.now());
      for (var i = 0; i < 50; i++) {
        clock.advance(s(1.3));
        session = engine.pause(session, clock.now());
        clock.advance(s(7));
        session = engine.resume(session, clock.now());
      }
      expect(engine.elapsed(session, clock.now()), s(65));
    });

    test('pause after the end finishes instead', () {
      session = engine.start(session, clock.now());
      clock.advance(const Duration(hours: 1));
      session = engine.pause(session, clock.now());
      expect(session.status, TimerStatus.finished);
      expect(session.anchorElapsed, engine.timeline.total);
    });

    test('wall clock moving backwards never rewinds', () {
      session = engine.start(session, clock.now());
      clock.advance(s(-30));
      expect(engine.elapsed(session, clock.now()), Duration.zero);
    });

    test('restore after kill: JSON round trip keeps running time', () {
      session = engine.start(session, clock.now());
      clock.advance(s(42));
      final json = jsonEncode(session.toJson());

      clock.advance(s(60)); // app was dead for a minute
      final restored = TimerSession.fromJson(
        jsonDecode(json) as Map<String, dynamic>,
      );
      final engine2 = TimerEngine.forRoutine(restored.routine);
      expect(restored, session);
      expect(engine2.elapsed(restored, clock.now()), s(102));
    });

    test('restore after kill past the end settles to finished', () {
      session = engine.start(session, clock.now());
      clock.advance(const Duration(days: 1));
      session = engine.settle(session, clock.now());
      expect(session.status, TimerStatus.finished);
      expect(engine.snapshot(session, clock.now()).progress, 1.0);
    });

    test('start from finished restarts', () {
      session = engine.start(session, clock.now());
      clock.advance(const Duration(hours: 1));
      session = engine.settle(session, clock.now());
      session = engine.start(session, clock.now());
      expect(session.status, TimerStatus.running);
      expect(engine.elapsed(session, clock.now()), Duration.zero);
    });

    test('reset returns to idle at zero', () {
      session = engine.start(session, clock.now());
      clock.advance(s(50));
      session = engine.reset(session);
      expect(session.status, TimerStatus.idle);
      expect(engine.elapsed(session, clock.now()), Duration.zero);
    });

    test('snapshots within the same second look the same', () {
      session = engine.start(session, clock.now());
      clock.advance(s(12.1));
      final a = engine.snapshot(session, clock.now());
      clock.advance(s(0.8));
      final b = engine.snapshot(session, clock.now());
      clock.advance(s(0.2));
      final c = engine.snapshot(session, clock.now());
      expect(b.looksSameAs(a), isTrue);
      expect(c.looksSameAs(b), isFalse);
      expect(
        engine
            .snapshot(engine.pause(session, clock.now()), clock.now())
            .looksSameAs(c),
        isFalse,
      );
    });

    test('progress is linear over total time', () {
      session = engine.start(session, clock.now());
      clock.advance(engine.timeline.total ~/ 2);
      expect(
        engine.snapshot(session, clock.now()).progress,
        closeTo(0.5, 1e-9),
      );
    });
  });

  group('skip / previous', () {
    late FakeClock clock;
    late TimerEngine engine;
    late TimerSession session;

    setUp(() {
      clock = FakeClock();
      engine = TimerEngine.forRoutine(stretchRoutine());
      session = engine.start(engine.initial(stretchRoutine()), clock.now());
    });

    test('skip jumps to next segment start and keeps running', () {
      clock.advance(s(3));
      session = engine.skip(session, clock.now());
      expect(session.status, TimerStatus.running);
      expect(engine.elapsed(session, clock.now()), s(10));
      clock.advance(s(1));
      expect(engine.snapshot(session, clock.now()).segment!.name, 'Stretch');
    });

    test('skip while paused stays paused', () {
      session = engine.pause(session, clock.now());
      session = engine.skip(session, clock.now());
      expect(session.status, TimerStatus.paused);
      expect(session.anchorElapsed, s(10));
    });

    test('skip on last segment finishes', () {
      session = session.copyWith(
        anchorElapsed: engine.timeline.segments.last.start + s(1),
        anchorWallTime: clock.now(),
      );
      session = engine.skip(session, clock.now());
      expect(session.status, TimerStatus.finished);
    });

    test('previous late in segment restarts it', () {
      clock.advance(s(15)); // 5s into round 1 stretch
      session = engine.previous(session, clock.now());
      expect(engine.elapsed(session, clock.now()), s(10));
    });

    test('previous early in segment goes back one', () {
      clock.advance(s(11)); // 1s into round 1 stretch
      session = engine.previous(session, clock.now());
      expect(engine.elapsed(session, clock.now()), Duration.zero);
    });

    test('previous on first segment restarts it', () {
      clock.advance(s(1));
      session = engine.previous(session, clock.now());
      expect(engine.elapsed(session, clock.now()), Duration.zero);
    });

    test('previous from finished goes to last segment, paused', () {
      clock.advance(const Duration(hours: 1));
      session = engine.previous(session, clock.now());
      expect(session.status, TimerStatus.paused);
      expect(session.anchorElapsed, engine.timeline.segments.last.start);
    });
  });

  group('addTime', () {
    final routine = stretchRoutine(rounds: 2);
    final t0 = DateTime.utc(2026);

    TimerEngine engineFor(TimerSession s) =>
        TimerEngine.forRoutine(routine, extraTime: s.extraTime);

    test('lengthens only the current segment and keeps elapsed', () {
      final engine = TimerEngine.forRoutine(routine);
      final s0 = engine.start(engine.initial(routine), t0);
      final now = t0.add(s(15));
      final added = engine.addTime(s0, now);
      final longer = engineFor(added);

      final before = engine.snapshot(s0, now);
      final after = longer.snapshot(added, now);
      expect(after.elapsed, before.elapsed);
      expect(after.segment!.index, before.segment!.index);
      expect(after.segmentRemaining, before.segmentRemaining + s(20));
      expect(after.total, before.total + s(20));
      expect(added.status, TimerStatus.running);
      expect(longer.timeline.segments[3].duration, s(20));
    });

    test('adds up, and survives a JSON round trip', () {
      final engine = TimerEngine.forRoutine(routine);
      final paused = engine.pause(
        engine.start(engine.initial(routine), t0),
        t0.add(s(1)),
      );
      final twice = engine.addTime(engine.addTime(paused, t0), t0);
      expect(twice.status, TimerStatus.paused);
      expect(twice.extraTime, {0: s(40)});

      final restored = TimerSession.fromJson(
        jsonDecode(jsonEncode(twice.toJson())) as Map<String, dynamic>,
      );
      expect(restored, twice);
    });

    test('moves cues to the new end of the segment', () {
      final engine = TimerEngine.forRoutine(routine);
      final s0 = engine.start(engine.initial(routine), t0);
      final longer = engineFor(engine.addTime(s0, t0.add(s(9))));
      expect(longer.cuesBetween(s(9), s(10)), isEmpty);
      expect(longer.cuesBetween(s(29), s(30)).last, isA<PhaseStarted>());
    });

    test('ignored when idle or finished', () {
      final engine = TimerEngine.forRoutine(routine);
      final idle = engine.initial(routine);
      expect(engine.addTime(idle, t0), idle);

      final running = engine.start(idle, t0);
      final late = t0.add(engine.timeline.total + s(1));
      final finished = engine.addTime(running, late);
      expect(finished.status, TimerStatus.finished);
      expect(finished.extraTime, isEmpty);
    });

    test('reset and restarting after the finish drop added time', () {
      final engine = TimerEngine.forRoutine(routine);
      final added = engine.addTime(
        engine.start(engine.initial(routine), t0),
        t0,
      );
      expect(engine.reset(added).extraTime, isEmpty);

      final finished = added.copyWith(status: TimerStatus.finished);
      expect(engine.start(finished, t0).extraTime, isEmpty);
    });
  });

  group('cues', () {
    final engine = TimerEngine.forRoutine(stretchRoutine(rounds: 2));
    // prepare 0-10, stretch 10-30, rest 30-40, stretch 40-60 (end)

    test('countdown beeps and phase change for first segment', () {
      final cues = engine.cuesBetween(Duration.zero, s(10));
      expect(cues.map((c) => c.toString()), [
        'Beep(3 @${s(7)})',
        'Beep(2 @${s(8)})',
        'Beep(1 @${s(9)})',
        'PhaseStarted(Stretch r1 @${s(10)})',
      ]);
    });

    test('final segment ends with RoutineFinished', () {
      final cues = engine.cuesBetween(s(59), s(60));
      expect(cues.single, isA<RoutineFinished>());
    });

    test('tick rate does not change cues', () {
      final once = engine.cuesBetween(Duration.zero, s(60));
      final stepped = <Cue>[];
      var t = Duration.zero;
      while (t < s(60)) {
        final next = t + const Duration(milliseconds: 173);
        stepped.addAll(engine.cuesBetween(t, next > s(60) ? s(60) : next));
        t = next;
      }
      expect(stepped.map((c) => c.toString()), once.map((c) => c.toString()));
      expect(once.whereType<PhaseStarted>(), hasLength(3));
      expect(once.whereType<CountdownBeep>(), hasLength(12));
    });

    test('interval is half-open: boundary not repeated', () {
      expect(engine.cuesBetween(s(10), s(10.5)), isEmpty);
    });

    test('short segments only beep within themselves', () {
      final r = stretchRoutine(rounds: 1, prepare: s(2));
      final e = TimerEngine.forRoutine(r);
      final beeps = e
          .cuesBetween(Duration.zero, s(2))
          .whereType<CountdownBeep>()
          .map((b) => b.secondsLeft);
      expect(beeps, [1]);
    });

    test('forPlayback drops stale backlog after a long gap', () {
      final cues = engine.cuesBetween(Duration.zero, s(45));
      final played = TimerEngine.forPlayback(cues, s(45));
      expect(played.single, isA<PhaseStarted>());
      expect((played.single as PhaseStarted).segment.name, 'Stretch');
      expect(
        TimerEngine.forPlayback(cues, const Duration(milliseconds: 100)),
        cues,
      );
    });

    test('upcomingCues places phase changes on the wall clock', () {
      final clock = FakeClock();
      var session = engine.start(
        engine.initial(stretchRoutine(rounds: 2)),
        clock.now(),
      );
      clock.advance(s(5));
      final up = engine.upcomingCues(session, clock.now());
      expect(up.map((u) => u.fireAt.difference(clock.now())), [
        s(5),
        s(25),
        s(35),
        s(55),
      ]);
      expect(up.last.cue, isA<RoutineFinished>());
      session = engine.pause(session, clock.now());
      expect(engine.upcomingCues(session, clock.now()), isEmpty);
    });
  });
}
