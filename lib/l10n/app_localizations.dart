import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('tr')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'GainStack'**
  String get appTitle;

  /// No description provided for @settingsScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsScreenTitle;

  /// No description provided for @authSignUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get authSignUpTitle;

  /// No description provided for @authSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get authSignInTitle;

  /// No description provided for @authSignUpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create an account and we\'ll set up your plan together.'**
  String get authSignUpSubtitle;

  /// No description provided for @authSignInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in and pick up where you left off.'**
  String get authSignInSubtitle;

  /// No description provided for @authContinueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get authContinueWithApple;

  /// No description provided for @authContinueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authContinueWithGoogle;

  /// No description provided for @authOrWithEmail.
  ///
  /// In en, this message translates to:
  /// **'or with email'**
  String get authOrWithEmail;

  /// No description provided for @authEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmailHint;

  /// No description provided for @authPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPasswordHint;

  /// No description provided for @authSignUpButton.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get authSignUpButton;

  /// No description provided for @authSignInButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authSignInButton;

  /// No description provided for @authSwitchToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get authSwitchToSignIn;

  /// No description provided for @authSwitchToSignUp.
  ///
  /// In en, this message translates to:
  /// **'New here? Create an account'**
  String get authSwitchToSignUp;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPassword;

  /// No description provided for @authResetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get authResetPasswordTitle;

  /// No description provided for @authResetPasswordMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we\'ll send you a reset link.'**
  String get authResetPasswordMessage;

  /// No description provided for @authResetPasswordSend.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get authResetPasswordSend;

  /// No description provided for @authResetPasswordSent.
  ///
  /// In en, this message translates to:
  /// **'If that email exists, a reset link has been sent.'**
  String get authResetPasswordSent;

  /// No description provided for @authResetPasswordFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the reset link. Please try again.'**
  String get authResetPasswordFailed;

  /// No description provided for @authNewPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Set a new password'**
  String get authNewPasswordTitle;

  /// No description provided for @authNewPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get authNewPasswordHint;

  /// No description provided for @authNewPasswordButton.
  ///
  /// In en, this message translates to:
  /// **'Update password'**
  String get authNewPasswordButton;

  /// No description provided for @authNewPasswordSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password updated.'**
  String get authNewPasswordSuccess;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @onboardingWelcomeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Training and food, in one plan.'**
  String get onboardingWelcomeHeadline;

  /// No description provided for @onboardingWelcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A few quick questions, then we\'ll build a program and calorie target that fit you.'**
  String get onboardingWelcomeSubtitle;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingGetStarted;

  /// No description provided for @onboardingNameTitle.
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get onboardingNameTitle;

  /// No description provided for @onboardingNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get onboardingNameHint;

  /// No description provided for @onboardingGenderTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s your gender?'**
  String get onboardingGenderTitle;

  /// No description provided for @onboardingGenderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get onboardingGenderMale;

  /// No description provided for @onboardingGenderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get onboardingGenderFemale;

  /// No description provided for @onboardingGenderUnspecified.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get onboardingGenderUnspecified;

  /// No description provided for @onboardingAgeTitle.
  ///
  /// In en, this message translates to:
  /// **'How old are you?'**
  String get onboardingAgeTitle;

  /// No description provided for @onboardingHeightTitle.
  ///
  /// In en, this message translates to:
  /// **'Your height (cm)'**
  String get onboardingHeightTitle;

  /// No description provided for @onboardingWeightTitle.
  ///
  /// In en, this message translates to:
  /// **'Your weight (kg)'**
  String get onboardingWeightTitle;

  /// No description provided for @onboardingTargetWeightTitle.
  ///
  /// In en, this message translates to:
  /// **'Target weight (kg)'**
  String get onboardingTargetWeightTitle;

  /// No description provided for @onboardingFitnessLevelTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s your fitness level?'**
  String get onboardingFitnessLevelTitle;

  /// No description provided for @fitnessBeginnerLabel.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get fitnessBeginnerLabel;

  /// No description provided for @fitnessBeginnerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Learning basic form (0-1 year)'**
  String get fitnessBeginnerSubtitle;

  /// No description provided for @fitnessIntermediateLabel.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get fitnessIntermediateLabel;

  /// No description provided for @fitnessIntermediateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Training consistently (1-3 years)'**
  String get fitnessIntermediateSubtitle;

  /// No description provided for @fitnessAdvancedLabel.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get fitnessAdvancedLabel;

  /// No description provided for @fitnessAdvancedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Heavy training & periodization (3+ years)'**
  String get fitnessAdvancedSubtitle;

  /// No description provided for @onboardingPrimaryGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s your main goal?'**
  String get onboardingPrimaryGoalTitle;

  /// No description provided for @goalLoseWeight.
  ///
  /// In en, this message translates to:
  /// **'Lose weight'**
  String get goalLoseWeight;

  /// No description provided for @goalBuildMuscle.
  ///
  /// In en, this message translates to:
  /// **'Build muscle'**
  String get goalBuildMuscle;

  /// No description provided for @goalLoseFat.
  ///
  /// In en, this message translates to:
  /// **'Lose fat'**
  String get goalLoseFat;

  /// No description provided for @goalMaintainFitness.
  ///
  /// In en, this message translates to:
  /// **'Stay fit'**
  String get goalMaintainFitness;

  /// No description provided for @onboardingDaysPerWeekTitle.
  ///
  /// In en, this message translates to:
  /// **'How many days a week do you want to train?'**
  String get onboardingDaysPerWeekTitle;

  /// No description provided for @onboardingMostPopular.
  ///
  /// In en, this message translates to:
  /// **'Most popular'**
  String get onboardingMostPopular;

  /// No description provided for @onboardingDurationTitle.
  ///
  /// In en, this message translates to:
  /// **'How long should your workouts be?'**
  String get onboardingDurationTitle;

  /// No description provided for @onboardingDurationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String onboardingDurationMinutes(int minutes);

  /// No description provided for @onboardingLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Where do you train?'**
  String get onboardingLocationTitle;

  /// No description provided for @locationGym.
  ///
  /// In en, this message translates to:
  /// **'Gym'**
  String get locationGym;

  /// No description provided for @locationHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get locationHome;

  /// No description provided for @locationBoth.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get locationBoth;

  /// No description provided for @onboardingEquipmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get onboardingEquipmentLabel;

  /// No description provided for @onboardingActivityLevelTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s your daily activity level?'**
  String get onboardingActivityLevelTitle;

  /// No description provided for @activitySedentaryLabel.
  ///
  /// In en, this message translates to:
  /// **'Sedentary'**
  String get activitySedentaryLabel;

  /// No description provided for @activitySedentarySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Desk job, little movement'**
  String get activitySedentarySubtitle;

  /// No description provided for @activityModeratelyActiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Moderately active'**
  String get activityModeratelyActiveLabel;

  /// No description provided for @activityModeratelyActiveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'~7,500 steps/day'**
  String get activityModeratelyActiveSubtitle;

  /// No description provided for @activityVeryActiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Very active'**
  String get activityVeryActiveLabel;

  /// No description provided for @activityVeryActiveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'10,000+ steps/day, physical job'**
  String get activityVeryActiveSubtitle;

  /// No description provided for @onboardingNutritionPrefTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s your nutrition preference?'**
  String get onboardingNutritionPrefTitle;

  /// No description provided for @nutritionStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get nutritionStandard;

  /// No description provided for @nutritionHighProtein.
  ///
  /// In en, this message translates to:
  /// **'High protein'**
  String get nutritionHighProtein;

  /// No description provided for @nutritionKeto.
  ///
  /// In en, this message translates to:
  /// **'Ketogenic'**
  String get nutritionKeto;

  /// No description provided for @nutritionVegetarian.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian'**
  String get nutritionVegetarian;

  /// No description provided for @nutritionVegan.
  ///
  /// In en, this message translates to:
  /// **'Vegan'**
  String get nutritionVegan;

  /// No description provided for @onboardingCalculatingLine1.
  ///
  /// In en, this message translates to:
  /// **'Working out your calorie needs…'**
  String get onboardingCalculatingLine1;

  /// No description provided for @onboardingCalculatingLine2.
  ///
  /// In en, this message translates to:
  /// **'Putting your weekly program together…'**
  String get onboardingCalculatingLine2;

  /// No description provided for @onboardingPlanReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'{name}, your plan is ready'**
  String onboardingPlanReadyTitle(String name);

  /// No description provided for @onboardingDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Athlete'**
  String get onboardingDefaultName;

  /// No description provided for @onboardingDailyCalories.
  ///
  /// In en, this message translates to:
  /// **'Daily calories'**
  String get onboardingDailyCalories;

  /// No description provided for @macroProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get macroProtein;

  /// No description provided for @macroCarbs.
  ///
  /// In en, this message translates to:
  /// **'Carbs'**
  String get macroCarbs;

  /// No description provided for @macroFat.
  ///
  /// In en, this message translates to:
  /// **'Fat'**
  String get macroFat;

  /// No description provided for @onboardingDaysPerWeekProgram.
  ///
  /// In en, this message translates to:
  /// **'{days} days a week'**
  String onboardingDaysPerWeekProgram(int days);

  /// No description provided for @onboardingPlanTagline.
  ///
  /// In en, this message translates to:
  /// **'Strength and body composition'**
  String get onboardingPlanTagline;

  /// No description provided for @onboardingStartMyPlan.
  ///
  /// In en, this message translates to:
  /// **'Start my plan'**
  String get onboardingStartMyPlan;

  /// No description provided for @homeGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get homeGreetingMorning;

  /// No description provided for @homeGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get homeGreetingAfternoon;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get homeGreetingEvening;

  /// No description provided for @homeDefaultAthleteName.
  ///
  /// In en, this message translates to:
  /// **'Athlete'**
  String get homeDefaultAthleteName;

  /// No description provided for @homeCaloriesLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String homeCaloriesLeft(int count);

  /// No description provided for @homeTodaysWorkoutLabel.
  ///
  /// In en, this message translates to:
  /// **'TODAY\'S WORKOUT'**
  String get homeTodaysWorkoutLabel;

  /// No description provided for @homeRestDayMessage.
  ///
  /// In en, this message translates to:
  /// **'Rest day. Recovery is part of the plan.'**
  String get homeRestDayMessage;

  /// No description provided for @homeNoWorkoutPlanned.
  ///
  /// In en, this message translates to:
  /// **'No workout planned yet.'**
  String get homeNoWorkoutPlanned;

  /// No description provided for @homeWorkoutSummary.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min · {count} exercises'**
  String homeWorkoutSummary(int minutes, int count);

  /// No description provided for @homeStartWorkout.
  ///
  /// In en, this message translates to:
  /// **'Start workout'**
  String get homeStartWorkout;

  /// No description provided for @homeWeightGoalLabel.
  ///
  /// In en, this message translates to:
  /// **'WEIGHT GOAL'**
  String get homeWeightGoalLabel;

  /// No description provided for @homeWeightRemaining.
  ///
  /// In en, this message translates to:
  /// **'{weight} to go'**
  String homeWeightRemaining(String weight);

  /// No description provided for @homeQuickActionAddMeal.
  ///
  /// In en, this message translates to:
  /// **'Add meal'**
  String get homeQuickActionAddMeal;

  /// No description provided for @homeQuickActionLogWeight.
  ///
  /// In en, this message translates to:
  /// **'Log weight'**
  String get homeQuickActionLogWeight;

  /// No description provided for @homeQuickActionViewProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get homeQuickActionViewProgress;

  /// No description provided for @genericError.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String genericError(String error);

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @weekdayMonday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get weekdayMonday;

  /// No description provided for @weekdayTuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get weekdayTuesday;

  /// No description provided for @weekdayWednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get weekdayWednesday;

  /// No description provided for @weekdayThursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get weekdayThursday;

  /// No description provided for @weekdayFriday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get weekdayFriday;

  /// No description provided for @weekdaySaturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get weekdaySaturday;

  /// No description provided for @weekdaySunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get weekdaySunday;

  /// No description provided for @workoutsScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get workoutsScreenTitle;

  /// No description provided for @workoutsAiUpdateTooltip.
  ///
  /// In en, this message translates to:
  /// **'New program with AI'**
  String get workoutsAiUpdateTooltip;

  /// No description provided for @workoutsAiUpdateFailedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'AI couldn\'t create the program: {error}'**
  String workoutsAiUpdateFailedSnackbar(String error);

  /// No description provided for @workoutsFailedToLoad.
  ///
  /// In en, this message translates to:
  /// **'Failed to load program: {error}'**
  String workoutsFailedToLoad(String error);

  /// No description provided for @workoutsOnboardingCta.
  ///
  /// In en, this message translates to:
  /// **'Finish setup to generate your weekly program.'**
  String get workoutsOnboardingCta;

  /// No description provided for @workoutsCreateMyPlan.
  ///
  /// In en, this message translates to:
  /// **'Create my plan'**
  String get workoutsCreateMyPlan;

  /// No description provided for @activeWorkoutNoExercises.
  ///
  /// In en, this message translates to:
  /// **'No exercises for this day.'**
  String get activeWorkoutNoExercises;

  /// No description provided for @activeWorkoutExerciseCounter.
  ///
  /// In en, this message translates to:
  /// **'Exercise {current} of {total}'**
  String activeWorkoutExerciseCounter(int current, int total);

  /// No description provided for @activeWorkoutSetCounter.
  ///
  /// In en, this message translates to:
  /// **'Set {current} of {total}'**
  String activeWorkoutSetCounter(int current, int total);

  /// No description provided for @activeWorkoutTarget.
  ///
  /// In en, this message translates to:
  /// **'Target: {weight} kg × {reps} reps'**
  String activeWorkoutTarget(String weight, String reps);

  /// No description provided for @activeWorkoutWeightLabel.
  ///
  /// In en, this message translates to:
  /// **'WEIGHT (KG)'**
  String get activeWorkoutWeightLabel;

  /// No description provided for @activeWorkoutRepsLabel.
  ///
  /// In en, this message translates to:
  /// **'REPS'**
  String get activeWorkoutRepsLabel;

  /// No description provided for @activeWorkoutSkipExercise.
  ///
  /// In en, this message translates to:
  /// **'Skip exercise'**
  String get activeWorkoutSkipExercise;

  /// No description provided for @activeWorkoutAddSet.
  ///
  /// In en, this message translates to:
  /// **'Add set'**
  String get activeWorkoutAddSet;

  /// No description provided for @activeWorkoutCompleteSet.
  ///
  /// In en, this message translates to:
  /// **'Complete set'**
  String get activeWorkoutCompleteSet;

  /// No description provided for @activeWorkoutEndTitle.
  ///
  /// In en, this message translates to:
  /// **'End workout?'**
  String get activeWorkoutEndTitle;

  /// No description provided for @activeWorkoutEndContent.
  ///
  /// In en, this message translates to:
  /// **'Your progress on this session will be lost.'**
  String get activeWorkoutEndContent;

  /// No description provided for @activeWorkoutEndConfirm.
  ///
  /// In en, this message translates to:
  /// **'End workout'**
  String get activeWorkoutEndConfirm;

  /// No description provided for @workoutDetailNotFound.
  ///
  /// In en, this message translates to:
  /// **'Workout not found'**
  String get workoutDetailNotFound;

  /// No description provided for @workoutDetailStartButton.
  ///
  /// In en, this message translates to:
  /// **'Start workout'**
  String get workoutDetailStartButton;

  /// No description provided for @workoutSummarySessionNotFound.
  ///
  /// In en, this message translates to:
  /// **'Session not found'**
  String get workoutSummarySessionNotFound;

  /// No description provided for @workoutSummaryComplete.
  ///
  /// In en, this message translates to:
  /// **'Workout complete'**
  String get workoutSummaryComplete;

  /// No description provided for @workoutSummaryDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get workoutSummaryDuration;

  /// No description provided for @workoutSummaryTotalVolume.
  ///
  /// In en, this message translates to:
  /// **'Total volume'**
  String get workoutSummaryTotalVolume;

  /// No description provided for @workoutSummarySetsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Sets completed'**
  String get workoutSummarySetsCompleted;

  /// No description provided for @workoutSummaryEstCalories.
  ///
  /// In en, this message translates to:
  /// **'Est. calories'**
  String get workoutSummaryEstCalories;

  /// No description provided for @workoutSummaryNewPr.
  ///
  /// In en, this message translates to:
  /// **'New PR: {weight} × {reps}'**
  String workoutSummaryNewPr(String weight, String reps);

  /// No description provided for @workoutSummaryEncouragement.
  ///
  /// In en, this message translates to:
  /// **'Good session. Every set you log makes next week\'s plan more accurate.'**
  String get workoutSummaryEncouragement;

  /// No description provided for @workoutSummaryFinish.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get workoutSummaryFinish;

  /// No description provided for @commonAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// No description provided for @nutritionToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get nutritionToday;

  /// No description provided for @nutritionCaloriesProgress.
  ///
  /// In en, this message translates to:
  /// **'{consumed} / {goal} kcal'**
  String nutritionCaloriesProgress(int consumed, int goal);

  /// No description provided for @mealTypeBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get mealTypeBreakfast;

  /// No description provided for @mealTypeLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get mealTypeLunch;

  /// No description provided for @mealTypeDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get mealTypeDinner;

  /// No description provided for @mealTypeSnack.
  ///
  /// In en, this message translates to:
  /// **'Snack'**
  String get mealTypeSnack;

  /// No description provided for @foodLoggerTitle.
  ///
  /// In en, this message translates to:
  /// **'Add to {mealType}'**
  String foodLoggerTitle(String mealType);

  /// No description provided for @foodLoggerSearchTab.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get foodLoggerSearchTab;

  /// No description provided for @foodLoggerQuickAddTab.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get foodLoggerQuickAddTab;

  /// No description provided for @foodLoggerSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for food or brand...'**
  String get foodLoggerSearchHint;

  /// No description provided for @barcodeScannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan barcode'**
  String get barcodeScannerTitle;

  /// No description provided for @barcodeScannerHint.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at a product barcode'**
  String get barcodeScannerHint;

  /// No description provided for @barcodeScannerNotFound.
  ///
  /// In en, this message translates to:
  /// **'No product found for that barcode.'**
  String get barcodeScannerNotFound;

  /// No description provided for @aiChatTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Coach'**
  String get aiChatTitle;

  /// No description provided for @aiChatInputHint.
  ///
  /// In en, this message translates to:
  /// **'Ask about training, food or recovery'**
  String get aiChatInputHint;

  /// No description provided for @aiChatEmptyState.
  ///
  /// In en, this message translates to:
  /// **'Ask me anything about training, nutrition, or recovery.'**
  String get aiChatEmptyState;

  /// No description provided for @aiChatRemainingToday.
  ///
  /// In en, this message translates to:
  /// **'{count} messages left today'**
  String aiChatRemainingToday(int count);

  /// No description provided for @aiChatLimitReached.
  ///
  /// In en, this message translates to:
  /// **'That\'s today\'s message limit. It resets tomorrow.'**
  String get aiChatLimitReached;

  /// No description provided for @healthConnectPrompt.
  ///
  /// In en, this message translates to:
  /// **'Connect {app} to see steps and calories burned'**
  String healthConnectPrompt(String app);

  /// No description provided for @healthStepsLabel.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get healthStepsLabel;

  /// No description provided for @healthCaloriesBurnedLabel.
  ///
  /// In en, this message translates to:
  /// **'Active kcal'**
  String get healthCaloriesBurnedLabel;

  /// No description provided for @achievementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievementsTitle;

  /// No description provided for @achievementsUnlockedCount.
  ///
  /// In en, this message translates to:
  /// **'{unlocked}/{total} unlocked'**
  String achievementsUnlockedCount(int unlocked, int total);

  /// No description provided for @achievementFirstWorkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'First Step'**
  String get achievementFirstWorkoutTitle;

  /// No description provided for @achievementFirstWorkoutDesc.
  ///
  /// In en, this message translates to:
  /// **'Complete your first workout'**
  String get achievementFirstWorkoutDesc;

  /// No description provided for @achievementWorkout5Title.
  ///
  /// In en, this message translates to:
  /// **'Getting Started'**
  String get achievementWorkout5Title;

  /// No description provided for @achievementWorkout5Desc.
  ///
  /// In en, this message translates to:
  /// **'Complete 5 workouts'**
  String get achievementWorkout5Desc;

  /// No description provided for @achievementWorkout25Title.
  ///
  /// In en, this message translates to:
  /// **'Committed'**
  String get achievementWorkout25Title;

  /// No description provided for @achievementWorkout25Desc.
  ///
  /// In en, this message translates to:
  /// **'Complete 25 workouts'**
  String get achievementWorkout25Desc;

  /// No description provided for @achievementWorkout100Title.
  ///
  /// In en, this message translates to:
  /// **'Century Club'**
  String get achievementWorkout100Title;

  /// No description provided for @achievementWorkout100Desc.
  ///
  /// In en, this message translates to:
  /// **'Complete 100 workouts'**
  String get achievementWorkout100Desc;

  /// No description provided for @achievementFirstPrTitle.
  ///
  /// In en, this message translates to:
  /// **'New Record'**
  String get achievementFirstPrTitle;

  /// No description provided for @achievementFirstPrDesc.
  ///
  /// In en, this message translates to:
  /// **'Hit your first personal record'**
  String get achievementFirstPrDesc;

  /// No description provided for @achievementStreak3Title.
  ///
  /// In en, this message translates to:
  /// **'On a Roll'**
  String get achievementStreak3Title;

  /// No description provided for @achievementStreak3Desc.
  ///
  /// In en, this message translates to:
  /// **'3-day workout streak'**
  String get achievementStreak3Desc;

  /// No description provided for @achievementStreak7Title.
  ///
  /// In en, this message translates to:
  /// **'One Week Strong'**
  String get achievementStreak7Title;

  /// No description provided for @achievementStreak7Desc.
  ///
  /// In en, this message translates to:
  /// **'7-day workout streak'**
  String get achievementStreak7Desc;

  /// No description provided for @achievementStreak30Title.
  ///
  /// In en, this message translates to:
  /// **'Unstoppable'**
  String get achievementStreak30Title;

  /// No description provided for @achievementStreak30Desc.
  ///
  /// In en, this message translates to:
  /// **'30-day workout streak'**
  String get achievementStreak30Desc;

  /// No description provided for @achievementWeightLogged5Title.
  ///
  /// In en, this message translates to:
  /// **'Tracking It'**
  String get achievementWeightLogged5Title;

  /// No description provided for @achievementWeightLogged5Desc.
  ///
  /// In en, this message translates to:
  /// **'Log your weight 5 times'**
  String get achievementWeightLogged5Desc;

  /// No description provided for @achievementWeightLogged30Title.
  ///
  /// In en, this message translates to:
  /// **'Data Driven'**
  String get achievementWeightLogged30Title;

  /// No description provided for @achievementWeightLogged30Desc.
  ///
  /// In en, this message translates to:
  /// **'Log your weight 30 times'**
  String get achievementWeightLogged30Desc;

  /// No description provided for @waterCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get waterCardTitle;

  /// No description provided for @waterCardAmount.
  ///
  /// In en, this message translates to:
  /// **'{consumed}/{goal} ml'**
  String waterCardAmount(int consumed, int goal);

  /// No description provided for @foodLoggerNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get foodLoggerNoResultsTitle;

  /// No description provided for @foodLoggerNoResultsMessage.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term.'**
  String get foodLoggerNoResultsMessage;

  /// No description provided for @foodLoggerNutritionSummary.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal / 100g • P:{protein}g C:{carbs}g F:{fat}g'**
  String foodLoggerNutritionSummary(
      String kcal, String protein, String carbs, String fat);

  /// No description provided for @foodLoggerQuantitySummary.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal — P: {protein}g, C: {carbs}g, F: {fat}g'**
  String foodLoggerQuantitySummary(
      String kcal, String protein, String carbs, String fat);

  /// No description provided for @foodLoggerAiHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 3 eggs, 100g rice, a handful of almonds'**
  String get foodLoggerAiHint;

  /// No description provided for @foodLoggerAiFillButton.
  ///
  /// In en, this message translates to:
  /// **'Fill with AI'**
  String get foodLoggerAiFillButton;

  /// No description provided for @foodLoggerAiParsing.
  ///
  /// In en, this message translates to:
  /// **'Parsing...'**
  String get foodLoggerAiParsing;

  /// No description provided for @foodLoggerOrManualEntry.
  ///
  /// In en, this message translates to:
  /// **'or enter manually'**
  String get foodLoggerOrManualEntry;

  /// No description provided for @foodLoggerAiParseFailedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'AI couldn\'t parse the meal: {error}'**
  String foodLoggerAiParseFailedSnackbar(String error);

  /// No description provided for @quickAddCaloriesLabel.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get quickAddCaloriesLabel;

  /// No description provided for @quickAddProteinLabel.
  ///
  /// In en, this message translates to:
  /// **'Protein (g)'**
  String get quickAddProteinLabel;

  /// No description provided for @quickAddCarbsLabel.
  ///
  /// In en, this message translates to:
  /// **'Carbs (g)'**
  String get quickAddCarbsLabel;

  /// No description provided for @quickAddFatLabel.
  ///
  /// In en, this message translates to:
  /// **'Fat (g)'**
  String get quickAddFatLabel;

  /// No description provided for @quickAddEntryDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get quickAddEntryDefaultName;

  /// No description provided for @progressScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressScreenTitle;

  /// No description provided for @progressTabWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get progressTabWeight;

  /// No description provided for @progressTabStrength.
  ///
  /// In en, this message translates to:
  /// **'Strength'**
  String get progressTabStrength;

  /// No description provided for @progressTabConsistency.
  ///
  /// In en, this message translates to:
  /// **'Consistency'**
  String get progressTabConsistency;

  /// No description provided for @progressTabMeasurements.
  ///
  /// In en, this message translates to:
  /// **'Measurements'**
  String get progressTabMeasurements;

  /// No description provided for @progressWeightChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get progressWeightChartTitle;

  /// No description provided for @progressStrengthEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No strength data yet'**
  String get progressStrengthEmptyTitle;

  /// No description provided for @progressStrengthEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Finish a workout to start tracking your estimated 1RM.'**
  String get progressStrengthEmptyMessage;

  /// No description provided for @progressStrengthChartTitle.
  ///
  /// In en, this message translates to:
  /// **'{exercise}'**
  String progressStrengthChartTitle(String exercise);

  /// No description provided for @progressCurrentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get progressCurrentStreak;

  /// No description provided for @progressLongestStreak.
  ///
  /// In en, this message translates to:
  /// **'Longest streak'**
  String get progressLongestStreak;

  /// No description provided for @progressConsistencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Consistency'**
  String get progressConsistencyLabel;

  /// No description provided for @measurementWaist.
  ///
  /// In en, this message translates to:
  /// **'Waist'**
  String get measurementWaist;

  /// No description provided for @measurementNeck.
  ///
  /// In en, this message translates to:
  /// **'Neck'**
  String get measurementNeck;

  /// No description provided for @measurementHip.
  ///
  /// In en, this message translates to:
  /// **'Hip'**
  String get measurementHip;

  /// No description provided for @measurementChest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get measurementChest;

  /// No description provided for @measurementBiceps.
  ///
  /// In en, this message translates to:
  /// **'Biceps'**
  String get measurementBiceps;

  /// No description provided for @measurementThigh.
  ///
  /// In en, this message translates to:
  /// **'Thigh'**
  String get measurementThigh;

  /// No description provided for @measurementsBodyFatHint.
  ///
  /// In en, this message translates to:
  /// **'Add your waist and neck measurements to see your body fat percentage.'**
  String get measurementsBodyFatHint;

  /// No description provided for @measurementsBodyFatLabel.
  ///
  /// In en, this message translates to:
  /// **'Body fat · {category}'**
  String measurementsBodyFatLabel(String category);

  /// No description provided for @bodyFatCategoryEssential.
  ///
  /// In en, this message translates to:
  /// **'Essential fat'**
  String get bodyFatCategoryEssential;

  /// No description provided for @bodyFatCategoryAthletic.
  ///
  /// In en, this message translates to:
  /// **'Athletic'**
  String get bodyFatCategoryAthletic;

  /// No description provided for @bodyFatCategoryFitness.
  ///
  /// In en, this message translates to:
  /// **'Fitness'**
  String get bodyFatCategoryFitness;

  /// No description provided for @bodyFatCategoryAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get bodyFatCategoryAverage;

  /// No description provided for @bodyFatCategoryHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get bodyFatCategoryHigh;

  /// No description provided for @measurementsAddButton.
  ///
  /// In en, this message translates to:
  /// **'Add measurement'**
  String get measurementsAddButton;

  /// No description provided for @measurementsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No measurements yet'**
  String get measurementsEmptyTitle;

  /// No description provided for @measurementsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add your first measurement to start tracking.'**
  String get measurementsEmptyMessage;

  /// No description provided for @measurementsChartTitle.
  ///
  /// In en, this message translates to:
  /// **'{measurement} (cm)'**
  String measurementsChartTitle(String measurement);

  /// No description provided for @measurementsSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Add measurement'**
  String get measurementsSheetTitle;

  /// No description provided for @measurementsFieldHint.
  ///
  /// In en, this message translates to:
  /// **'{measurement} (cm)'**
  String measurementsFieldHint(String measurement);

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @profileScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileScreenTitle;

  /// No description provided for @profileLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load profile: {error}'**
  String profileLoadError(String error);

  /// No description provided for @profileEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No profile yet'**
  String get profileEmptyTitle;

  /// No description provided for @profileEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Finish setup to build your profile.'**
  String get profileEmptyMessage;

  /// No description provided for @bioAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get bioAge;

  /// No description provided for @bioHeight.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get bioHeight;

  /// No description provided for @bioWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get bioWeight;

  /// No description provided for @bioLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get bioLevel;

  /// No description provided for @profileGoalsTile.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get profileGoalsTile;

  /// No description provided for @profileSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get profileSignOut;

  /// No description provided for @goalsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No goals set'**
  String get goalsEmptyTitle;

  /// No description provided for @goalsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Finish setup to set your goals.'**
  String get goalsEmptyMessage;

  /// No description provided for @goalsCurrentLabel.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get goalsCurrentLabel;

  /// No description provided for @goalsTargetLabel.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get goalsTargetLabel;

  /// No description provided for @goalsRemainingLabel.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get goalsRemainingLabel;

  /// No description provided for @goalsWeeklyWorkoutLabel.
  ///
  /// In en, this message translates to:
  /// **'WEEKLY WORKOUTS'**
  String get goalsWeeklyWorkoutLabel;

  /// No description provided for @goalsDailyCalorieLabel.
  ///
  /// In en, this message translates to:
  /// **'DAILY CALORIES'**
  String get goalsDailyCalorieLabel;

  /// No description provided for @goalsProteinLabel.
  ///
  /// In en, this message translates to:
  /// **'DAILY PROTEIN'**
  String get goalsProteinLabel;

  /// No description provided for @settingsWorkoutSection.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get settingsWorkoutSection;

  /// No description provided for @settingsDefaultRestTime.
  ///
  /// In en, this message translates to:
  /// **'Default rest time'**
  String get settingsDefaultRestTime;

  /// No description provided for @settingsAutoStartNextSet.
  ///
  /// In en, this message translates to:
  /// **'Auto-start next set'**
  String get settingsAutoStartNextSet;

  /// No description provided for @settingsWeightUnit.
  ///
  /// In en, this message translates to:
  /// **'Weight unit'**
  String get settingsWeightUnit;

  /// No description provided for @settingsDistanceUnit.
  ///
  /// In en, this message translates to:
  /// **'Distance unit'**
  String get settingsDistanceUnit;

  /// No description provided for @settingsSound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get settingsSound;

  /// No description provided for @settingsHaptics.
  ///
  /// In en, this message translates to:
  /// **'Haptics'**
  String get settingsHaptics;

  /// No description provided for @settingsCountdownBeep.
  ///
  /// In en, this message translates to:
  /// **'Countdown beep (3-2-1)'**
  String get settingsCountdownBeep;

  /// No description provided for @settingsNutritionSection.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get settingsNutritionSection;

  /// No description provided for @settingsAutoCalculateTargets.
  ///
  /// In en, this message translates to:
  /// **'Auto-calculate targets (TDEE)'**
  String get settingsAutoCalculateTargets;

  /// No description provided for @settingsFoodDatabase.
  ///
  /// In en, this message translates to:
  /// **'Food database'**
  String get settingsFoodDatabase;

  /// No description provided for @settingsFoodDbGlobal.
  ///
  /// In en, this message translates to:
  /// **'Global (All)'**
  String get settingsFoodDbGlobal;

  /// No description provided for @settingsFoodDbTurkey.
  ///
  /// In en, this message translates to:
  /// **'Turkey'**
  String get settingsFoodDbTurkey;

  /// No description provided for @settingsFoodDbGermany.
  ///
  /// In en, this message translates to:
  /// **'Germany'**
  String get settingsFoodDbGermany;

  /// No description provided for @settingsFoodDbUK.
  ///
  /// In en, this message translates to:
  /// **'United Kingdom'**
  String get settingsFoodDbUK;

  /// No description provided for @settingsFoodDbUS.
  ///
  /// In en, this message translates to:
  /// **'United States'**
  String get settingsFoodDbUS;

  /// No description provided for @settingsFoodDbFrance.
  ///
  /// In en, this message translates to:
  /// **'France'**
  String get settingsFoodDbFrance;

  /// No description provided for @settingsManualMacroEditing.
  ///
  /// In en, this message translates to:
  /// **'Manual macro editing: Calories {calories} · Protein {protein}g · Carbs {carbs}g · Fat {fat}g'**
  String settingsManualMacroEditing(
      String calories, String protein, String carbs, String fat);

  /// No description provided for @settingsNotificationsSection.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotificationsSection;

  /// No description provided for @settingsEnableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get settingsEnableNotifications;

  /// No description provided for @settingsAppearanceSection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsAppearanceSection;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsAccountSection.
  ///
  /// In en, this message translates to:
  /// **'Account & support'**
  String get settingsAccountSection;

  /// No description provided for @muscleGroupChest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get muscleGroupChest;

  /// No description provided for @muscleGroupBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get muscleGroupBack;

  /// No description provided for @muscleGroupShoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders'**
  String get muscleGroupShoulders;

  /// No description provided for @muscleGroupBiceps.
  ///
  /// In en, this message translates to:
  /// **'Biceps'**
  String get muscleGroupBiceps;

  /// No description provided for @muscleGroupTriceps.
  ///
  /// In en, this message translates to:
  /// **'Triceps'**
  String get muscleGroupTriceps;

  /// No description provided for @muscleGroupLegs.
  ///
  /// In en, this message translates to:
  /// **'Legs'**
  String get muscleGroupLegs;

  /// No description provided for @muscleGroupGlutes.
  ///
  /// In en, this message translates to:
  /// **'Glutes'**
  String get muscleGroupGlutes;

  /// No description provided for @muscleGroupCore.
  ///
  /// In en, this message translates to:
  /// **'Core'**
  String get muscleGroupCore;

  /// No description provided for @muscleGroupCardio.
  ///
  /// In en, this message translates to:
  /// **'Cardio'**
  String get muscleGroupCardio;

  /// No description provided for @muscleGroupFullBody.
  ///
  /// In en, this message translates to:
  /// **'Full body'**
  String get muscleGroupFullBody;

  /// No description provided for @settingsSubscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get settingsSubscription;

  /// No description provided for @paywallTitle.
  ///
  /// In en, this message translates to:
  /// **'GainStack Premium'**
  String get paywallTitle;

  /// No description provided for @paywallSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log meals from a photo, and let AI plan your training and your food.'**
  String get paywallSubtitle;

  /// No description provided for @paywallFeatureNoAds.
  ///
  /// In en, this message translates to:
  /// **'No ads'**
  String get paywallFeatureNoAds;

  /// No description provided for @paywallFeatureAiWorkouts.
  ///
  /// In en, this message translates to:
  /// **'AI-built workout and meal plans'**
  String get paywallFeatureAiWorkouts;

  /// No description provided for @paywallFeatureAiMeals.
  ///
  /// In en, this message translates to:
  /// **'Log meals by typing them out'**
  String get paywallFeatureAiMeals;

  /// No description provided for @paywallSubscribeButton.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get paywallSubscribeButton;

  /// No description provided for @paywallRestoreButton.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get paywallRestoreButton;

  /// No description provided for @paywallUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions aren\'t available yet.'**
  String get paywallUnavailable;

  /// No description provided for @paywallAlreadySubscribed.
  ///
  /// In en, this message translates to:
  /// **'You\'re on Premium. Thanks for the support.'**
  String get paywallAlreadySubscribed;

  /// No description provided for @paywallPurchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Purchase couldn\'t be completed. Please try again.'**
  String get paywallPurchaseFailed;

  /// No description provided for @paywallRestoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Purchases restored.'**
  String get paywallRestoreSuccess;

  /// No description provided for @paywallRestoreNone.
  ///
  /// In en, this message translates to:
  /// **'No previous purchases found for this account.'**
  String get paywallRestoreNone;

  /// No description provided for @settingsSendFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get settingsSendFeedback;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get settingsDeleteAccount;

  /// No description provided for @settingsDeleteAccountConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get settingsDeleteAccountConfirmTitle;

  /// No description provided for @settingsDeleteAccountConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account and all your data — workouts, nutrition logs, progress, everything. This cannot be undone.'**
  String get settingsDeleteAccountConfirmMessage;

  /// No description provided for @settingsDeleteAccountConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get settingsDeleteAccountConfirmButton;

  /// No description provided for @settingsDeleteAccountFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete your account. Please try again.'**
  String get settingsDeleteAccountFailed;

  /// No description provided for @settingsSecondsFormat.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String settingsSecondsFormat(int seconds);

  /// No description provided for @mealCardNoItems.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged yet'**
  String get mealCardNoItems;

  /// No description provided for @mealCardAddFood.
  ///
  /// In en, this message translates to:
  /// **'Add food'**
  String get mealCardAddFood;

  /// No description provided for @workoutCardSummary.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min · {count} exercises'**
  String workoutCardSummary(int minutes, int count);

  /// No description provided for @exerciseCardSetsReps.
  ///
  /// In en, this message translates to:
  /// **'{sets} × {reps}'**
  String exerciseCardSetsReps(int sets, int reps);

  /// No description provided for @exerciseCardLastBest.
  ///
  /// In en, this message translates to:
  /// **'Last: {value}'**
  String exerciseCardLastBest(String value);

  /// No description provided for @restTimerLabel.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get restTimerLabel;

  /// No description provided for @restTimerSubtract.
  ///
  /// In en, this message translates to:
  /// **'-15s'**
  String get restTimerSubtract;

  /// No description provided for @restTimerSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip rest'**
  String get restTimerSkip;

  /// No description provided for @restTimerAdd.
  ///
  /// In en, this message translates to:
  /// **'+30s'**
  String get restTimerAdd;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Training, food and progress in one place.'**
  String get splashTagline;

  /// No description provided for @lineChartNoData.
  ///
  /// In en, this message translates to:
  /// **'No data yet'**
  String get lineChartNoData;

  /// No description provided for @weightLogButton.
  ///
  /// In en, this message translates to:
  /// **'Log weight'**
  String get weightLogButton;

  /// No description provided for @weightFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weightFieldHint;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get navWorkouts;

  /// No description provided for @navNutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get navNutrition;

  /// No description provided for @navProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get navProgress;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @weekdayInitials.
  ///
  /// In en, this message translates to:
  /// **'M,T,W,T,F,S,S'**
  String get weekdayInitials;

  /// No description provided for @streakLabel.
  ///
  /// In en, this message translates to:
  /// **'day streak'**
  String get streakLabel;

  /// No description provided for @authErrorInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Email or password is incorrect.'**
  String get authErrorInvalidCredentials;

  /// No description provided for @authErrorEmailNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirm your email first. Check your inbox.'**
  String get authErrorEmailNotConfirmed;

  /// No description provided for @authErrorUserExists.
  ///
  /// In en, this message translates to:
  /// **'There\'s already an account with this email. Try signing in.'**
  String get authErrorUserExists;

  /// No description provided for @authErrorWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'That password is too weak. Use at least 6 characters.'**
  String get authErrorWeakPassword;

  /// No description provided for @authErrorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'That email address doesn\'t look right.'**
  String get authErrorInvalidEmail;

  /// No description provided for @authErrorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait a minute and try again.'**
  String get authErrorRateLimited;

  /// No description provided for @authErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No connection. Check your internet and try again.'**
  String get authErrorNetwork;

  /// No description provided for @authErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t sign you in. Please try again.'**
  String get authErrorGeneric;

  /// No description provided for @authErrorMissingFields.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and password.'**
  String get authErrorMissingFields;

  /// No description provided for @authConfirmEmailSent.
  ///
  /// In en, this message translates to:
  /// **'We sent a confirmation link to your email. Open it to finish signing up.'**
  String get authConfirmEmailSent;

  /// No description provided for @notifWorkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s workout is waiting'**
  String get notifWorkoutTitle;

  /// No description provided for @notifWorkoutBody.
  ///
  /// In en, this message translates to:
  /// **'No workout logged yet today. Got 20 minutes?'**
  String get notifWorkoutBody;

  /// No description provided for @notifMealTitle.
  ///
  /// In en, this message translates to:
  /// **'Log your meal'**
  String get notifMealTitle;

  /// No description provided for @notifLunchBody.
  ///
  /// In en, this message translates to:
  /// **'Lunch time. Add what you ate while you remember it.'**
  String get notifLunchBody;

  /// No description provided for @notifDinnerBody.
  ///
  /// In en, this message translates to:
  /// **'Dinner time. Add what you ate while you remember it.'**
  String get notifDinnerBody;

  /// No description provided for @dayFullBodyA.
  ///
  /// In en, this message translates to:
  /// **'Full Body A'**
  String get dayFullBodyA;

  /// No description provided for @dayFullBodyB.
  ///
  /// In en, this message translates to:
  /// **'Full Body B'**
  String get dayFullBodyB;

  /// No description provided for @dayFullBodyC.
  ///
  /// In en, this message translates to:
  /// **'Full Body C'**
  String get dayFullBodyC;

  /// No description provided for @dayFullBody.
  ///
  /// In en, this message translates to:
  /// **'Full Body'**
  String get dayFullBody;

  /// No description provided for @dayUpperBodyPower.
  ///
  /// In en, this message translates to:
  /// **'Upper Body · Strength'**
  String get dayUpperBodyPower;

  /// No description provided for @dayUpperBodyHypertrophy.
  ///
  /// In en, this message translates to:
  /// **'Upper Body · Volume'**
  String get dayUpperBodyHypertrophy;

  /// No description provided for @dayUpperBody.
  ///
  /// In en, this message translates to:
  /// **'Upper Body'**
  String get dayUpperBody;

  /// No description provided for @dayLowerBodyFocus.
  ///
  /// In en, this message translates to:
  /// **'Lower Body · Strength'**
  String get dayLowerBodyFocus;

  /// No description provided for @dayLowerBody.
  ///
  /// In en, this message translates to:
  /// **'Lower Body'**
  String get dayLowerBody;

  /// No description provided for @dayPush.
  ///
  /// In en, this message translates to:
  /// **'Push'**
  String get dayPush;

  /// No description provided for @dayPull.
  ///
  /// In en, this message translates to:
  /// **'Pull'**
  String get dayPull;

  /// No description provided for @dayLegsCore.
  ///
  /// In en, this message translates to:
  /// **'Legs & Core'**
  String get dayLegsCore;

  /// No description provided for @dayActiveRecovery.
  ///
  /// In en, this message translates to:
  /// **'Active recovery'**
  String get dayActiveRecovery;

  /// No description provided for @dayRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get dayRest;

  /// No description provided for @programFullBody.
  ///
  /// In en, this message translates to:
  /// **'Full Body Program'**
  String get programFullBody;

  /// No description provided for @programUpperLower.
  ///
  /// In en, this message translates to:
  /// **'Upper/Lower Split'**
  String get programUpperLower;

  /// No description provided for @exBenchPress.
  ///
  /// In en, this message translates to:
  /// **'Bench Press'**
  String get exBenchPress;

  /// No description provided for @exInclineDumbbellPress.
  ///
  /// In en, this message translates to:
  /// **'Incline Dumbbell Press'**
  String get exInclineDumbbellPress;

  /// No description provided for @exOverheadPress.
  ///
  /// In en, this message translates to:
  /// **'Overhead Press'**
  String get exOverheadPress;

  /// No description provided for @exTricepsPushdown.
  ///
  /// In en, this message translates to:
  /// **'Triceps Pushdown'**
  String get exTricepsPushdown;

  /// No description provided for @exLateralRaise.
  ///
  /// In en, this message translates to:
  /// **'Lateral Raise'**
  String get exLateralRaise;

  /// No description provided for @exDeadlift.
  ///
  /// In en, this message translates to:
  /// **'Deadlift'**
  String get exDeadlift;

  /// No description provided for @exPullUp.
  ///
  /// In en, this message translates to:
  /// **'Pull-Up'**
  String get exPullUp;

  /// No description provided for @exBarbellRow.
  ///
  /// In en, this message translates to:
  /// **'Barbell Row'**
  String get exBarbellRow;

  /// No description provided for @exFacePull.
  ///
  /// In en, this message translates to:
  /// **'Face Pull'**
  String get exFacePull;

  /// No description provided for @exBicepCurl.
  ///
  /// In en, this message translates to:
  /// **'Biceps Curl'**
  String get exBicepCurl;

  /// No description provided for @exBackSquat.
  ///
  /// In en, this message translates to:
  /// **'Back Squat'**
  String get exBackSquat;

  /// No description provided for @exRomanianDeadlift.
  ///
  /// In en, this message translates to:
  /// **'Romanian Deadlift'**
  String get exRomanianDeadlift;

  /// No description provided for @exLegPress.
  ///
  /// In en, this message translates to:
  /// **'Leg Press'**
  String get exLegPress;

  /// No description provided for @exWalkingLunge.
  ///
  /// In en, this message translates to:
  /// **'Walking Lunge'**
  String get exWalkingLunge;

  /// No description provided for @exPlank.
  ///
  /// In en, this message translates to:
  /// **'Plank'**
  String get exPlank;

  /// No description provided for @exGobletSquat.
  ///
  /// In en, this message translates to:
  /// **'Goblet Squat'**
  String get exGobletSquat;

  /// No description provided for @exPushUp.
  ///
  /// In en, this message translates to:
  /// **'Push-Up'**
  String get exPushUp;

  /// No description provided for @exDumbbellRow.
  ///
  /// In en, this message translates to:
  /// **'Dumbbell Row'**
  String get exDumbbellRow;

  /// No description provided for @activeWorkoutLastTime.
  ///
  /// In en, this message translates to:
  /// **'Last time: {value}'**
  String activeWorkoutLastTime(String value);

  /// No description provided for @activeWorkoutSetHeader.
  ///
  /// In en, this message translates to:
  /// **'SET'**
  String get activeWorkoutSetHeader;

  /// No description provided for @activeWorkoutPreviousHeader.
  ///
  /// In en, this message translates to:
  /// **'PREVIOUS'**
  String get activeWorkoutPreviousHeader;

  /// No description provided for @activeWorkoutExercisesHeader.
  ///
  /// In en, this message translates to:
  /// **'EXERCISES'**
  String get activeWorkoutExercisesHeader;

  /// No description provided for @activeWorkoutCurrentSet.
  ///
  /// In en, this message translates to:
  /// **'Set {number}'**
  String activeWorkoutCurrentSet(int number);

  /// No description provided for @activeWorkoutRestNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {label}'**
  String activeWorkoutRestNext(String label);

  /// No description provided for @activeWorkoutFinishContent.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Your 1 completed set will be saved.} other{Your {count} completed sets will be saved.}}'**
  String activeWorkoutFinishContent(int count);

  /// No description provided for @activeWorkoutFinishSave.
  ///
  /// In en, this message translates to:
  /// **'Finish and save'**
  String get activeWorkoutFinishSave;

  /// No description provided for @activeWorkoutDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard workout'**
  String get activeWorkoutDiscard;

  /// No description provided for @activeWorkoutKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get activeWorkoutKeepGoing;

  /// No description provided for @activeWorkoutFinishNow.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get activeWorkoutFinishNow;

  /// No description provided for @activeWorkoutSetsDone.
  ///
  /// In en, this message translates to:
  /// **'{done}/{total} sets'**
  String activeWorkoutSetsDone(int done, int total);

  /// No description provided for @workoutSummaryExerciseLine.
  ///
  /// In en, this message translates to:
  /// **'{sets, plural, =1{1 set} other{{sets} sets}} · best {best}'**
  String workoutSummaryExerciseLine(int sets, String best);

  /// No description provided for @workoutDetailMuscles.
  ///
  /// In en, this message translates to:
  /// **'Muscles'**
  String get workoutDetailMuscles;

  /// No description provided for @workoutDetailRest.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s rest'**
  String workoutDetailRest(int seconds);

  /// No description provided for @equipmentBarbell.
  ///
  /// In en, this message translates to:
  /// **'Barbell'**
  String get equipmentBarbell;

  /// No description provided for @equipmentDumbbell.
  ///
  /// In en, this message translates to:
  /// **'Dumbbells'**
  String get equipmentDumbbell;

  /// No description provided for @equipmentBench.
  ///
  /// In en, this message translates to:
  /// **'Bench'**
  String get equipmentBench;

  /// No description provided for @equipmentCable.
  ///
  /// In en, this message translates to:
  /// **'Cable'**
  String get equipmentCable;

  /// No description provided for @equipmentMachine.
  ///
  /// In en, this message translates to:
  /// **'Machines'**
  String get equipmentMachine;

  /// No description provided for @equipmentResistanceBand.
  ///
  /// In en, this message translates to:
  /// **'Resistance band'**
  String get equipmentResistanceBand;

  /// No description provided for @equipmentBodyweight.
  ///
  /// In en, this message translates to:
  /// **'Bodyweight'**
  String get equipmentBodyweight;

  /// No description provided for @equipmentKettlebell.
  ///
  /// In en, this message translates to:
  /// **'Kettlebell'**
  String get equipmentKettlebell;

  /// No description provided for @aiChatSuggestion1.
  ///
  /// In en, this message translates to:
  /// **'How much protein do I need a day?'**
  String get aiChatSuggestion1;

  /// No description provided for @aiChatSuggestion2.
  ///
  /// In en, this message translates to:
  /// **'What should I eat before training?'**
  String get aiChatSuggestion2;

  /// No description provided for @aiChatSuggestion3.
  ///
  /// In en, this message translates to:
  /// **'My bench press has stalled. What should I change?'**
  String get aiChatSuggestion3;

  /// No description provided for @paywallAutoRenewNote.
  ///
  /// In en, this message translates to:
  /// **'Renews automatically until cancelled. You can cancel anytime in your {store} settings.'**
  String paywallAutoRenewNote(String store);

  /// No description provided for @paywallTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get paywallTerms;

  /// No description provided for @progressionIncreaseWeight.
  ///
  /// In en, this message translates to:
  /// **'+{weight} today. You hit every rep last time'**
  String progressionIncreaseWeight(String weight);

  /// No description provided for @progressionIncreaseReps.
  ///
  /// In en, this message translates to:
  /// **'+{reps} reps today. Every set was clean last time'**
  String progressionIncreaseReps(int reps);

  /// No description provided for @progressionRepeat.
  ///
  /// In en, this message translates to:
  /// **'Same weight. Hit every target rep to move up'**
  String get progressionRepeat;

  /// No description provided for @progressionDeload.
  ///
  /// In en, this message translates to:
  /// **'Lighter day: {weight}. No progress in 3 sessions, build back up'**
  String progressionDeload(String weight);

  /// No description provided for @fuelHeavyDay.
  ///
  /// In en, this message translates to:
  /// **'{workout}: +{carbs} g carbs (+{kcal} kcal)'**
  String fuelHeavyDay(String workout, int carbs, int kcal);

  /// No description provided for @fuelTrainingDay.
  ///
  /// In en, this message translates to:
  /// **'Training day: +{carbs} g carbs (+{kcal} kcal)'**
  String fuelTrainingDay(int carbs, int kcal);

  /// No description provided for @fuelRestDay.
  ///
  /// In en, this message translates to:
  /// **'Rest day: −{carbs} g carbs (−{kcal} kcal)'**
  String fuelRestDay(int carbs, int kcal);

  /// No description provided for @fuelExplainer.
  ///
  /// In en, this message translates to:
  /// **'Today\'s targets follow your training. Your weekly total stays the same.'**
  String get fuelExplainer;

  /// No description provided for @fuelPostWorkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'After your workout'**
  String get fuelPostWorkoutTitle;

  /// No description provided for @fuelPostWorkoutProtein.
  ///
  /// In en, this message translates to:
  /// **'{grams} g protein left today. A solid recovery meal gets you there.'**
  String fuelPostWorkoutProtein(int grams);

  /// No description provided for @fuelPostWorkoutDone.
  ///
  /// In en, this message translates to:
  /// **'Protein target hit. Recovery is on track.'**
  String get fuelPostWorkoutDone;

  /// No description provided for @fuelAddMeal.
  ///
  /// In en, this message translates to:
  /// **'Log a meal'**
  String get fuelAddMeal;

  /// No description provided for @portionServing.
  ///
  /// In en, this message translates to:
  /// **'Serving'**
  String get portionServing;

  /// No description provided for @portionBowl.
  ///
  /// In en, this message translates to:
  /// **'Bowl'**
  String get portionBowl;

  /// No description provided for @portionLadle.
  ///
  /// In en, this message translates to:
  /// **'Ladle'**
  String get portionLadle;

  /// No description provided for @portionSlice.
  ///
  /// In en, this message translates to:
  /// **'Slice'**
  String get portionSlice;

  /// No description provided for @portionPiece.
  ///
  /// In en, this message translates to:
  /// **'Piece'**
  String get portionPiece;

  /// No description provided for @portionGlass.
  ///
  /// In en, this message translates to:
  /// **'Glass'**
  String get portionGlass;

  /// No description provided for @portionTbsp.
  ///
  /// In en, this message translates to:
  /// **'Tbsp'**
  String get portionTbsp;

  /// No description provided for @portionHandful.
  ///
  /// In en, this message translates to:
  /// **'Handful'**
  String get portionHandful;

  /// No description provided for @portionSkewer.
  ///
  /// In en, this message translates to:
  /// **'Skewer'**
  String get portionSkewer;

  /// No description provided for @portionWrap.
  ///
  /// In en, this message translates to:
  /// **'Wrap'**
  String get portionWrap;

  /// No description provided for @photoLogButton.
  ///
  /// In en, this message translates to:
  /// **'Snap your plate'**
  String get photoLogButton;

  /// No description provided for @photoLogHint.
  ///
  /// In en, this message translates to:
  /// **'AI recognises the dishes and estimates portions.'**
  String get photoLogHint;

  /// No description provided for @photoSourceCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get photoSourceCamera;

  /// No description provided for @photoSourceGallery.
  ///
  /// In en, this message translates to:
  /// **'Photo library'**
  String get photoSourceGallery;

  /// No description provided for @photoAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Reading your plate…'**
  String get photoAnalyzing;

  /// No description provided for @photoNoFood.
  ///
  /// In en, this message translates to:
  /// **'No food found in that photo.'**
  String get photoNoFood;

  /// No description provided for @mealReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Check before adding'**
  String get mealReviewTitle;

  /// No description provided for @mealReviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'These are AI estimates. Remove anything that\'s wrong.'**
  String get mealReviewSubtitle;

  /// No description provided for @mealReviewAdd.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Add 1 item} other{Add {count} items}}'**
  String mealReviewAdd(int count);

  /// No description provided for @checkinTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly check-in'**
  String get checkinTitle;

  /// No description provided for @checkinTraining.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get checkinTraining;

  /// No description provided for @checkinSessions.
  ///
  /// In en, this message translates to:
  /// **'{done} of {target} workouts'**
  String checkinSessions(int done, int target);

  /// No description provided for @checkinVolumeChange.
  ///
  /// In en, this message translates to:
  /// **'Volume {change} vs last week'**
  String checkinVolumeChange(String change);

  /// No description provided for @checkinVolumeTotal.
  ///
  /// In en, this message translates to:
  /// **'Total volume {volume}'**
  String checkinVolumeTotal(String volume);

  /// No description provided for @checkinPrs.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No new PRs} =1{1 new PR} other{{count} new PRs}}'**
  String checkinPrs(int count);

  /// No description provided for @checkinEnergy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get checkinEnergy;

  /// No description provided for @checkinAvgIntake.
  ///
  /// In en, this message translates to:
  /// **'Average intake'**
  String get checkinAvgIntake;

  /// No description provided for @checkinWeightTrend.
  ///
  /// In en, this message translates to:
  /// **'Weight trend'**
  String get checkinWeightTrend;

  /// No description provided for @checkinPerWeek.
  ///
  /// In en, this message translates to:
  /// **'{value} / week'**
  String checkinPerWeek(String value);

  /// No description provided for @checkinMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Estimated maintenance'**
  String get checkinMaintenance;

  /// No description provided for @checkinNeedMoreData.
  ///
  /// In en, this message translates to:
  /// **'To estimate your real calorie needs, log food on at least 7 days and weigh in twice, a week apart. Days logged so far: {days}.'**
  String checkinNeedMoreData(int days);

  /// No description provided for @checkinTarget.
  ///
  /// In en, this message translates to:
  /// **'Your target'**
  String get checkinTarget;

  /// No description provided for @checkinSuggest.
  ///
  /// In en, this message translates to:
  /// **'{from} → {to} kcal a day'**
  String checkinSuggest(int from, int to);

  /// No description provided for @checkinSuggestCarbs.
  ///
  /// In en, this message translates to:
  /// **'Carbs {from} → {to} g. Protein and fat stay the same.'**
  String checkinSuggestCarbs(int from, int to);

  /// No description provided for @checkinOnTrack.
  ///
  /// In en, this message translates to:
  /// **'You\'re on pace for your goal. Keep the current targets.'**
  String get checkinOnTrack;

  /// No description provided for @checkinApply.
  ///
  /// In en, this message translates to:
  /// **'Update my targets'**
  String get checkinApply;

  /// No description provided for @checkinKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep current targets'**
  String get checkinKeep;

  /// No description provided for @checkinApplied.
  ///
  /// In en, this message translates to:
  /// **'Targets updated.'**
  String get checkinApplied;

  /// No description provided for @checkinCoachButton.
  ///
  /// In en, this message translates to:
  /// **'Get the coach\'s take'**
  String get checkinCoachButton;

  /// No description provided for @checkinCoachTitle.
  ///
  /// In en, this message translates to:
  /// **'Coach'**
  String get checkinCoachTitle;

  /// No description provided for @checkinDueTitle.
  ///
  /// In en, this message translates to:
  /// **'Your weekly check-in is ready'**
  String get checkinDueTitle;

  /// No description provided for @checkinDueBody.
  ///
  /// In en, this message translates to:
  /// **'See how the week went and fine-tune your targets.'**
  String get checkinDueBody;

  /// No description provided for @checkinDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get checkinDone;

  /// No description provided for @liveRestTitle.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get liveRestTitle;

  /// No description provided for @liveNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {what}'**
  String liveNext(String what);

  /// No description provided for @livePaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get livePaused;

  /// No description provided for @liveSetTarget.
  ///
  /// In en, this message translates to:
  /// **'Set {set} · {weight} × {reps}'**
  String liveSetTarget(int set, String weight, int reps);

  /// No description provided for @liveSetReps.
  ///
  /// In en, this message translates to:
  /// **'Set {set} · {reps} reps'**
  String liveSetReps(int set, int reps);

  /// No description provided for @restOverTitle.
  ///
  /// In en, this message translates to:
  /// **'Rest\'s over'**
  String get restOverTitle;

  /// No description provided for @widgetKcalLeft.
  ///
  /// In en, this message translates to:
  /// **'kcal left'**
  String get widgetKcalLeft;

  /// No description provided for @widgetProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get widgetProtein;

  /// No description provided for @widgetStreak.
  ///
  /// In en, this message translates to:
  /// **'day streak'**
  String get widgetStreak;

  /// No description provided for @widgetRestDay.
  ///
  /// In en, this message translates to:
  /// **'Rest day'**
  String get widgetRestDay;

  /// No description provided for @portionCup.
  ///
  /// In en, this message translates to:
  /// **'Cup'**
  String get portionCup;

  /// No description provided for @portionScoop.
  ///
  /// In en, this message translates to:
  /// **'Scoop'**
  String get portionScoop;

  /// No description provided for @programsTitle.
  ///
  /// In en, this message translates to:
  /// **'My programs'**
  String get programsTitle;

  /// No description provided for @programsActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get programsActive;

  /// No description provided for @programSourceStarter.
  ///
  /// In en, this message translates to:
  /// **'Starter'**
  String get programSourceStarter;

  /// No description provided for @programSourceAi.
  ///
  /// In en, this message translates to:
  /// **'AI coach'**
  String get programSourceAi;

  /// No description provided for @programSourceCustom.
  ///
  /// In en, this message translates to:
  /// **'Your own'**
  String get programSourceCustom;

  /// No description provided for @programsTrainingDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 training day} other{{count} training days}}'**
  String programsTrainingDays(int count);

  /// No description provided for @programsUse.
  ///
  /// In en, this message translates to:
  /// **'Use this program'**
  String get programsUse;

  /// No description provided for @programsEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get programsEdit;

  /// No description provided for @programsDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get programsDuplicate;

  /// No description provided for @programsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get programsDelete;

  /// No description provided for @programsDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this program?'**
  String get programsDeleteTitle;

  /// No description provided for @programsDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Only the plan is removed. Your logged workouts and records stay.'**
  String get programsDeleteBody;

  /// No description provided for @programsCopyName.
  ///
  /// In en, this message translates to:
  /// **'{name} (copy)'**
  String programsCopyName(String name);

  /// No description provided for @programsCreateAi.
  ///
  /// In en, this message translates to:
  /// **'Create with AI'**
  String get programsCreateAi;

  /// No description provided for @programsCreateOwn.
  ///
  /// In en, this message translates to:
  /// **'Build your own'**
  String get programsCreateOwn;

  /// No description provided for @programsSwitched.
  ///
  /// In en, this message translates to:
  /// **'Now training with {name}'**
  String programsSwitched(String name);

  /// No description provided for @programsAiConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Create a new program with AI?'**
  String get programsAiConfirmTitle;

  /// No description provided for @programsAiConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Your AI coach builds a fresh week from your profile and makes it your active program. Your current program stays in My programs, so you can switch back any time.'**
  String get programsAiConfirmBody;

  /// No description provided for @programsAiConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get programsAiConfirmAction;

  /// No description provided for @programsAiCreating.
  ///
  /// In en, this message translates to:
  /// **'Your coach is building the program…'**
  String get programsAiCreating;

  /// No description provided for @programsAiCreated.
  ///
  /// In en, this message translates to:
  /// **'New program ready: {name}'**
  String programsAiCreated(String name);

  /// No description provided for @programsActionFailed.
  ///
  /// In en, this message translates to:
  /// **'That didn\'t work: {error}'**
  String programsActionFailed(String error);

  /// No description provided for @programEditorNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New program'**
  String get programEditorNewTitle;

  /// No description provided for @programEditorEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit program'**
  String get programEditorEditTitle;

  /// No description provided for @programEditorName.
  ///
  /// In en, this message translates to:
  /// **'Program name'**
  String get programEditorName;

  /// No description provided for @programEditorDefaultName.
  ///
  /// In en, this message translates to:
  /// **'My program'**
  String get programEditorDefaultName;

  /// No description provided for @programEditorSaved.
  ///
  /// In en, this message translates to:
  /// **'Program saved'**
  String get programEditorSaved;

  /// No description provided for @programEditorNeedsTraining.
  ///
  /// In en, this message translates to:
  /// **'Add at least one training day'**
  String get programEditorNeedsTraining;

  /// No description provided for @programEditorUnsavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave without saving?'**
  String get programEditorUnsavedTitle;

  /// No description provided for @programEditorLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get programEditorLeave;

  /// No description provided for @programEditorKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get programEditorKeepEditing;

  /// No description provided for @programEditorExercises.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No exercises yet} =1{1 exercise} other{{count} exercises}}'**
  String programEditorExercises(int count);

  /// No description provided for @programEditorRestDay.
  ///
  /// In en, this message translates to:
  /// **'Rest day'**
  String get programEditorRestDay;

  /// No description provided for @dayEditorName.
  ///
  /// In en, this message translates to:
  /// **'Workout name'**
  String get dayEditorName;

  /// No description provided for @dayEditorDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get dayEditorDefaultName;

  /// No description provided for @dayEditorDuration.
  ///
  /// In en, this message translates to:
  /// **'Session length'**
  String get dayEditorDuration;

  /// No description provided for @dayEditorAddExercise.
  ///
  /// In en, this message translates to:
  /// **'Add exercise'**
  String get dayEditorAddExercise;

  /// No description provided for @dayEditorReorderHint.
  ///
  /// In en, this message translates to:
  /// **'Hold and drag to reorder'**
  String get dayEditorReorderHint;

  /// No description provided for @exercisePickerSearch.
  ///
  /// In en, this message translates to:
  /// **'Search exercises'**
  String get exercisePickerSearch;

  /// No description provided for @exercisePickerAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get exercisePickerAll;

  /// No description provided for @exercisePickerCustom.
  ///
  /// In en, this message translates to:
  /// **'Add “{name}”'**
  String exercisePickerCustom(String name);

  /// No description provided for @exerciseEditorSets.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get exerciseEditorSets;

  /// No description provided for @exerciseEditorReps.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get exerciseEditorReps;

  /// No description provided for @exerciseEditorSeconds.
  ///
  /// In en, this message translates to:
  /// **'Seconds'**
  String get exerciseEditorSeconds;

  /// No description provided for @exerciseEditorWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get exerciseEditorWeight;

  /// No description provided for @exerciseEditorRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get exerciseEditorRest;

  /// No description provided for @exerciseEditorRestValue.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String exerciseEditorRestValue(int seconds);

  /// No description provided for @exerciseEditorRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove exercise'**
  String get exerciseEditorRemove;

  /// No description provided for @paywallFeaturePhoto.
  ///
  /// In en, this message translates to:
  /// **'Snap your plate, get calories and macros'**
  String get paywallFeaturePhoto;

  /// No description provided for @paywallFeatureWeeklyReview.
  ///
  /// In en, this message translates to:
  /// **'A weekly review from your coach'**
  String get paywallFeatureWeeklyReview;

  /// No description provided for @paywallFeatureChat.
  ///
  /// In en, this message translates to:
  /// **'{premium} coach messages a day instead of {free}'**
  String paywallFeatureChat(int premium, int free);

  /// No description provided for @paywallPlanYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get paywallPlanYearly;

  /// No description provided for @paywallPlanMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get paywallPlanMonthly;

  /// No description provided for @paywallPlanWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get paywallPlanWeekly;

  /// No description provided for @paywallPricePerYear.
  ///
  /// In en, this message translates to:
  /// **'{price} / year'**
  String paywallPricePerYear(String price);

  /// No description provided for @paywallPricePerMonth.
  ///
  /// In en, this message translates to:
  /// **'{price} / month'**
  String paywallPricePerMonth(String price);

  /// No description provided for @paywallPricePerWeek.
  ///
  /// In en, this message translates to:
  /// **'{price} / week'**
  String paywallPricePerWeek(String price);

  /// No description provided for @paywallMonthlyEquivalent.
  ///
  /// In en, this message translates to:
  /// **'Works out to {price} a month'**
  String paywallMonthlyEquivalent(String price);

  /// No description provided for @paywallSave.
  ///
  /// In en, this message translates to:
  /// **'Save {percent}%'**
  String paywallSave(int percent);

  /// No description provided for @paywallTrialButton.
  ///
  /// In en, this message translates to:
  /// **'Try {days} days free'**
  String paywallTrialButton(int days);

  /// No description provided for @paywallTrialNote.
  ///
  /// In en, this message translates to:
  /// **'{days} days free, then {price}.'**
  String paywallTrialNote(int days, String price);

  /// No description provided for @paywallWelcome.
  ///
  /// In en, this message translates to:
  /// **'You\'re on Premium now.'**
  String get paywallWelcome;

  /// No description provided for @photoFreeLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Today\'s free photo is used up} =1{1 free photo today} other{{count} free photos today}}'**
  String photoFreeLeft(int count);

  /// No description provided for @aiChatFreeLimitReached.
  ///
  /// In en, this message translates to:
  /// **'That\'s your free messages for today. Premium gives you {premium} a day.'**
  String aiChatFreeLimitReached(int premium);

  /// No description provided for @premiumSeePlans.
  ///
  /// In en, this message translates to:
  /// **'See Premium'**
  String get premiumSeePlans;

  /// No description provided for @aiConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Share data with Google\'s AI?'**
  String get aiConsentTitle;

  /// No description provided for @aiConsentIntro.
  ///
  /// In en, this message translates to:
  /// **'GainStack\'s AI features run on Google Gemini. When you use one, this is sent to Google:'**
  String get aiConsentIntro;

  /// No description provided for @aiConsentItemMeals.
  ///
  /// In en, this message translates to:
  /// **'Meal photos and descriptions'**
  String get aiConsentItemMeals;

  /// No description provided for @aiConsentItemChat.
  ///
  /// In en, this message translates to:
  /// **'Your messages to the coach'**
  String get aiConsentItemChat;

  /// No description provided for @aiConsentItemProfile.
  ///
  /// In en, this message translates to:
  /// **'For programs: age, gender, height, weight, goal, training preferences and equipment'**
  String get aiConsentItemProfile;

  /// No description provided for @aiConsentItemProgress.
  ///
  /// In en, this message translates to:
  /// **'For the weekly review: a summary of your calories, weight trend and workouts'**
  String get aiConsentItemProgress;

  /// No description provided for @aiConsentUse.
  ///
  /// In en, this message translates to:
  /// **'Your name and email aren\'t included. Google may use this content to improve its products, and human reviewers may read it. Everything else in the app works without AI, and you can change your mind in Settings.'**
  String get aiConsentUse;

  /// No description provided for @aiConsentAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get aiConsentAllow;

  /// No description provided for @aiConsentDecline.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get aiConsentDecline;

  /// No description provided for @settingsAiConsent.
  ///
  /// In en, this message translates to:
  /// **'Share data with Google\'s AI'**
  String get settingsAiConsent;

  /// No description provided for @progressTabActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get progressTabActivity;

  /// No description provided for @historyRange.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String historyRange(int days);

  /// No description provided for @historyCaloriesEaten.
  ///
  /// In en, this message translates to:
  /// **'Calories eaten'**
  String get historyCaloriesEaten;

  /// No description provided for @historyWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get historyWater;

  /// No description provided for @historyDailyAverage.
  ///
  /// In en, this message translates to:
  /// **'{value} a day on average'**
  String historyDailyAverage(String value);

  /// No description provided for @historyGoalDays.
  ///
  /// In en, this message translates to:
  /// **'Goal {goal} · reached on {count} of {total} days'**
  String historyGoalDays(String goal, int count, int total);

  /// No description provided for @historyBest.
  ///
  /// In en, this message translates to:
  /// **'Best: {value}'**
  String historyBest(String value);

  /// No description provided for @historyNoData.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged in this period yet'**
  String get historyNoData;

  /// No description provided for @historyHealthPrompt.
  ///
  /// In en, this message translates to:
  /// **'Connect Apple Health to see your steps and active calories over time'**
  String get historyHealthPrompt;

  /// No description provided for @goalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s goals'**
  String get goalsTitle;

  /// No description provided for @goalsStreak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1-day streak} other{{count}-day streak}}'**
  String goalsStreak(int count);

  /// No description provided for @goalsStreakHint.
  ///
  /// In en, this message translates to:
  /// **'Days in a row you hit at least 80% of your goals'**
  String get goalsStreakHint;

  /// No description provided for @goalsAllDone.
  ///
  /// In en, this message translates to:
  /// **'All done for today. Nice work.'**
  String get goalsAllDone;

  /// No description provided for @goalsAskTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s your goal for today?'**
  String get goalsAskTitle;

  /// No description provided for @goalsAskBody.
  ///
  /// In en, this message translates to:
  /// **'Add your own on top of the ones the app tracks for you.'**
  String get goalsAskBody;

  /// No description provided for @goalsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a goal'**
  String get goalsAdd;

  /// No description provided for @goalsSkip.
  ///
  /// In en, this message translates to:
  /// **'Not today'**
  String get goalsSkip;

  /// No description provided for @goalsAddHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 100 squats, no sugar'**
  String get goalsAddHint;

  /// No description provided for @goalsRecent.
  ///
  /// In en, this message translates to:
  /// **'From recent days'**
  String get goalsRecent;

  /// No description provided for @goalWorkout.
  ///
  /// In en, this message translates to:
  /// **'Finish today\'s workout'**
  String get goalWorkout;

  /// No description provided for @goalSteps.
  ///
  /// In en, this message translates to:
  /// **'Walk {steps} steps'**
  String goalSteps(String steps);

  /// No description provided for @goalWater.
  ///
  /// In en, this message translates to:
  /// **'Drink {liters} L of water'**
  String goalWater(String liters);

  /// No description provided for @goalProtein.
  ///
  /// In en, this message translates to:
  /// **'Eat {grams} g of protein'**
  String goalProtein(int grams);

  /// No description provided for @goalMeals.
  ///
  /// In en, this message translates to:
  /// **'Log {count} meals'**
  String goalMeals(int count);

  /// No description provided for @historyOnTargetDays.
  ///
  /// In en, this message translates to:
  /// **'Goal {goal} ± 10% · on target {count} of {total} days'**
  String historyOnTargetDays(String goal, int count, int total);

  /// No description provided for @feedbackSubject.
  ///
  /// In en, this message translates to:
  /// **'GainStack feedback'**
  String get feedbackSubject;

  /// No description provided for @feedbackBody.
  ///
  /// In en, this message translates to:
  /// **'Tell us what\'s working, what isn\'t, or what you\'d like to see:\n\n\n\n---\nApp {version} · {os} · {language}'**
  String feedbackBody(String version, String os, String language);

  /// No description provided for @feedbackNoMailApp.
  ///
  /// In en, this message translates to:
  /// **'No mail app set up. Write to us at {email}'**
  String feedbackNoMailApp(String email);

  /// No description provided for @feedbackCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get feedbackCopy;

  /// No description provided for @goalsTodayOnly.
  ///
  /// In en, this message translates to:
  /// **'Today only'**
  String get goalsTodayOnly;

  /// No description provided for @goalsEveryDay.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get goalsEveryDay;

  /// No description provided for @goalsEveryDayHint.
  ///
  /// In en, this message translates to:
  /// **'It\'ll be on your list every day until you remove it.'**
  String get goalsEveryDayHint;

  /// No description provided for @goalsStopTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop “{title}” coming back every day?'**
  String goalsStopTitle(String title);

  /// No description provided for @goalsStopBody.
  ///
  /// In en, this message translates to:
  /// **'It leaves your list from today. Past days still count for your streak.'**
  String get goalsStopBody;

  /// No description provided for @goalsStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get goalsStop;

  /// No description provided for @goalsAskTitleExtra.
  ///
  /// In en, this message translates to:
  /// **'Anything extra for today?'**
  String get goalsAskTitleExtra;

  /// No description provided for @editEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit food'**
  String get editEntryTitle;

  /// No description provided for @editEntryName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get editEntryName;

  /// No description provided for @editEntryAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount (g)'**
  String get editEntryAmount;

  /// No description provided for @editEntryMeal.
  ///
  /// In en, this message translates to:
  /// **'Meal'**
  String get editEntryMeal;

  /// No description provided for @editEntryDelete.
  ///
  /// In en, this message translates to:
  /// **'Remove from log'**
  String get editEntryDelete;

  /// No description provided for @activeWorkoutEndExercise.
  ///
  /// In en, this message translates to:
  /// **'Finish this exercise ({done}/{total} sets)'**
  String activeWorkoutEndExercise(int done, int total);

  /// No description provided for @activeWorkoutExercisesHint.
  ///
  /// In en, this message translates to:
  /// **'Tap any exercise to do it now.'**
  String get activeWorkoutExercisesHint;

  /// No description provided for @activeWorkoutDoNow.
  ///
  /// In en, this message translates to:
  /// **'Do now'**
  String get activeWorkoutDoNow;

  /// No description provided for @activeWorkoutSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get activeWorkoutSkipped;

  /// No description provided for @rewardedAdUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No video available right now. Try again in a bit.'**
  String get rewardedAdUnavailable;

  /// No description provided for @aiChatWatchAdForMessages.
  ///
  /// In en, this message translates to:
  /// **'Watch a video: +{count} messages'**
  String aiChatWatchAdForMessages(int count);

  /// No description provided for @photoFreeUsedUp.
  ///
  /// In en, this message translates to:
  /// **'You\'ve used today\'s free photo'**
  String get photoFreeUsedUp;

  /// No description provided for @photoWatchAdForOne.
  ///
  /// In en, this message translates to:
  /// **'Watch a video for 1 more scan'**
  String get photoWatchAdForOne;

  /// No description provided for @weightChangeSince.
  ///
  /// In en, this message translates to:
  /// **'{change} since {date}'**
  String weightChangeSince(String change, String date);

  /// No description provided for @weightToGoal.
  ///
  /// In en, this message translates to:
  /// **'{amount} to goal'**
  String weightToGoal(String amount);

  /// No description provided for @weightGoalReached.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get weightGoalReached;

  /// No description provided for @activeWorkoutSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap'**
  String get activeWorkoutSwap;

  /// No description provided for @activeWorkoutSwapTitle.
  ///
  /// In en, this message translates to:
  /// **'Do this instead of {exercise}'**
  String activeWorkoutSwapTitle(String exercise);

  /// No description provided for @activeWorkoutAddExercise.
  ///
  /// In en, this message translates to:
  /// **'Add an exercise'**
  String get activeWorkoutAddExercise;

  /// No description provided for @homeOtherWorkout.
  ///
  /// In en, this message translates to:
  /// **'Do a different workout'**
  String get homeOtherWorkout;

  /// No description provided for @workoutPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'What are you training today?'**
  String get workoutPickerTitle;

  /// No description provided for @workoutPickerMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get workoutPickerMissed;

  /// No description provided for @workoutPickerDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get workoutPickerDone;

  /// No description provided for @workoutPickerFree.
  ///
  /// In en, this message translates to:
  /// **'Free workout'**
  String get workoutPickerFree;

  /// No description provided for @workoutPickerFreeHint.
  ///
  /// In en, this message translates to:
  /// **'Pick exercises as you go'**
  String get workoutPickerFreeHint;

  /// No description provided for @workoutPickerFirstExercise.
  ///
  /// In en, this message translates to:
  /// **'Pick your first exercise'**
  String get workoutPickerFirstExercise;

  /// No description provided for @mealPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal plan'**
  String get mealPlanTitle;

  /// No description provided for @mealPlansTitle.
  ///
  /// In en, this message translates to:
  /// **'My meal plans'**
  String get mealPlansTitle;

  /// No description provided for @mealPlanManage.
  ///
  /// In en, this message translates to:
  /// **'See week'**
  String get mealPlanManage;

  /// No description provided for @mealPlanNothingPlanned.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned for this day.'**
  String get mealPlanNothingPlanned;

  /// No description provided for @mealPlanStartTitle.
  ///
  /// In en, this message translates to:
  /// **'Plan your week of meals'**
  String get mealPlanStartTitle;

  /// No description provided for @mealPlanStartBody.
  ///
  /// In en, this message translates to:
  /// **'Tick each meal as you eat it and it\'s logged for you.'**
  String get mealPlanStartBody;

  /// No description provided for @mealPlanEaten.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} eaten'**
  String mealPlanEaten(int done, int total);

  /// No description provided for @mealPlanMealMacros.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal · {protein} g protein'**
  String mealPlanMealMacros(int kcal, int protein);

  /// No description provided for @mealPlanSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'That couldn\'t be saved. Check your connection and try again.'**
  String get mealPlanSaveFailed;

  /// No description provided for @mealPlanAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Your week, planned'**
  String get mealPlanAiTitle;

  /// No description provided for @mealPlanAiBody.
  ///
  /// In en, this message translates to:
  /// **'Built around your calorie and macro targets, with more carbs on training days.'**
  String get mealPlanAiBody;

  /// No description provided for @mealPlanAiMealsPerDay.
  ///
  /// In en, this message translates to:
  /// **'Meals a day'**
  String get mealPlanAiMealsPerDay;

  /// No description provided for @mealPlanAiAvoid.
  ///
  /// In en, this message translates to:
  /// **'Leave out'**
  String get mealPlanAiAvoid;

  /// No description provided for @mealPlanAiAvoidHint.
  ///
  /// In en, this message translates to:
  /// **'Peanuts, fish, lactose…'**
  String get mealPlanAiAvoidHint;

  /// No description provided for @mealPlanAiWishes.
  ///
  /// In en, this message translates to:
  /// **'Anything else?'**
  String get mealPlanAiWishes;

  /// No description provided for @mealPlanAiWishesHint.
  ///
  /// In en, this message translates to:
  /// **'Quick breakfasts, cheap, cook once for two days…'**
  String get mealPlanAiWishesHint;

  /// No description provided for @mealPlanAiAllergyNote.
  ///
  /// In en, this message translates to:
  /// **'If you have an allergy, check every ingredient yourself. The AI can make mistakes.'**
  String get mealPlanAiAllergyNote;

  /// No description provided for @mealPlanAiCreate.
  ///
  /// In en, this message translates to:
  /// **'Create my plan'**
  String get mealPlanAiCreate;

  /// No description provided for @mealPlanAiCreating.
  ///
  /// In en, this message translates to:
  /// **'Writing your week of meals. This can take up to a minute.'**
  String get mealPlanAiCreating;

  /// No description provided for @mealPlanAiFailed.
  ///
  /// In en, this message translates to:
  /// **'The plan couldn\'t be created. Try again in a minute.'**
  String get mealPlanAiFailed;

  /// No description provided for @mealPlanUse.
  ///
  /// In en, this message translates to:
  /// **'Use this plan'**
  String get mealPlanUse;

  /// No description provided for @mealPlanSwitched.
  ///
  /// In en, this message translates to:
  /// **'You\'re now following {name}'**
  String mealPlanSwitched(String name);

  /// No description provided for @mealPlanDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this meal plan?'**
  String get mealPlanDeleteTitle;

  /// No description provided for @mealPlanDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Meals you\'ve already ticked stay in your diary.'**
  String get mealPlanDeleteBody;

  /// No description provided for @mealPlanAverage.
  ///
  /// In en, this message translates to:
  /// **'{kcal} kcal a day'**
  String mealPlanAverage(String kcal);

  /// No description provided for @mealPlanDefaultName.
  ///
  /// In en, this message translates to:
  /// **'My meal plan'**
  String get mealPlanDefaultName;

  /// No description provided for @mealPlanNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New meal plan'**
  String get mealPlanNewTitle;

  /// No description provided for @mealPlanName.
  ///
  /// In en, this message translates to:
  /// **'Plan name'**
  String get mealPlanName;

  /// No description provided for @mealPlanAddMeal.
  ///
  /// In en, this message translates to:
  /// **'Add a meal'**
  String get mealPlanAddMeal;

  /// No description provided for @mealPlanCopyDay.
  ///
  /// In en, this message translates to:
  /// **'Copy this day to others'**
  String get mealPlanCopyDay;

  /// No description provided for @mealPlanCopyTitle.
  ///
  /// In en, this message translates to:
  /// **'Copy {day} to'**
  String mealPlanCopyTitle(String day);

  /// No description provided for @mealPlanCopyBody.
  ///
  /// In en, this message translates to:
  /// **'This replaces what\'s planned on those days.'**
  String get mealPlanCopyBody;

  /// No description provided for @mealPlanCopyAction.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get mealPlanCopyAction;

  /// No description provided for @mealPlanCopied.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Copied to 1 day} other{Copied to {count} days}}'**
  String mealPlanCopied(int count);

  /// No description provided for @mealPlanNeedsMeals.
  ///
  /// In en, this message translates to:
  /// **'Add at least one meal first'**
  String get mealPlanNeedsMeals;

  /// No description provided for @mealPlanSaved.
  ///
  /// In en, this message translates to:
  /// **'Meal plan saved'**
  String get mealPlanSaved;

  /// No description provided for @mealPlanNotFound.
  ///
  /// In en, this message translates to:
  /// **'This plan no longer exists'**
  String get mealPlanNotFound;

  /// No description provided for @aiConsentItemMealPlans.
  ///
  /// In en, this message translates to:
  /// **'For meal plans: calorie and macro targets, diet, foods to leave out and your requests'**
  String get aiConsentItemMealPlans;

  /// No description provided for @consistencyLegendWorkout.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get consistencyLegendWorkout;

  /// No description provided for @consistencyLegendMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get consistencyLegendMissed;

  /// No description provided for @consistencyLegendMeals.
  ///
  /// In en, this message translates to:
  /// **'Meals'**
  String get consistencyLegendMeals;

  /// No description provided for @consistencyTapDay.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to see what you did'**
  String get consistencyTapDay;

  /// No description provided for @consistencyProgram.
  ///
  /// In en, this message translates to:
  /// **'Program'**
  String get consistencyProgram;

  /// No description provided for @consistencyProgramDetail.
  ///
  /// In en, this message translates to:
  /// **'{done} of {planned} workouts'**
  String consistencyProgramDetail(int done, int planned);

  /// No description provided for @consistencyNoProgram.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned yet this month'**
  String get consistencyNoProgram;

  /// No description provided for @consistencyMealsDetail.
  ///
  /// In en, this message translates to:
  /// **'{done} of {planned} meals'**
  String consistencyMealsDetail(int done, int planned);

  /// No description provided for @consistencyNoMealPlan.
  ///
  /// In en, this message translates to:
  /// **'No meal plan this month'**
  String get consistencyNoMealPlan;

  /// No description provided for @consistencyWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get consistencyWorkouts;

  /// No description provided for @consistencyRecords.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get consistencyRecords;

  /// No description provided for @consistencyVolumeTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight lifted, week by week'**
  String get consistencyVolumeTitle;

  /// No description provided for @consistencyVolumeWeek.
  ///
  /// In en, this message translates to:
  /// **'{amount} this week'**
  String consistencyVolumeWeek(String amount);

  /// No description provided for @dayDetailWorkout.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get dayDetailWorkout;

  /// No description provided for @dayDetailNutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get dayDetailNutrition;

  /// No description provided for @dayDetailNoWorkout.
  ///
  /// In en, this message translates to:
  /// **'No workout logged'**
  String get dayDetailNoWorkout;

  /// No description provided for @dayDetailPlanned.
  ///
  /// In en, this message translates to:
  /// **'Your program had {name} on this day.'**
  String dayDetailPlanned(String name);

  /// No description provided for @dayDetailRest.
  ///
  /// In en, this message translates to:
  /// **'Nothing was missed on this day.'**
  String get dayDetailRest;

  /// No description provided for @dayDetailLifted.
  ///
  /// In en, this message translates to:
  /// **'Lifted'**
  String get dayDetailLifted;

  /// No description provided for @dayDetailSetsDone.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get dayDetailSetsDone;

  /// No description provided for @dayDetailMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String dayDetailMinutes(int count);

  /// No description provided for @dayDetailFollowed.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of the program · {done} of {planned} sets'**
  String dayDetailFollowed(int percent, int done, int planned);

  /// No description provided for @dayDetailSkipped.
  ///
  /// In en, this message translates to:
  /// **'Not done'**
  String get dayDetailSkipped;

  /// No description provided for @dayDetailSets.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 set} other{{count} sets}}'**
  String dayDetailSets(int count);

  /// No description provided for @dayDetailNotInPlan.
  ///
  /// In en, this message translates to:
  /// **'Not in the program'**
  String get dayDetailNotInPlan;

  /// No description provided for @dayDetailSetsShort.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 set short} other{{count} sets short}}'**
  String dayDetailSetsShort(int count);

  /// No description provided for @dayDetailEaten.
  ///
  /// In en, this message translates to:
  /// **'What you ate'**
  String get dayDetailEaten;

  /// No description provided for @dayDetailNothingLogged.
  ///
  /// In en, this message translates to:
  /// **'No food was logged on this day.'**
  String get dayDetailNothingLogged;

  /// No description provided for @pastWorkoutAdd.
  ///
  /// In en, this message translates to:
  /// **'I trained this day'**
  String get pastWorkoutAdd;

  /// No description provided for @pastWorkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Which workout did you do?'**
  String get pastWorkoutTitle;

  /// No description provided for @pastWorkoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Every set will be logged with the weights and reps in your program.'**
  String get pastWorkoutConfirm;

  /// No description provided for @dayDetailStandIn.
  ///
  /// In en, this message translates to:
  /// **'Swapped in'**
  String get dayDetailStandIn;

  /// No description provided for @measurementsHistory.
  ///
  /// In en, this message translates to:
  /// **'By date'**
  String get measurementsHistory;

  /// No description provided for @measurementsNoChange.
  ///
  /// In en, this message translates to:
  /// **'No change'**
  String get measurementsNoChange;

  /// No description provided for @measurementsLast.
  ///
  /// In en, this message translates to:
  /// **'Last: {value}'**
  String measurementsLast(String value);

  /// No description provided for @measurementsEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit measurements'**
  String get measurementsEditTitle;

  /// No description provided for @measurementsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check the number for {name}.'**
  String measurementsInvalid(String name);

  /// No description provided for @measurementsNothingEntered.
  ///
  /// In en, this message translates to:
  /// **'Enter at least one measurement.'**
  String get measurementsNothingEntered;

  /// No description provided for @measurementsDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete the measurements of this date?'**
  String get measurementsDeleteTitle;

  /// No description provided for @measurementShoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders'**
  String get measurementShoulders;

  /// No description provided for @measurementForearm.
  ///
  /// In en, this message translates to:
  /// **'Forearm'**
  String get measurementForearm;

  /// No description provided for @measurementCalf.
  ///
  /// In en, this message translates to:
  /// **'Calf'**
  String get measurementCalf;

  /// No description provided for @workoutDoneToday.
  ///
  /// In en, this message translates to:
  /// **'Done today'**
  String get workoutDoneToday;

  /// No description provided for @workoutDoneOn.
  ///
  /// In en, this message translates to:
  /// **'Done on {day}'**
  String workoutDoneOn(String day);

  /// No description provided for @workoutSeeResult.
  ///
  /// In en, this message translates to:
  /// **'See how it went'**
  String get workoutSeeResult;

  /// No description provided for @workoutDoAgain.
  ///
  /// In en, this message translates to:
  /// **'Do it again'**
  String get workoutDoAgain;

  /// No description provided for @setRepsOnly.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 rep} other{{count} reps}}'**
  String setRepsOnly(int count);

  /// No description provided for @settingsCredits.
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get settingsCredits;

  /// No description provided for @creditsPhotosTitle.
  ///
  /// In en, this message translates to:
  /// **'Exercise photos'**
  String get creditsPhotosTitle;

  /// No description provided for @creditsPhotosBody.
  ///
  /// In en, this message translates to:
  /// **'From the wger.de community, under Creative Commons licenses. Open a photo to see who made it and its license. Photos are scaled and cropped to fit.'**
  String get creditsPhotosBody;

  /// No description provided for @creditsFoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Packaged food data'**
  String get creditsFoodTitle;

  /// No description provided for @creditsFoodBody.
  ///
  /// In en, this message translates to:
  /// **'Contains information from Open Food Facts, made available under the Open Database License (ODbL).'**
  String get creditsFoodBody;

  /// No description provided for @creditsOpenSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Open-source software'**
  String get creditsOpenSourceTitle;

  /// No description provided for @creditsOpenSourceBody.
  ///
  /// In en, this message translates to:
  /// **'Licenses of the libraries and fonts used in the app'**
  String get creditsOpenSourceBody;

  /// No description provided for @photoCredit.
  ///
  /// In en, this message translates to:
  /// **'Photo: {author}, {license}'**
  String photoCredit(String author, String license);

  /// No description provided for @foodGroupGrains.
  ///
  /// In en, this message translates to:
  /// **'Grains'**
  String get foodGroupGrains;

  /// No description provided for @foodGroupProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get foodGroupProtein;

  /// No description provided for @foodGroupDairy.
  ///
  /// In en, this message translates to:
  /// **'Dairy'**
  String get foodGroupDairy;

  /// No description provided for @foodGroupVegetables.
  ///
  /// In en, this message translates to:
  /// **'Vegetables'**
  String get foodGroupVegetables;

  /// No description provided for @foodGroupFruit.
  ///
  /// In en, this message translates to:
  /// **'Fruit'**
  String get foodGroupFruit;

  /// No description provided for @foodGroupMeals.
  ///
  /// In en, this message translates to:
  /// **'Meals'**
  String get foodGroupMeals;

  /// No description provided for @foodGroupSweets.
  ///
  /// In en, this message translates to:
  /// **'Sweets'**
  String get foodGroupSweets;

  /// No description provided for @foodGroupDrinks.
  ///
  /// In en, this message translates to:
  /// **'Drinks'**
  String get foodGroupDrinks;

  /// No description provided for @settingsAppSection.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get settingsAppSection;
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
      <String>['de', 'en', 'es', 'fr', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
