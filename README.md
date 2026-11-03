# DayOneTimer

แอปจับเวลาแบบ interval (ยืดเหยียด / ออกกำลังกาย) สำหรับ Android และ iOS ทุกอย่างทำงานและเก็บข้อมูลบนเครื่อง ไม่มี backend

## เริ่มต้น

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # freezed / json / drift
flutter gen-l10n                                            # ข้อความไทย/อังกฤษ
flutter test
flutter run
```

ใช้ Flutter 3.35.x (Dart 3.9) แพ็กเกจถูก pin ให้เข้ากับเวอร์ชันนี้

## โครงสร้าง

```
lib/
  app/                 MaterialApp, go_router, theme
  core/                clock (monotonic/fake), drift database, l10n, format
  features/
    timer/
      domain/          TimerEngine, Timeline, TimerSession, Cue  ← Dart ล้วน ไม่มี Flutter
      data/            SessionStore (เก็บ session ที่กำลังรันไว้ใน SharedPreferences)
      services/        AlertService, AndroidForegroundService, IosNotificationScheduler
      application/     TimerController (Riverpod)
      presentation/    TimerScreen + widgets
    routines/          Routine model, Drift repository, list/editor screens
    settings/          AppSettings, repository, controller, screen
```

## หลักการจับเวลา

- `TimerSession` เก็บแค่ `status`, `anchorElapsed`, `anchorWallTime`
  เวลาที่ผ่านไป = `anchorElapsed + (now − anchorWallTime)` ระหว่างกำลังรัน
- ทุกคำสั่ง (start/pause/skip/previous/reset) เป็นฟังก์ชันบริสุทธิ์ `(session, now) → session`
- Ticker ทุก 100ms มีไว้แค่สั่งคำนวณใหม่ จำนวน tick ไม่มีผลกับเวลา จึงไม่ drift
- เสียงเตือนคำนวณจาก `cuesBetween(from, to]` ถ้าห่างจาก tick ก่อนหน้านานเกิน 1.5s (เช่นแอปถูกพักไว้)
  จะเล่นแค่ cue ล่าสุด ไม่ปล่อยเสียงบี๊บค้างออกมาพร้อมกัน
- session ถูกบันทึกทุกครั้งที่มีคำสั่ง เปิดแอปใหม่หลังถูก kill ก็คำนวณต่อจาก timestamp ได้ทันที

## Android กับ iOS: ข้อจำกัดเรื่อง background และวิธีรับมือ

| เรื่อง | Android | iOS |
|---|---|---|
| ล็อกจอ / สลับแอป | Foreground service (`specialUse`) + partial wakelock ทำให้ process ยังทำงาน เสียงบี๊บ/เสียงพูดดังตามเวลาปกติ | ใช้ background mode `audio` และเล่นไฟล์เสียงเงียบวนไว้ระหว่างจับเวลา ทำให้แอปไม่ถูกพัก |
| Notification | แจ้งเตือนค้างไว้ แสดงช่วง · วินาทีที่เหลือ · รอบ พร้อมปุ่ม Pause/Resume และ Skip ส่วนนี้ isolate ของ service คำนวณเองจาก session ที่บันทึกไว้ จึงยังนับต่อได้แม้ UI ตายไป | ตอนแอปเข้า background จะตั้ง local notification ไว้ทุกครั้งที่เปลี่ยนช่วง (สูงสุด 60 รายการ เพราะ iOS ให้ค้างได้ 64) และยกเลิกทั้งหมดเมื่อกลับเข้าแอป |
| ปัดแอปทิ้งจาก recents | service ยังทำงานและ notification ยังนับต่อ แต่ไม่มีเสียงบี๊บ (เสียงอยู่ใน UI isolate) เปิดแอปใหม่ก็ sync ต่อได้ | iOS ปิด process ทันที ที่เหลือมีแค่ notification ที่ตั้งเวลาไว้ เปิดแอปใหม่ก็ sync ต่อ |
| Notification ทำได้แค่ไหน | — | เล่นเสียงได้ 1 ครั้งต่อการเปลี่ยนช่วง ไม่มีบี๊บ 3-2-1 และไม่มีเสียงพูด ตอนอยู่ background จะงดเสียงชิมในแอปเพื่อไม่ให้ดังซ้อนกับ notification |
| สายเข้า / ถูกขัดจังหวะ | หยุดชั่วคราวอัตโนมัติได้เฉพาะตอนที่แอปถือ audio focus อยู่ (ระหว่างเล่นเสียงเตือน) **ข้อจำกัด:** ถ้าจะจับสายเข้าได้ทุกครั้งต้องใช้ `READ_PHONE_STATE` + native code ซึ่งยังไม่ได้ทำ | audio session เปิดอยู่ตลอด จึงได้รับ interruption ทุกครั้งและหยุดชั่วคราวให้ (ไม่เล่นต่อเอง) |
| เพลงจากแอปอื่น | ขอ focus แบบ transient-may-duck เฉพาะช่วงที่มีเสียงเตือน เพลงจะเบาลงชั่วครู่แล้วกลับมาดังเหมือนเดิม | `mixWithOthers` ตลอด และสลับเป็น `duckOthers` เฉพาะตอนพูด |
| นาฬิกา | `MonotonicClock` จะ resync กับเวลาจริงทุกครั้งที่แอปกลับมา foreground (เพราะ monotonic clock อาจหยุดเดินตอนเครื่อง sleep) | เหมือนกัน |

**รีวิวบน store:**
- Google Play ต้องการคำอธิบายสำหรับ FGS ประเภท `specialUse` (ใส่ไว้ใน manifest แล้ว)
- Apple อาจถามถึง background audio ให้ตอบว่าเสียงเตือนจับเวลาคือฟังก์ชันหลักของแอป

## Min SDK

- **Android minSdk = 24** Flutter 3.35 กำหนดขั้นต่ำไว้ที่ 24 และ `flutter_tts` 4.x กับ `audio_session` 0.2.x ก็ต้องการ 24 เช่นกัน จึงลงไปถึง 21 ไม่ได้ถ้าไม่ลดเวอร์ชัน Flutter
- **iOS 13.0**

## ทดสอบบนเครื่องจริง (ทำเองด้วยมือ)

1. **ล็อกจอระหว่างรูทีน:** Android ต้องยังได้ยินบี๊บ 3-2-1, เสียงเปลี่ยนช่วง และเสียงพูด notification ต้องนับลง ส่วน iOS ต้องได้ยินเสียงเหมือนกัน
2. **สลับไปแอปอื่น 1 นาทีแล้วกลับมา:** เวลาบนจอต้องตรงกับนาฬิกาจับเวลาข้างนอก และไม่มีเสียงบี๊บค้างดังออกมาพร้อมกัน
3. **Kill แอประหว่างรัน แล้วเปิดใหม่:** ต้องเปิดเข้าหน้า timer ที่เวลาถูกต้อง ถ้าเวลาเลยจบรูทีนไปแล้วต้องกลับไปหน้ารายการ
4. **Kill ตอนหยุดชั่วคราว แล้วเปิดใหม่:** ต้องยังหยุดอยู่ที่วินาทีเดิม
5. **สายเข้า (เปิด auto-pause ไว้):** iOS ต้องหยุดชั่วคราว ส่วน Android ดูข้อจำกัดในตารางด้านบน
6. **เปิด Spotify/YouTube Music ระหว่างจับเวลา:** เพลงต้องเล่นต่อ เบาลงเฉพาะตอนมีเสียงเตือนหรือเสียงพูด
7. **ปุ่ม Pause/Skip บน notification (Android):** กดแล้วแอปต้อง sync ตามเมื่อเปิดกลับมา
8. **TalkBack / VoiceOver:** ชื่อช่วงต้องถูกอ่านเมื่อเปลี่ยนช่วง ปุ่มทุกปุ่มต้องมี label
9. **Android 13+:** ขอสิทธิ์ notification ครั้งแรกที่กด Start

## ไฟล์เสียง

`assets/sounds/*.wav` เป็นเสียงที่สร้างขึ้นชั่วคราว (sine tone) เปลี่ยนเป็นไฟล์ของคุณเองได้โดยใช้ชื่อไฟล์เดิม
ถ้าต้องการเสียง notification แบบกำหนดเองบน iOS ให้เพิ่มไฟล์ .caf/.wav (ยาวไม่เกิน 30 วินาที) เข้า Runner target ใน Xcode
แล้วตั้งค่า `sound:` ใน `ios_notification_scheduler.dart`
