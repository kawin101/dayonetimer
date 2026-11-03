import 'package:dayonetimer/features/routines/domain/routine.dart';
import 'package:dayonetimer/features/timer/domain/timeline.dart';
import 'package:dayonetimer/features/timer/services/alert_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final phrases = AlertPhrases(
    phase: (t) => switch (t) {
      PhaseType.prepare => 'เตรียมตัว',
      PhaseType.work => 'ทำงาน',
      PhaseType.rest => 'พัก',
      PhaseType.cooldown => 'คูลดาวน์',
    },
    round: (n) => 'รอบที่ $n',
    count: (n) => '$n',
    finished: 'เสร็จ',
  );

  Routine routine(List<PhaseTemplate> phases) => Routine(
    id: 'r',
    name: 'r',
    prepare: const Duration(seconds: 10),
    rounds: 3,
    updatedAt: DateTime.utc(2026),
    phases: phases,
  );

  const work = PhaseTemplate(
    id: 'w',
    name: 'ยืดเหยียด',
    duration: Duration(seconds: 20),
    colorValue: 0,
  );
  const rest = PhaseTemplate(
    id: 'p',
    name: 'พัก',
    duration: Duration(seconds: 10),
    colorValue: 0,
    kind: PhaseKind.rest,
  );

  // Defaults: phase name on, round number off.
  List<String> spoken(
    Routine r, {
    bool phaseName = true,
    bool roundNumber = false,
  }) => [
    for (final s in Timeline.fromRoutine(r).segments)
      AlertService.phaseAnnouncement(
        s,
        phrases,
        phaseName: phaseName,
        roundNumber: roundNumber,
      ),
  ];

  String say(Segment s) => AlertService.phaseAnnouncement(
    s,
    phrases,
    phaseName: true,
    roundNumber: false,
  );

  test('default: phase type only, no round number', () {
    expect(spoken(routine([work, rest])), [
      'เตรียมตัว',
      'ทำงาน',
      'พัก',
      'ทำงาน',
      'พัก',
      'ทำงาน',
    ]);
  });

  test('order of phases does not change what is spoken', () {
    expect(spoken(routine([rest, work])).take(4), [
      'เตรียมตัว',
      'พัก',
      'ทำงาน',
      'พัก',
    ]);
  });

  test('announcement does not depend on what was spoken before', () {
    final segs = Timeline.fromRoutine(routine([work, rest])).segments;
    // e.g. "previous" from round 2 back to the rest of round 1.
    expect(say(segs[2]), 'พัก');
    expect(say(segs[3]), 'ทำงาน');
  });

  group('SpeechGate', () {
    final t0 = DateTime.utc(2026);
    DateTime at(int ms) => t0.add(Duration(milliseconds: ms));

    test('phase name right after a countdown word is always spoken', () {
      final gate = SpeechGate();
      expect(gate.admit('หนึ่ง', important: false, now: at(0)), isTrue);
      expect(gate.admit('พัก', important: true, now: at(1000)), isTrue);
    });

    test('countdown word does not talk over an announcement', () {
      final gate = SpeechGate();
      expect(
        gate.admit('รอบที่ 2, ทำงาน', important: true, now: at(0)),
        isTrue,
      );
      expect(gate.admit('สาม', important: false, now: at(1000)), isFalse);
      expect(gate.admit('สอง', important: false, now: at(5000)), isTrue);
    });

    test('countdown words do not block each other', () {
      final gate = SpeechGate();
      expect(gate.admit('สาม', important: false, now: at(0)), isTrue);
      expect(gate.admit('สอง', important: false, now: at(1000)), isTrue);
      expect(gate.admit('หนึ่ง', important: false, now: at(2000)), isTrue);
    });

    test('a newer announcement replaces an older one', () {
      final gate = SpeechGate();
      expect(gate.admit('ยืดเหยียด', important: true, now: at(0)), isTrue);
      expect(gate.admit('พัก', important: true, now: at(300)), isTrue);
    });
  });

  test('never speaks the user-entered name, only the localized type', () {
    const englishNamedRest = PhaseTemplate(
      id: 'x',
      name: 'Chill out',
      duration: Duration(seconds: 10),
      colorValue: 0,
      kind: PhaseKind.rest,
    );
    final r = routine([
      work,
      englishNamedRest,
    ]).copyWith(cooldown: const Duration(seconds: 30));
    final out = spoken(r);
    expect(out.any((t) => t.contains('ยืดเหยียด')), isFalse);
    expect(out.any((t) => t.contains('Chill out')), isFalse);
    expect(out.first, 'เตรียมตัว');
    expect(out[2], 'พัก');
    expect(out.last, 'คูลดาวน์');
  });

  test('segment phase types', () {
    final t = Timeline.fromRoutine(
      routine([work, rest]).copyWith(cooldown: const Duration(seconds: 5)),
    );
    expect(t.segments.first.phaseType, PhaseType.prepare);
    expect(t.segments[1].phaseType, PhaseType.work);
    expect(t.segments[2].phaseType, PhaseType.rest);
    expect(t.segments.last.phaseType, PhaseType.cooldown);
  });

  test('round number on: said on the work phase that opens a round', () {
    expect(spoken(routine([work, rest]), roundNumber: true), [
      'เตรียมตัว',
      'รอบที่ 1, ทำงาน',
      'พัก',
      'รอบที่ 2, ทำงาน',
      'พัก',
      'รอบที่ 3, ทำงาน',
    ]);
  });

  test('round number on never attaches to a rest, even rest-first', () {
    final out = spoken(routine([rest, work]), roundNumber: true);
    expect(out[1], 'พัก');
    expect(out[2], 'รอบที่ 1, ทำงาน');
  });

  test('round number only (phase name off)', () {
    expect(spoken(routine([work, rest]), phaseName: false, roundNumber: true), [
      '',
      'รอบที่ 1',
      '',
      'รอบที่ 2',
      '',
      'รอบที่ 3',
    ]);
  });

  test('both off: nothing is spoken at phase changes', () {
    final out = spoken(routine([work, rest]), phaseName: false);
    expect(out.every((t) => t.isEmpty), isTrue);
  });
}
