// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'DayOneTimer';

  @override
  String get routines => 'รูทีน';

  @override
  String get newRoutine => 'สร้างรูทีน';

  @override
  String get editRoutine => 'แก้ไขรูทีน';

  @override
  String get settings => 'ตั้งค่า';

  @override
  String get noRoutines => 'ยังไม่มีรูทีน แตะ + เพื่อสร้าง';

  @override
  String get duplicate => 'ทำสำเนา';

  @override
  String get delete => 'ลบ';

  @override
  String get edit => 'แก้ไข';

  @override
  String deleteConfirm(String name) {
    return 'ลบ \"$name\" ใช่ไหม?';
  }

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get save => 'บันทึก';

  @override
  String copySuffix(String name) {
    return '$name (สำเนา)';
  }

  @override
  String get name => 'ชื่อ';

  @override
  String get prepare => 'เตรียมตัว';

  @override
  String get cooldown => 'คูลดาวน์';

  @override
  String get phasesPerRound => 'ช่วงในแต่ละรอบ';

  @override
  String get addPhase => 'เพิ่มช่วง';

  @override
  String removePhase(String name) {
    return 'ลบช่วง $name';
  }

  @override
  String get phaseName => 'ชื่อช่วง';

  @override
  String get rounds => 'จำนวนรอบ';

  @override
  String get skipLastRest => 'ไม่พักหลังรอบสุดท้าย';

  @override
  String get kindWork => 'ทำงาน';

  @override
  String get kindRest => 'พัก';

  @override
  String get phaseType => 'ประเภท';

  @override
  String get duration => 'ระยะเวลา';

  @override
  String get color => 'สี';

  @override
  String colorOption(int index) {
    return 'สีที่ $index';
  }

  @override
  String get off => 'ปิด';

  @override
  String increase(String label) {
    return 'เพิ่ม$label';
  }

  @override
  String decrease(String label) {
    return 'ลด$label';
  }

  @override
  String totalTime(String time) {
    return 'รวม $time';
  }

  @override
  String roundOf(int current, int total) {
    return 'รอบ $current / $total';
  }

  @override
  String roundsCount(int count) {
    return '$count รอบ';
  }

  @override
  String get elapsed => 'ผ่านไป';

  @override
  String get remaining => 'เหลือ';

  @override
  String get start => 'เริ่ม';

  @override
  String get pause => 'หยุดชั่วคราว';

  @override
  String get resume => 'เล่นต่อ';

  @override
  String get reset => 'เริ่มใหม่';

  @override
  String get skipPhase => 'ข้ามช่วง';

  @override
  String get previousPhase => 'ช่วงก่อนหน้า';

  @override
  String addSeconds(int seconds) {
    return 'เพิ่ม $seconds วินาที';
  }

  @override
  String get paused => 'หยุดชั่วคราว';

  @override
  String get finished => 'เสร็จแล้ว!';

  @override
  String get restart => 'เริ่มอีกครั้ง';

  @override
  String nextPhase(String name) {
    return 'ถัดไป: $name';
  }

  @override
  String secondsLeft(int seconds, String name) {
    return 'เหลือ $seconds วินาที ใน$name';
  }

  @override
  String get voiceFinished => 'เสร็จสิ้นแล้ว';

  @override
  String get sound => 'เสียง';

  @override
  String get vibration => 'การสั่น';

  @override
  String get voice => 'เสียงพูดบอกช่วง';

  @override
  String get keepScreenOn => 'เปิดหน้าจอค้างไว้ระหว่างจับเวลา';

  @override
  String get autoPause => 'หยุดชั่วคราวเมื่อมีสายเข้าหรือถูกขัดจังหวะ';

  @override
  String get theme => 'ธีม';

  @override
  String get themeSystem => 'ตามระบบ';

  @override
  String get themeLight => 'สว่าง';

  @override
  String get themeDark => 'มืด';

  @override
  String get language => 'ภาษา';

  @override
  String get alerts => 'การแจ้งเตือน';

  @override
  String get display => 'การแสดงผล';

  @override
  String get errorName => 'กรุณาใส่ชื่อ';

  @override
  String get errorPhases => 'เพิ่มอย่างน้อยหนึ่งช่วง';

  @override
  String get errorPhase => 'ทุกช่วงต้องมีชื่อและระยะเวลา';

  @override
  String get errorRounds => 'ต้องมีอย่างน้อย 1 รอบ';

  @override
  String get stopTimerTitle => 'หยุดตัวจับเวลา?';

  @override
  String get stopTimerBody => 'ความคืบหน้าของรอบนี้จะหายไป';

  @override
  String get stop => 'หยุด';

  @override
  String get keepGoing => 'ทำต่อ';

  @override
  String get notifFinished => 'จบรูทีนแล้ว';

  @override
  String notifPhaseBody(String routine) {
    return '$routine · แตะเพื่อกลับเข้าแอป';
  }

  @override
  String get defaultRoutineName => 'ยืดเหยียดประจำวัน';

  @override
  String get defaultStretch => 'ยืดเหยียด';

  @override
  String get defaultRest => 'พัก';

  @override
  String defaultPhaseName(int n) {
    return 'ช่วงที่ $n';
  }

  @override
  String get pickDuration => 'เลือกระยะเวลา';

  @override
  String get done => 'เสร็จ';

  @override
  String startRoutine(String name) {
    return 'เริ่ม $name';
  }

  @override
  String get moreActions => 'ตัวเลือกเพิ่มเติม';

  @override
  String get unsavedTitle => 'ละทิ้งการแก้ไข?';

  @override
  String get discard => 'ละทิ้ง';

  @override
  String get voiceThree => 'สาม';

  @override
  String get voiceTwo => 'สอง';

  @override
  String get voiceOne => 'หนึ่ง';

  @override
  String get voicePrepare => 'เตรียมตัว';

  @override
  String get voiceWork => 'ทำงาน';

  @override
  String get voiceRest => 'พัก';

  @override
  String get voiceCooldown => 'คูลดาวน์';

  @override
  String voiceRound(int n) {
    return 'รอบที่ $n';
  }

  @override
  String get voicePhaseNameSetting =>
      'พูดชื่อสถานะ (เตรียมตัว, ทำงาน, พัก, คูลดาวน์)';

  @override
  String get voiceRoundNumberSetting => 'พูดเลขรอบ (รอบที่ 1, 2, 3…)';
}
