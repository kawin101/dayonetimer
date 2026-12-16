<table>
  <tr>
    <td align="center"><img src="docs/screenshots/routines.png" alt="Routine list with three saved routines" width="250"><br><b>Routines</b></td>
    <td align="center"><img src="docs/screenshots/new-routine.png" alt="New routine screen with name, prepare time and phases" width="250"><br><b>New routine</b></td>
    <td align="center"><img src="docs/screenshots/phases-and-rounds.png" alt="Routine editor with phases, rounds and cooldown" width="250"><br><b>Phases and rounds</b></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/settings.png" alt="Settings for alerts, display, theme and language" width="250"><br><b>Settings</b></td>
    <td align="center"><img src="docs/screenshots/timer-prepare.png" alt="Yellow timer screen counting down the prepare time" width="250"><br><b>Prepare</b></td>
    <td align="center"><img src="docs/screenshots/timer-work.png" alt="Green timer screen during a work phase, round 20 of 26" width="250"><br><b>Work</b></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/timer-rest.png" alt="Red timer screen during a rest phase, round 20 of 26" width="250"><br><b>Rest</b></td>
    <td align="center"><img src="docs/screenshots/timer-cooldown.png" alt="Blue timer screen during the cooldown" width="250"><br><b>Cooldown</b></td>
    <td align="center"><img src="docs/screenshots/timer-done.png" alt="Finished screen with a trophy and a Start again button" width="250"><br><b>Done</b></td>
  </tr>
</table>

# DayOneTimer

DayOneTimer is an interval timer for stretching and workouts, on Android and iOS. Everything runs and is saved on your device. There is no backend.

## Features

- Create your own routines with work and rest phases, rounds, prepare time and cooldown.
- Give each phase its own name, length and color.
- Get alerts by sound, vibration and voice.
- Keep the timer going when the screen is locked or you switch apps.
- Choose a light or dark theme, and Thai or English.

## Getting started

You need Flutter 3.35.x (Dart 3.9). The packages are pinned to work with this version.

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # generate freezed / json / drift code
flutter gen-l10n                                            # generate Thai and English text
flutter test
flutter run
```

### Minimum OS versions

- **Android 7.0 (API 24).** Flutter 3.35, `flutter_tts` 4.x and `audio_session` 0.2.x all need API 24. Going lower means using an older Flutter version.
- **iOS 15.0.** This is the lowest version that Xcode 27 supports.

## Project structure

```
lib/
  app/                 MaterialApp, go_router, theme
  core/                clock (monotonic/fake), drift database, l10n, formatting
  features/
    timer/
      domain/          TimerEngine, Timeline, TimerSession, Cue (pure Dart, no Flutter)
      data/            SessionStore (saves the running session in SharedPreferences)
      services/        AlertService, AndroidForegroundService, IosNotificationScheduler
      application/     TimerController (Riverpod)
      presentation/    TimerScreen and widgets
    routines/          Routine model, Drift repository, list and editor screens
    settings/          AppSettings, repository, controller, screen
```

## How the timer works

- **Time comes from timestamps, not from counting ticks.** `TimerSession` stores only `status`, `anchorElapsed` and `anchorWallTime`. While running, elapsed time = `anchorElapsed + (now − anchorWallTime)`.
- **The timer does not drift.** A ticker runs every 100 ms, but it only asks for a new calculation. Late or missed ticks do not change the time.
- **Commands are pure functions.** Start, pause, skip, previous and reset all work as `(session, now) → session`.
- **Old beeps do not pile up.** Alerts come from `cuesBetween(from, to]`. If more than 1.5 seconds have passed since the last tick (for example, the app was suspended), only the latest alert plays.
- **The timer survives a restart.** The session is saved after every command, so the app can work out the correct time when it is opened again.

## Background behavior on Android and iOS

| Situation | Android | iOS |
|---|---|---|
| Screen locked or app switched | A foreground service (`specialUse`) and a partial wakelock keep the app running. Beeps and voice play on time. | The app uses the `audio` background mode and loops a silent sound while the timer runs, so iOS does not suspend it. |
| Notifications | An ongoing notification shows the phase, seconds left and round, with Pause/Resume and Skip buttons. The service calculates these from the saved session, so it keeps counting even if the UI is closed. | When the app goes to the background, it schedules one notification per phase change (up to 60, because iOS allows 64). They are all canceled when you return to the app. |
| App swiped away from recents | The service and notification keep counting, but there are no beeps because sound runs in the UI isolate. Opening the app syncs it again. | iOS stops the app right away. Only the scheduled notifications remain. Opening the app syncs it again. |
| Notification limits | None | One sound per phase change, with no 3-2-1 beeps and no voice. The in-app chime is muted in the background so the two sounds do not overlap. |
| Phone calls and interruptions | Auto-pause works only while the app holds audio focus, which is while an alert is playing. **Known limit:** catching every call needs `READ_PHONE_STATE` and native code, which is not done yet. | The audio session is always active, so every interruption pauses the timer. It does not resume by itself. |
| Music from other apps | Music gets quieter during an alert, then returns to normal. | Music keeps playing and gets quieter only during voice announcements. |
| Clock | `MonotonicClock` syncs with the real time whenever the app returns to the foreground, because the monotonic clock may stop while the device sleeps. | Same as Android. |

### Store review notes

- **Google Play** asks for a reason to use the `specialUse` foreground service. It is already in the manifest.
- **Apple** may ask why the app uses background audio. Explain that timer sounds are the main function of the app.

## Manual tests on a real device

1. **Lock the screen during a routine.** You should still hear the 3-2-1 beeps, phase change sounds and voice. On Android, the notification should keep counting down.
2. **Use another app for 1 minute, then return.** The time should match a separate stopwatch, and old beeps should not play all at once.
3. **Kill the app while the timer runs, then open it.** The timer screen should show the correct time. If the routine has already ended, the app should show the routine list.
4. **Kill the app while paused, then open it.** It should still be paused at the same second.
5. **Receive a phone call with auto-pause on.** iOS should pause. For Android, see the known limit in the table above.
6. **Play Spotify or YouTube Music while the timer runs.** Music should keep playing and get quieter only during alerts or voice.
7. **Tap Pause or Skip on the Android notification.** The app should show the same state when you open it.
8. **Turn on TalkBack or VoiceOver.** Each new phase name should be read aloud, and every button should have a label.
9. **Press Start for the first time on Android 13 or later.** The app should ask for notification permission.

## Sound files

The files in `assets/sounds/*.wav` are simple placeholder tones. To use your own sounds, replace them and keep the same file names.

To use a custom notification sound on iOS:

1. Add a `.caf` or `.wav` file (30 seconds or shorter) to the Runner target in Xcode.
2. Set `sound:` in `lib/features/timer/services/ios_notification_scheduler.dart`.

## License

Copyright 2026 Kawinphop Chomnikorn. Licensed under the [Apache License 2.0](LICENSE).
