import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_th.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('th'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'DayOneTimer'**
  String get appTitle;

  /// No description provided for @routines.
  ///
  /// In en, this message translates to:
  /// **'Routines'**
  String get routines;

  /// No description provided for @newRoutine.
  ///
  /// In en, this message translates to:
  /// **'New routine'**
  String get newRoutine;

  /// No description provided for @editRoutine.
  ///
  /// In en, this message translates to:
  /// **'Edit routine'**
  String get editRoutine;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @noRoutines.
  ///
  /// In en, this message translates to:
  /// **'No routines yet. Tap + to create one.'**
  String get noRoutines;

  /// No description provided for @duplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get duplicate;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @deleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?'**
  String deleteConfirm(String name);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @copySuffix.
  ///
  /// In en, this message translates to:
  /// **'{name} (copy)'**
  String copySuffix(String name);

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @prepare.
  ///
  /// In en, this message translates to:
  /// **'Prepare'**
  String get prepare;

  /// No description provided for @cooldown.
  ///
  /// In en, this message translates to:
  /// **'Cooldown'**
  String get cooldown;

  /// No description provided for @phasesPerRound.
  ///
  /// In en, this message translates to:
  /// **'Phases per round'**
  String get phasesPerRound;

  /// No description provided for @addPhase.
  ///
  /// In en, this message translates to:
  /// **'Add phase'**
  String get addPhase;

  /// No description provided for @removePhase.
  ///
  /// In en, this message translates to:
  /// **'Remove phase {name}'**
  String removePhase(String name);

  /// No description provided for @phaseName.
  ///
  /// In en, this message translates to:
  /// **'Phase name'**
  String get phaseName;

  /// No description provided for @rounds.
  ///
  /// In en, this message translates to:
  /// **'Rounds'**
  String get rounds;

  /// No description provided for @skipLastRest.
  ///
  /// In en, this message translates to:
  /// **'Skip rest after the last round'**
  String get skipLastRest;

  /// No description provided for @kindWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get kindWork;

  /// No description provided for @kindRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get kindRest;

  /// No description provided for @phaseType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get phaseType;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @colorOption.
  ///
  /// In en, this message translates to:
  /// **'Color {index}'**
  String colorOption(int index);

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @increase.
  ///
  /// In en, this message translates to:
  /// **'Increase {label}'**
  String increase(String label);

  /// No description provided for @decrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease {label}'**
  String decrease(String label);

  /// No description provided for @totalTime.
  ///
  /// In en, this message translates to:
  /// **'Total {time}'**
  String totalTime(String time);

  /// No description provided for @roundOf.
  ///
  /// In en, this message translates to:
  /// **'Round {current} / {total}'**
  String roundOf(int current, int total);

  /// No description provided for @roundsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} rounds'**
  String roundsCount(int count);

  /// No description provided for @elapsed.
  ///
  /// In en, this message translates to:
  /// **'Elapsed'**
  String get elapsed;

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remaining;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @skipPhase.
  ///
  /// In en, this message translates to:
  /// **'Skip phase'**
  String get skipPhase;

  /// No description provided for @previousPhase.
  ///
  /// In en, this message translates to:
  /// **'Previous phase'**
  String get previousPhase;

  /// No description provided for @addSeconds.
  ///
  /// In en, this message translates to:
  /// **'Add {seconds} seconds'**
  String addSeconds(int seconds);

  /// No description provided for @paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get paused;

  /// No description provided for @finished.
  ///
  /// In en, this message translates to:
  /// **'Done!'**
  String get finished;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'Start again'**
  String get restart;

  /// No description provided for @nextPhase.
  ///
  /// In en, this message translates to:
  /// **'Next: {name}'**
  String nextPhase(String name);

  /// No description provided for @secondsLeft.
  ///
  /// In en, this message translates to:
  /// **'{seconds} seconds left in {name}'**
  String secondsLeft(int seconds, String name);

  /// No description provided for @voiceFinished.
  ///
  /// In en, this message translates to:
  /// **'Workout complete'**
  String get voiceFinished;

  /// No description provided for @sound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get sound;

  /// No description provided for @vibration.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get vibration;

  /// No description provided for @voice.
  ///
  /// In en, this message translates to:
  /// **'Voice announcements'**
  String get voice;

  /// No description provided for @keepScreenOn.
  ///
  /// In en, this message translates to:
  /// **'Keep screen on while running'**
  String get keepScreenOn;

  /// No description provided for @autoPause.
  ///
  /// In en, this message translates to:
  /// **'Pause on calls and interruptions'**
  String get autoPause;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @alerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get alerts;

  /// No description provided for @display.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get display;

  /// No description provided for @errorName.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get errorName;

  /// No description provided for @errorPhases.
  ///
  /// In en, this message translates to:
  /// **'Add at least one phase'**
  String get errorPhases;

  /// No description provided for @errorPhase.
  ///
  /// In en, this message translates to:
  /// **'Each phase needs a name and a duration'**
  String get errorPhase;

  /// No description provided for @errorRounds.
  ///
  /// In en, this message translates to:
  /// **'Rounds must be at least 1'**
  String get errorRounds;

  /// No description provided for @stopTimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop the timer?'**
  String get stopTimerTitle;

  /// No description provided for @stopTimerBody.
  ///
  /// In en, this message translates to:
  /// **'Your progress in this session will be lost.'**
  String get stopTimerBody;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @keepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get keepGoing;

  /// No description provided for @notifFinished.
  ///
  /// In en, this message translates to:
  /// **'Routine finished'**
  String get notifFinished;

  /// No description provided for @notifPhaseBody.
  ///
  /// In en, this message translates to:
  /// **'{routine} · tap to return'**
  String notifPhaseBody(String routine);

  /// No description provided for @defaultRoutineName.
  ///
  /// In en, this message translates to:
  /// **'Daily stretch'**
  String get defaultRoutineName;

  /// No description provided for @defaultStretch.
  ///
  /// In en, this message translates to:
  /// **'Stretch'**
  String get defaultStretch;

  /// No description provided for @defaultRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get defaultRest;

  /// No description provided for @defaultPhaseName.
  ///
  /// In en, this message translates to:
  /// **'Phase {n}'**
  String defaultPhaseName(int n);

  /// No description provided for @pickDuration.
  ///
  /// In en, this message translates to:
  /// **'Choose duration'**
  String get pickDuration;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @startRoutine.
  ///
  /// In en, this message translates to:
  /// **'Start {name}'**
  String startRoutine(String name);

  /// No description provided for @moreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get moreActions;

  /// No description provided for @unsavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get unsavedTitle;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @voiceThree.
  ///
  /// In en, this message translates to:
  /// **'Three'**
  String get voiceThree;

  /// No description provided for @voiceTwo.
  ///
  /// In en, this message translates to:
  /// **'Two'**
  String get voiceTwo;

  /// No description provided for @voiceOne.
  ///
  /// In en, this message translates to:
  /// **'One'**
  String get voiceOne;

  /// No description provided for @voicePrepare.
  ///
  /// In en, this message translates to:
  /// **'Prepare'**
  String get voicePrepare;

  /// No description provided for @voiceWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get voiceWork;

  /// No description provided for @voiceRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get voiceRest;

  /// No description provided for @voiceCooldown.
  ///
  /// In en, this message translates to:
  /// **'Cooldown'**
  String get voiceCooldown;

  /// No description provided for @voiceRound.
  ///
  /// In en, this message translates to:
  /// **'Round {n}'**
  String voiceRound(int n);

  /// No description provided for @voicePhaseNameSetting.
  ///
  /// In en, this message translates to:
  /// **'Announce phase (Prepare, Work, Rest, Cooldown)'**
  String get voicePhaseNameSetting;

  /// No description provided for @voiceRoundNumberSetting.
  ///
  /// In en, this message translates to:
  /// **'Announce round number (Round 1, 2, 3…)'**
  String get voiceRoundNumberSetting;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'th'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'th':
      return AppLocalizationsTh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
