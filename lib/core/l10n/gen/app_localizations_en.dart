// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'DayOneTimer';

  @override
  String get routines => 'Routines';

  @override
  String get newRoutine => 'New routine';

  @override
  String get editRoutine => 'Edit routine';

  @override
  String get settings => 'Settings';

  @override
  String get noRoutines => 'No routines yet. Tap + to create one.';

  @override
  String get duplicate => 'Duplicate';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String deleteConfirm(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String copySuffix(String name) {
    return '$name (copy)';
  }

  @override
  String get name => 'Name';

  @override
  String get prepare => 'Prepare';

  @override
  String get cooldown => 'Cooldown';

  @override
  String get phasesPerRound => 'Phases per round';

  @override
  String get addPhase => 'Add phase';

  @override
  String removePhase(String name) {
    return 'Remove phase $name';
  }

  @override
  String get phaseName => 'Phase name';

  @override
  String get rounds => 'Rounds';

  @override
  String get skipLastRest => 'Skip rest after the last round';

  @override
  String get kindWork => 'Work';

  @override
  String get kindRest => 'Rest';

  @override
  String get phaseType => 'Type';

  @override
  String get duration => 'Duration';

  @override
  String get color => 'Color';

  @override
  String colorOption(int index) {
    return 'Color $index';
  }

  @override
  String get off => 'Off';

  @override
  String increase(String label) {
    return 'Increase $label';
  }

  @override
  String decrease(String label) {
    return 'Decrease $label';
  }

  @override
  String totalTime(String time) {
    return 'Total $time';
  }

  @override
  String roundOf(int current, int total) {
    return 'Round $current / $total';
  }

  @override
  String roundsCount(int count) {
    return '$count rounds';
  }

  @override
  String get elapsed => 'Elapsed';

  @override
  String get remaining => 'Remaining';

  @override
  String get start => 'Start';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get reset => 'Reset';

  @override
  String get skipPhase => 'Skip phase';

  @override
  String get previousPhase => 'Previous phase';

  @override
  String addSeconds(int seconds) {
    return 'Add $seconds seconds';
  }

  @override
  String get paused => 'Paused';

  @override
  String get finished => 'Done!';

  @override
  String get restart => 'Start again';

  @override
  String nextPhase(String name) {
    return 'Next: $name';
  }

  @override
  String secondsLeft(int seconds, String name) {
    return '$seconds seconds left in $name';
  }

  @override
  String get voiceFinished => 'Workout complete';

  @override
  String get sound => 'Sound';

  @override
  String get vibration => 'Vibration';

  @override
  String get voice => 'Voice announcements';

  @override
  String get keepScreenOn => 'Keep screen on while running';

  @override
  String get autoPause => 'Pause on calls and interruptions';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get alerts => 'Alerts';

  @override
  String get display => 'Display';

  @override
  String get errorName => 'Enter a name';

  @override
  String get errorPhases => 'Add at least one phase';

  @override
  String get errorPhase => 'Each phase needs a name and a duration';

  @override
  String get errorRounds => 'Rounds must be at least 1';

  @override
  String get stopTimerTitle => 'Stop the timer?';

  @override
  String get stopTimerBody => 'Your progress in this session will be lost.';

  @override
  String get stop => 'Stop';

  @override
  String get keepGoing => 'Keep going';

  @override
  String get notifFinished => 'Routine finished';

  @override
  String notifPhaseBody(String routine) {
    return '$routine · tap to return';
  }

  @override
  String get defaultRoutineName => 'Daily stretch';

  @override
  String get defaultStretch => 'Stretch';

  @override
  String get defaultRest => 'Rest';

  @override
  String defaultPhaseName(int n) {
    return 'Phase $n';
  }

  @override
  String get pickDuration => 'Choose duration';

  @override
  String get done => 'Done';

  @override
  String startRoutine(String name) {
    return 'Start $name';
  }

  @override
  String get moreActions => 'More actions';

  @override
  String get unsavedTitle => 'Discard changes?';

  @override
  String get discard => 'Discard';

  @override
  String get voiceThree => 'Three';

  @override
  String get voiceTwo => 'Two';

  @override
  String get voiceOne => 'One';

  @override
  String get voicePrepare => 'Prepare';

  @override
  String get voiceWork => 'Work';

  @override
  String get voiceRest => 'Rest';

  @override
  String get voiceCooldown => 'Cooldown';

  @override
  String voiceRound(int n) {
    return 'Round $n';
  }

  @override
  String get voicePhaseNameSetting =>
      'Announce phase (Prepare, Work, Rest, Cooldown)';

  @override
  String get voiceRoundNumberSetting =>
      'Announce round number (Round 1, 2, 3…)';
}
