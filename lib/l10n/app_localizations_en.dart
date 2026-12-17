// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'GainStack';

  @override
  String get settingsScreenTitle => 'Settings';

  @override
  String get authSignUpTitle => 'Create account';

  @override
  String get authSignInTitle => 'Welcome back';

  @override
  String get authSignUpSubtitle =>
      'Create an account and we\'ll set up your plan together.';

  @override
  String get authSignInSubtitle => 'Sign in and pick up where you left off.';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authOrWithEmail => 'or with email';

  @override
  String get authEmailHint => 'Email';

  @override
  String get authPasswordHint => 'Password';

  @override
  String get authSignUpButton => 'Sign up';

  @override
  String get authSignInButton => 'Sign in';

  @override
  String get authSwitchToSignIn => 'Already have an account? Sign in';

  @override
  String get authSwitchToSignUp => 'New here? Create an account';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authResetPasswordTitle => 'Reset password';

  @override
  String get authResetPasswordMessage =>
      'Enter your email and we\'ll send you a reset link.';

  @override
  String get authResetPasswordSend => 'Send reset link';

  @override
  String get authResetPasswordSent =>
      'If that email exists, a reset link has been sent.';

  @override
  String get authResetPasswordFailed =>
      'Couldn\'t send the reset link. Please try again.';

  @override
  String get authNewPasswordTitle => 'Set a new password';

  @override
  String get authNewPasswordHint => 'New password';

  @override
  String get authNewPasswordButton => 'Update password';

  @override
  String get authNewPasswordSuccess => 'Password updated.';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingWelcomeHeadline => 'Training and food, in one plan.';

  @override
  String get onboardingWelcomeSubtitle =>
      'A few quick questions, then we\'ll build a program and calorie target that fit you.';

  @override
  String get onboardingGetStarted => 'Get started';

  @override
  String get onboardingNameTitle => 'What should we call you?';

  @override
  String get onboardingNameHint => 'Your name';

  @override
  String get onboardingGenderTitle => 'What\'s your gender?';

  @override
  String get onboardingGenderMale => 'Male';

  @override
  String get onboardingGenderFemale => 'Female';

  @override
  String get onboardingGenderUnspecified => 'Prefer not to say';

  @override
  String get onboardingAgeTitle => 'How old are you?';

  @override
  String get onboardingHeightTitle => 'Your height (cm)';

  @override
  String get onboardingWeightTitle => 'Your weight (kg)';

  @override
  String get onboardingTargetWeightTitle => 'Target weight (kg)';

  @override
  String get onboardingFitnessLevelTitle => 'What\'s your fitness level?';

  @override
  String get fitnessBeginnerLabel => 'Beginner';

  @override
  String get fitnessBeginnerSubtitle => 'Learning basic form (0-1 year)';

  @override
  String get fitnessIntermediateLabel => 'Intermediate';

  @override
  String get fitnessIntermediateSubtitle => 'Training consistently (1-3 years)';

  @override
  String get fitnessAdvancedLabel => 'Advanced';

  @override
  String get fitnessAdvancedSubtitle =>
      'Heavy training & periodization (3+ years)';

  @override
  String get onboardingPrimaryGoalTitle => 'What\'s your main goal?';

  @override
  String get goalLoseWeight => 'Lose weight';

  @override
  String get goalBuildMuscle => 'Build muscle';

  @override
  String get goalLoseFat => 'Lose fat';

  @override
  String get goalMaintainFitness => 'Stay fit';

  @override
  String get onboardingDaysPerWeekTitle =>
      'How many days a week do you want to train?';

  @override
  String get onboardingMostPopular => 'Most popular';

  @override
  String get onboardingDurationTitle => 'How long should your workouts be?';

  @override
  String onboardingDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get onboardingLocationTitle => 'Where do you train?';

  @override
  String get locationGym => 'Gym';

  @override
  String get locationHome => 'Home';

  @override
  String get locationBoth => 'Both';

  @override
  String get onboardingEquipmentLabel => 'Equipment';

  @override
  String get onboardingActivityLevelTitle =>
      'What\'s your daily activity level?';

  @override
  String get activitySedentaryLabel => 'Sedentary';

  @override
  String get activitySedentarySubtitle => 'Desk job, little movement';

  @override
  String get activityModeratelyActiveLabel => 'Moderately active';

  @override
  String get activityModeratelyActiveSubtitle => '~7,500 steps/day';

  @override
  String get activityVeryActiveLabel => 'Very active';

  @override
  String get activityVeryActiveSubtitle => '10,000+ steps/day, physical job';

  @override
  String get onboardingNutritionPrefTitle =>
      'What\'s your nutrition preference?';

  @override
  String get nutritionStandard => 'Standard';

  @override
  String get nutritionHighProtein => 'High protein';

  @override
  String get nutritionKeto => 'Ketogenic';

  @override
  String get nutritionVegetarian => 'Vegetarian';

  @override
  String get nutritionVegan => 'Vegan';

  @override
  String get onboardingCalculatingLine1 => 'Working out your calorie needs…';

  @override
  String get onboardingCalculatingLine2 =>
      'Putting your weekly program together…';

  @override
  String onboardingPlanReadyTitle(String name) {
    return '$name, your plan is ready';
  }

  @override
  String get onboardingDefaultName => 'Athlete';

  @override
  String get onboardingDailyCalories => 'Daily calories';

  @override
  String get macroProtein => 'Protein';

  @override
  String get macroCarbs => 'Carbs';

  @override
  String get macroFat => 'Fat';

  @override
  String onboardingDaysPerWeekProgram(int days) {
    return '$days days a week';
  }

  @override
  String get onboardingPlanTagline => 'Strength and body composition';

  @override
  String get onboardingStartMyPlan => 'Start my plan';

  @override
  String get homeGreetingMorning => 'Good morning';

  @override
  String get homeGreetingAfternoon => 'Good afternoon';

  @override
  String get homeGreetingEvening => 'Good evening';

  @override
  String get homeDefaultAthleteName => 'Athlete';

  @override
  String homeCaloriesLeft(int count) {
    return '$count left';
  }

  @override
  String get homeTodaysWorkoutLabel => 'TODAY\'S WORKOUT';

  @override
  String get homeRestDayMessage => 'Rest day. Recovery is part of the plan.';

  @override
  String get homeNoWorkoutPlanned => 'No workout planned yet.';

  @override
  String homeWorkoutSummary(int minutes, int count) {
    return '$minutes min · $count exercises';
  }

  @override
  String get homeStartWorkout => 'Start workout';

  @override
  String get homeWeightGoalLabel => 'WEIGHT GOAL';

  @override
  String homeWeightRemaining(String weight) {
    return '$weight to go';
  }

  @override
  String get homeQuickActionAddMeal => 'Add meal';

  @override
  String get homeQuickActionLogWeight => 'Log weight';

  @override
  String get homeQuickActionViewProgress => 'Progress';

  @override
  String genericError(String error) {
    return 'Error: $error';
  }

  @override
  String get commonCancel => 'Cancel';

  @override
  String get weekdayMonday => 'Monday';

  @override
  String get weekdayTuesday => 'Tuesday';

  @override
  String get weekdayWednesday => 'Wednesday';

  @override
  String get weekdayThursday => 'Thursday';

  @override
  String get weekdayFriday => 'Friday';

  @override
  String get weekdaySaturday => 'Saturday';

  @override
  String get weekdaySunday => 'Sunday';

  @override
  String get workoutsScreenTitle => 'This week';

  @override
  String get workoutsAiUpdateTooltip => 'New program with AI';

  @override
  String workoutsAiUpdateFailedSnackbar(String error) {
    return 'AI couldn\'t create the program: $error';
  }

  @override
  String workoutsFailedToLoad(String error) {
    return 'Failed to load program: $error';
  }

  @override
  String get workoutsOnboardingCta =>
      'Finish setup to generate your weekly program.';

  @override
  String get workoutsCreateMyPlan => 'Create my plan';

  @override
  String get activeWorkoutNoExercises => 'No exercises for this day.';

  @override
  String activeWorkoutExerciseCounter(int current, int total) {
    return 'Exercise $current of $total';
  }

  @override
  String activeWorkoutSetCounter(int current, int total) {
    return 'Set $current of $total';
  }

  @override
  String activeWorkoutTarget(String weight, String reps) {
    return 'Target: $weight kg × $reps reps';
  }

  @override
  String get activeWorkoutWeightLabel => 'WEIGHT (KG)';

  @override
  String get activeWorkoutRepsLabel => 'REPS';

  @override
  String get activeWorkoutSkipExercise => 'Skip exercise';

  @override
  String get activeWorkoutAddSet => 'Add set';

  @override
  String get activeWorkoutCompleteSet => 'Complete set';

  @override
  String get activeWorkoutEndTitle => 'End workout?';

  @override
  String get activeWorkoutEndContent =>
      'Your progress on this session will be lost.';

  @override
  String get activeWorkoutEndConfirm => 'End workout';

  @override
  String get workoutDetailNotFound => 'Workout not found';

  @override
  String get workoutDetailStartButton => 'Start workout';

  @override
  String get workoutSummarySessionNotFound => 'Session not found';

  @override
  String get workoutSummaryComplete => 'Workout complete';

  @override
  String get workoutSummaryDuration => 'Duration';

  @override
  String get workoutSummaryTotalVolume => 'Total volume';

  @override
  String get workoutSummarySetsCompleted => 'Sets completed';

  @override
  String get workoutSummaryEstCalories => 'Est. calories';

  @override
  String workoutSummaryNewPr(String weight, String reps) {
    return 'New PR: $weight × $reps';
  }

  @override
  String get workoutSummaryEncouragement =>
      'Good session. Every set you log makes next week\'s plan more accurate.';

  @override
  String get workoutSummaryFinish => 'Done';

  @override
  String get commonAdd => 'Add';

  @override
  String get nutritionToday => 'Today';

  @override
  String nutritionCaloriesProgress(int consumed, int goal) {
    return '$consumed / $goal kcal';
  }

  @override
  String get mealTypeBreakfast => 'Breakfast';

  @override
  String get mealTypeLunch => 'Lunch';

  @override
  String get mealTypeDinner => 'Dinner';

  @override
  String get mealTypeSnack => 'Snack';

  @override
  String foodLoggerTitle(String mealType) {
    return 'Add to $mealType';
  }

  @override
  String get foodLoggerSearchTab => 'Search';

  @override
  String get foodLoggerQuickAddTab => 'Quick add';

  @override
  String get foodLoggerSearchHint => 'Search for food or brand...';

  @override
  String get barcodeScannerTitle => 'Scan barcode';

  @override
  String get barcodeScannerHint => 'Point the camera at a product barcode';

  @override
  String get barcodeScannerNotFound => 'No product found for that barcode.';

  @override
  String get aiChatTitle => 'AI Coach';

  @override
  String get aiChatInputHint => 'Ask about training, food or recovery';

  @override
  String get aiChatEmptyState =>
      'Ask me anything about training, nutrition, or recovery.';

  @override
  String aiChatRemainingToday(int count) {
    return '$count messages left today';
  }

  @override
  String get aiChatLimitReached =>
      'That\'s today\'s message limit. It resets tomorrow.';

  @override
  String healthConnectPrompt(String app) {
    return 'Connect $app to see steps and calories burned';
  }

  @override
  String get healthStepsLabel => 'Steps';

  @override
  String get healthCaloriesBurnedLabel => 'Active kcal';

  @override
  String get achievementsTitle => 'Achievements';

  @override
  String achievementsUnlockedCount(int unlocked, int total) {
    return '$unlocked/$total unlocked';
  }

  @override
  String get achievementFirstWorkoutTitle => 'First Step';

  @override
  String get achievementFirstWorkoutDesc => 'Complete your first workout';

  @override
  String get achievementWorkout5Title => 'Getting Started';

  @override
  String get achievementWorkout5Desc => 'Complete 5 workouts';

  @override
  String get achievementWorkout25Title => 'Committed';

  @override
  String get achievementWorkout25Desc => 'Complete 25 workouts';

  @override
  String get achievementWorkout100Title => 'Century Club';

  @override
  String get achievementWorkout100Desc => 'Complete 100 workouts';

  @override
  String get achievementFirstPrTitle => 'New Record';

  @override
  String get achievementFirstPrDesc => 'Hit your first personal record';

  @override
  String get achievementStreak3Title => 'On a Roll';

  @override
  String get achievementStreak3Desc => '3-day workout streak';

  @override
  String get achievementStreak7Title => 'One Week Strong';

  @override
  String get achievementStreak7Desc => '7-day workout streak';

  @override
  String get achievementStreak30Title => 'Unstoppable';

  @override
  String get achievementStreak30Desc => '30-day workout streak';

  @override
  String get achievementWeightLogged5Title => 'Tracking It';

  @override
  String get achievementWeightLogged5Desc => 'Log your weight 5 times';

  @override
  String get achievementWeightLogged30Title => 'Data Driven';

  @override
  String get achievementWeightLogged30Desc => 'Log your weight 30 times';

  @override
  String get waterCardTitle => 'Water';

  @override
  String waterCardAmount(int consumed, int goal) {
    return '$consumed/$goal ml';
  }

  @override
  String get foodLoggerNoResultsTitle => 'No results';

  @override
  String get foodLoggerNoResultsMessage => 'Try a different search term.';

  @override
  String foodLoggerNutritionSummary(
      String kcal, String protein, String carbs, String fat) {
    return '$kcal kcal / 100g • P:${protein}g C:${carbs}g F:${fat}g';
  }

  @override
  String foodLoggerQuantitySummary(
      String kcal, String protein, String carbs, String fat) {
    return '$kcal kcal — P: ${protein}g, C: ${carbs}g, F: ${fat}g';
  }

  @override
  String get foodLoggerAiHint => 'e.g. 3 eggs, 100g rice, a handful of almonds';

  @override
  String get foodLoggerAiFillButton => 'Fill with AI';

  @override
  String get foodLoggerAiParsing => 'Parsing...';

  @override
  String get foodLoggerOrManualEntry => 'or enter manually';

  @override
  String foodLoggerAiParseFailedSnackbar(String error) {
    return 'AI couldn\'t parse the meal: $error';
  }

  @override
  String get quickAddCaloriesLabel => 'Calories';

  @override
  String get quickAddProteinLabel => 'Protein (g)';

  @override
  String get quickAddCarbsLabel => 'Carbs (g)';

  @override
  String get quickAddFatLabel => 'Fat (g)';

  @override
  String get quickAddEntryDefaultName => 'Quick add';

  @override
  String get progressScreenTitle => 'Progress';

  @override
  String get progressTabWeight => 'Weight';

  @override
  String get progressTabStrength => 'Strength';

  @override
  String get progressTabConsistency => 'Consistency';

  @override
  String get progressTabMeasurements => 'Measurements';

  @override
  String get progressWeightChartTitle => 'Weight';

  @override
  String get progressStrengthEmptyTitle => 'No strength data yet';

  @override
  String get progressStrengthEmptyMessage =>
      'Finish a workout to start tracking your estimated 1RM.';

  @override
  String progressStrengthChartTitle(String exercise) {
    return '$exercise';
  }

  @override
  String get progressCurrentStreak => 'Current streak';

  @override
  String get progressLongestStreak => 'Longest streak';

  @override
  String get progressConsistencyLabel => 'Consistency';

  @override
  String get measurementWaist => 'Waist';

  @override
  String get measurementNeck => 'Neck';

  @override
  String get measurementHip => 'Hip';

  @override
  String get measurementChest => 'Chest';

  @override
  String get measurementBiceps => 'Biceps';

  @override
  String get measurementThigh => 'Thigh';

  @override
  String get measurementsBodyFatHint =>
      'Add your waist and neck measurements to see your body fat percentage.';

  @override
  String measurementsBodyFatLabel(String category) {
    return 'Body fat · $category';
  }

  @override
  String get bodyFatCategoryEssential => 'Essential fat';

  @override
  String get bodyFatCategoryAthletic => 'Athletic';

  @override
  String get bodyFatCategoryFitness => 'Fitness';

  @override
  String get bodyFatCategoryAverage => 'Average';

  @override
  String get bodyFatCategoryHigh => 'High';

  @override
  String get measurementsAddButton => 'Add measurement';

  @override
  String get measurementsEmptyTitle => 'No measurements yet';

  @override
  String get measurementsEmptyMessage =>
      'Add your first measurement to start tracking.';

  @override
  String measurementsChartTitle(String measurement) {
    return '$measurement (cm)';
  }

  @override
  String get measurementsSheetTitle => 'Add measurement';

  @override
  String measurementsFieldHint(String measurement) {
    return '$measurement (cm)';
  }

  @override
  String get commonSave => 'Save';

  @override
  String get profileScreenTitle => 'Profile';

  @override
  String profileLoadError(String error) {
    return 'Couldn\'t load profile: $error';
  }

  @override
  String get profileEmptyTitle => 'No profile yet';

  @override
  String get profileEmptyMessage => 'Finish setup to build your profile.';

  @override
  String get bioAge => 'Age';

  @override
  String get bioHeight => 'Height';

  @override
  String get bioWeight => 'Weight';

  @override
  String get bioLevel => 'Level';

  @override
  String get profileGoalsTile => 'Goals';

  @override
  String get profileSignOut => 'Sign out';

  @override
  String get goalsEmptyTitle => 'No goals set';

  @override
  String get goalsEmptyMessage => 'Finish setup to set your goals.';

  @override
  String get goalsCurrentLabel => 'Current';

  @override
  String get goalsTargetLabel => 'Target';

  @override
  String get goalsRemainingLabel => 'Remaining';

  @override
  String get goalsWeeklyWorkoutLabel => 'WEEKLY WORKOUTS';

  @override
  String get goalsDailyCalorieLabel => 'DAILY CALORIES';

  @override
  String get goalsProteinLabel => 'DAILY PROTEIN';

  @override
  String get settingsWorkoutSection => 'Workout';

  @override
  String get settingsDefaultRestTime => 'Default rest time';

  @override
  String get settingsAutoStartNextSet => 'Auto-start next set';

  @override
  String get settingsWeightUnit => 'Weight unit';

  @override
  String get settingsDistanceUnit => 'Distance unit';

  @override
  String get settingsSound => 'Sound';

  @override
  String get settingsHaptics => 'Haptics';

  @override
  String get settingsCountdownBeep => 'Countdown beep (3-2-1)';

  @override
  String get settingsNutritionSection => 'Nutrition';

  @override
  String get settingsAutoCalculateTargets => 'Auto-calculate targets (TDEE)';

  @override
  String get settingsFoodDatabase => 'Food database';

  @override
  String get settingsFoodDbGlobal => 'Global (All)';

  @override
  String get settingsFoodDbTurkey => 'Turkey';

  @override
  String get settingsFoodDbGermany => 'Germany';

  @override
  String get settingsFoodDbUK => 'United Kingdom';

  @override
  String get settingsFoodDbUS => 'United States';

  @override
  String get settingsFoodDbFrance => 'France';

  @override
  String settingsManualMacroEditing(
      String calories, String protein, String carbs, String fat) {
    return 'Manual macro editing: Calories $calories · Protein ${protein}g · Carbs ${carbs}g · Fat ${fat}g';
  }

  @override
  String get settingsNotificationsSection => 'Notifications';

  @override
  String get settingsEnableNotifications => 'Reminders';

  @override
  String get settingsAppearanceSection => 'Language';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String get settingsAccountSection => 'Account & support';

  @override
  String get muscleGroupChest => 'Chest';

  @override
  String get muscleGroupBack => 'Back';

  @override
  String get muscleGroupShoulders => 'Shoulders';

  @override
  String get muscleGroupBiceps => 'Biceps';

  @override
  String get muscleGroupTriceps => 'Triceps';

  @override
  String get muscleGroupLegs => 'Legs';

  @override
  String get muscleGroupGlutes => 'Glutes';

  @override
  String get muscleGroupCore => 'Core';

  @override
  String get muscleGroupCardio => 'Cardio';

  @override
  String get muscleGroupFullBody => 'Full body';

  @override
  String get settingsSubscription => 'Subscription';

  @override
  String get paywallTitle => 'GainStack Premium';

  @override
  String get paywallSubtitle =>
      'Log meals from a photo, and let AI plan your training and your food.';

  @override
  String get paywallFeatureNoAds => 'No ads';

  @override
  String get paywallFeatureAiWorkouts => 'AI-built workout and meal plans';

  @override
  String get paywallFeatureAiMeals => 'Log meals by typing them out';

  @override
  String get paywallSubscribeButton => 'Subscribe';

  @override
  String get paywallRestoreButton => 'Restore purchases';

  @override
  String get paywallUnavailable => 'Subscriptions aren\'t available yet.';

  @override
  String get paywallAlreadySubscribed =>
      'You\'re on Premium. Thanks for the support.';

  @override
  String get paywallPurchaseFailed =>
      'Purchase couldn\'t be completed. Please try again.';

  @override
  String get paywallRestoreSuccess => 'Purchases restored.';

  @override
  String get paywallRestoreNone =>
      'No previous purchases found for this account.';

  @override
  String get settingsSendFeedback => 'Send feedback';

  @override
  String get settingsPrivacyPolicy => 'Privacy policy';

  @override
  String get settingsDeleteAccount => 'Delete account';

  @override
  String get settingsDeleteAccountConfirmTitle => 'Delete your account?';

  @override
  String get settingsDeleteAccountConfirmMessage =>
      'This permanently deletes your account and all your data — workouts, nutrition logs, progress, everything. This cannot be undone.';

  @override
  String get settingsDeleteAccountConfirmButton => 'Delete permanently';

  @override
  String get settingsDeleteAccountFailed =>
      'Couldn\'t delete your account. Please try again.';

  @override
  String settingsSecondsFormat(int seconds) {
    return '${seconds}s';
  }

  @override
  String get mealCardNoItems => 'Nothing logged yet';

  @override
  String get mealCardAddFood => 'Add food';

  @override
  String workoutCardSummary(int minutes, int count) {
    return '$minutes min · $count exercises';
  }

  @override
  String exerciseCardSetsReps(int sets, int reps) {
    return '$sets × $reps';
  }

  @override
  String exerciseCardLastBest(String value) {
    return 'Last: $value';
  }

  @override
  String get restTimerLabel => 'Rest';

  @override
  String get restTimerSubtract => '-15s';

  @override
  String get restTimerSkip => 'Skip rest';

  @override
  String get restTimerAdd => '+30s';

  @override
  String get splashTagline => 'Training, food and progress in one place.';

  @override
  String get lineChartNoData => 'No data yet';

  @override
  String get weightLogButton => 'Log weight';

  @override
  String get weightFieldHint => 'Weight';

  @override
  String get navHome => 'Home';

  @override
  String get navWorkouts => 'Workouts';

  @override
  String get navNutrition => 'Nutrition';

  @override
  String get navProgress => 'Progress';

  @override
  String get navProfile => 'Profile';

  @override
  String get weekdayInitials => 'M,T,W,T,F,S,S';

  @override
  String get streakLabel => 'day streak';

  @override
  String get authErrorInvalidCredentials => 'Email or password is incorrect.';

  @override
  String get authErrorEmailNotConfirmed =>
      'Confirm your email first. Check your inbox.';

  @override
  String get authErrorUserExists =>
      'There\'s already an account with this email. Try signing in.';

  @override
  String get authErrorWeakPassword =>
      'That password is too weak. Use at least 6 characters.';

  @override
  String get authErrorInvalidEmail => 'That email address doesn\'t look right.';

  @override
  String get authErrorRateLimited =>
      'Too many attempts. Wait a minute and try again.';

  @override
  String get authErrorNetwork =>
      'No connection. Check your internet and try again.';

  @override
  String get authErrorGeneric => 'Couldn\'t sign you in. Please try again.';

  @override
  String get authErrorMissingFields => 'Enter your email and password.';

  @override
  String get authConfirmEmailSent =>
      'We sent a confirmation link to your email. Open it to finish signing up.';

  @override
  String get notifWorkoutTitle => 'Today\'s workout is waiting';

  @override
  String get notifWorkoutBody => 'No workout logged yet today. Got 20 minutes?';

  @override
  String get notifMealTitle => 'Log your meal';

  @override
  String get notifLunchBody =>
      'Lunch time. Add what you ate while you remember it.';

  @override
  String get notifDinnerBody =>
      'Dinner time. Add what you ate while you remember it.';

  @override
  String get dayFullBodyA => 'Full Body A';

  @override
  String get dayFullBodyB => 'Full Body B';

  @override
  String get dayFullBodyC => 'Full Body C';

  @override
  String get dayFullBody => 'Full Body';

  @override
  String get dayUpperBodyPower => 'Upper Body · Strength';

  @override
  String get dayUpperBodyHypertrophy => 'Upper Body · Volume';

  @override
  String get dayUpperBody => 'Upper Body';

  @override
  String get dayLowerBodyFocus => 'Lower Body · Strength';

  @override
  String get dayLowerBody => 'Lower Body';

  @override
  String get dayPush => 'Push';

  @override
  String get dayPull => 'Pull';

  @override
  String get dayLegsCore => 'Legs & Core';

  @override
  String get dayActiveRecovery => 'Active recovery';

  @override
  String get dayRest => 'Rest';

  @override
  String get programFullBody => 'Full Body Program';

  @override
  String get programUpperLower => 'Upper/Lower Split';

  @override
  String get exBenchPress => 'Bench Press';

  @override
  String get exInclineDumbbellPress => 'Incline Dumbbell Press';

  @override
  String get exOverheadPress => 'Overhead Press';

  @override
  String get exTricepsPushdown => 'Triceps Pushdown';

  @override
  String get exLateralRaise => 'Lateral Raise';

  @override
  String get exDeadlift => 'Deadlift';

  @override
  String get exPullUp => 'Pull-Up';

  @override
  String get exBarbellRow => 'Barbell Row';

  @override
  String get exFacePull => 'Face Pull';

  @override
  String get exBicepCurl => 'Biceps Curl';

  @override
  String get exBackSquat => 'Back Squat';

  @override
  String get exRomanianDeadlift => 'Romanian Deadlift';

  @override
  String get exLegPress => 'Leg Press';

  @override
  String get exWalkingLunge => 'Walking Lunge';

  @override
  String get exPlank => 'Plank';

  @override
  String get exGobletSquat => 'Goblet Squat';

  @override
  String get exPushUp => 'Push-Up';

  @override
  String get exDumbbellRow => 'Dumbbell Row';

  @override
  String activeWorkoutLastTime(String value) {
    return 'Last time: $value';
  }

  @override
  String get activeWorkoutSetHeader => 'SET';

  @override
  String get activeWorkoutPreviousHeader => 'PREVIOUS';

  @override
  String get activeWorkoutExercisesHeader => 'EXERCISES';

  @override
  String activeWorkoutCurrentSet(int number) {
    return 'Set $number';
  }

  @override
  String activeWorkoutRestNext(String label) {
    return 'Next: $label';
  }

  @override
  String activeWorkoutFinishContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Your $count completed sets will be saved.',
      one: 'Your 1 completed set will be saved.',
    );
    return '$_temp0';
  }

  @override
  String get activeWorkoutFinishSave => 'Finish and save';

  @override
  String get activeWorkoutDiscard => 'Discard workout';

  @override
  String get activeWorkoutKeepGoing => 'Keep going';

  @override
  String get activeWorkoutFinishNow => 'Finish';

  @override
  String activeWorkoutSetsDone(int done, int total) {
    return '$done/$total sets';
  }

  @override
  String workoutSummaryExerciseLine(int sets, String best) {
    String _temp0 = intl.Intl.pluralLogic(
      sets,
      locale: localeName,
      other: '$sets sets',
      one: '1 set',
    );
    return '$_temp0 · best $best';
  }

  @override
  String get workoutDetailMuscles => 'Muscles';

  @override
  String workoutDetailRest(int seconds) {
    return '${seconds}s rest';
  }

  @override
  String get equipmentBarbell => 'Barbell';

  @override
  String get equipmentDumbbell => 'Dumbbells';

  @override
  String get equipmentBench => 'Bench';

  @override
  String get equipmentCable => 'Cable';

  @override
  String get equipmentMachine => 'Machines';

  @override
  String get equipmentResistanceBand => 'Resistance band';

  @override
  String get equipmentBodyweight => 'Bodyweight';

  @override
  String get equipmentKettlebell => 'Kettlebell';

  @override
  String get aiChatSuggestion1 => 'How much protein do I need a day?';

  @override
  String get aiChatSuggestion2 => 'What should I eat before training?';

  @override
  String get aiChatSuggestion3 =>
      'My bench press has stalled. What should I change?';

  @override
  String paywallAutoRenewNote(String store) {
    return 'Renews automatically until cancelled. You can cancel anytime in your $store settings.';
  }

  @override
  String get paywallTerms => 'Terms of Use';

  @override
  String progressionIncreaseWeight(String weight) {
    return '+$weight today. You hit every rep last time';
  }

  @override
  String progressionIncreaseReps(int reps) {
    return '+$reps reps today. Every set was clean last time';
  }

  @override
  String get progressionRepeat =>
      'Same weight. Hit every target rep to move up';

  @override
  String progressionDeload(String weight) {
    return 'Lighter day: $weight. No progress in 3 sessions, build back up';
  }

  @override
  String fuelHeavyDay(String workout, int carbs, int kcal) {
    return '$workout: +$carbs g carbs (+$kcal kcal)';
  }

  @override
  String fuelTrainingDay(int carbs, int kcal) {
    return 'Training day: +$carbs g carbs (+$kcal kcal)';
  }

  @override
  String fuelRestDay(int carbs, int kcal) {
    return 'Rest day: −$carbs g carbs (−$kcal kcal)';
  }

  @override
  String get fuelExplainer =>
      'Today\'s targets follow your training. Your weekly total stays the same.';

  @override
  String get fuelPostWorkoutTitle => 'After your workout';

  @override
  String fuelPostWorkoutProtein(int grams) {
    return '$grams g protein left today. A solid recovery meal gets you there.';
  }

  @override
  String get fuelPostWorkoutDone => 'Protein target hit. Recovery is on track.';

  @override
  String get fuelAddMeal => 'Log a meal';

  @override
  String get portionServing => 'Serving';

  @override
  String get portionBowl => 'Bowl';

  @override
  String get portionLadle => 'Ladle';

  @override
  String get portionSlice => 'Slice';

  @override
  String get portionPiece => 'Piece';

  @override
  String get portionGlass => 'Glass';

  @override
  String get portionTbsp => 'Tbsp';

  @override
  String get portionHandful => 'Handful';

  @override
  String get portionSkewer => 'Skewer';

  @override
  String get portionWrap => 'Wrap';

  @override
  String get photoLogButton => 'Snap your plate';

  @override
  String get photoLogHint => 'AI recognises the dishes and estimates portions.';

  @override
  String get photoSourceCamera => 'Camera';

  @override
  String get photoSourceGallery => 'Photo library';

  @override
  String get photoAnalyzing => 'Reading your plate…';

  @override
  String get photoNoFood => 'No food found in that photo.';

  @override
  String get mealReviewTitle => 'Check before adding';

  @override
  String get mealReviewSubtitle =>
      'These are AI estimates. Remove anything that\'s wrong.';

  @override
  String mealReviewAdd(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count items',
      one: 'Add 1 item',
    );
    return '$_temp0';
  }

  @override
  String get checkinTitle => 'Weekly check-in';

  @override
  String get checkinTraining => 'Training';

  @override
  String checkinSessions(int done, int target) {
    return '$done of $target workouts';
  }

  @override
  String checkinVolumeChange(String change) {
    return 'Volume $change vs last week';
  }

  @override
  String checkinVolumeTotal(String volume) {
    return 'Total volume $volume';
  }

  @override
  String checkinPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new PRs',
      one: '1 new PR',
      zero: 'No new PRs',
    );
    return '$_temp0';
  }

  @override
  String get checkinEnergy => 'Energy';

  @override
  String get checkinAvgIntake => 'Average intake';

  @override
  String get checkinWeightTrend => 'Weight trend';

  @override
  String checkinPerWeek(String value) {
    return '$value / week';
  }

  @override
  String get checkinMaintenance => 'Estimated maintenance';

  @override
  String checkinNeedMoreData(int days) {
    return 'To estimate your real calorie needs, log food on at least 7 days and weigh in twice, a week apart. Days logged so far: $days.';
  }

  @override
  String get checkinTarget => 'Your target';

  @override
  String checkinSuggest(int from, int to) {
    return '$from → $to kcal a day';
  }

  @override
  String checkinSuggestCarbs(int from, int to) {
    return 'Carbs $from → $to g. Protein and fat stay the same.';
  }

  @override
  String get checkinOnTrack =>
      'You\'re on pace for your goal. Keep the current targets.';

  @override
  String get checkinApply => 'Update my targets';

  @override
  String get checkinKeep => 'Keep current targets';

  @override
  String get checkinApplied => 'Targets updated.';

  @override
  String get checkinCoachButton => 'Get the coach\'s take';

  @override
  String get checkinCoachTitle => 'Coach';

  @override
  String get checkinDueTitle => 'Your weekly check-in is ready';

  @override
  String get checkinDueBody =>
      'See how the week went and fine-tune your targets.';

  @override
  String get checkinDone => 'Done';

  @override
  String get liveRestTitle => 'Rest';

  @override
  String liveNext(String what) {
    return 'Next: $what';
  }

  @override
  String get livePaused => 'Paused';

  @override
  String liveSetTarget(int set, String weight, int reps) {
    return 'Set $set · $weight × $reps';
  }

  @override
  String liveSetReps(int set, int reps) {
    return 'Set $set · $reps reps';
  }

  @override
  String get restOverTitle => 'Rest\'s over';

  @override
  String get widgetKcalLeft => 'kcal left';

  @override
  String get widgetProtein => 'Protein';

  @override
  String get widgetStreak => 'day streak';

  @override
  String get widgetRestDay => 'Rest day';

  @override
  String get portionCup => 'Cup';

  @override
  String get portionScoop => 'Scoop';

  @override
  String get programsTitle => 'My programs';

  @override
  String get programsActive => 'Active';

  @override
  String get programSourceStarter => 'Starter';

  @override
  String get programSourceAi => 'AI coach';

  @override
  String get programSourceCustom => 'Your own';

  @override
  String programsTrainingDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count training days',
      one: '1 training day',
    );
    return '$_temp0';
  }

  @override
  String get programsUse => 'Use this program';

  @override
  String get programsEdit => 'Edit';

  @override
  String get programsDuplicate => 'Duplicate';

  @override
  String get programsDelete => 'Delete';

  @override
  String get programsDeleteTitle => 'Delete this program?';

  @override
  String get programsDeleteBody =>
      'Only the plan is removed. Your logged workouts and records stay.';

  @override
  String programsCopyName(String name) {
    return '$name (copy)';
  }

  @override
  String get programsCreateAi => 'Create with AI';

  @override
  String get programsCreateOwn => 'Build your own';

  @override
  String programsSwitched(String name) {
    return 'Now training with $name';
  }

  @override
  String get programsAiConfirmTitle => 'Create a new program with AI?';

  @override
  String get programsAiConfirmBody =>
      'Your AI coach builds a fresh week from your profile and makes it your active program. Your current program stays in My programs, so you can switch back any time.';

  @override
  String get programsAiConfirmAction => 'Create';

  @override
  String get programsAiCreating => 'Your coach is building the program…';

  @override
  String programsAiCreated(String name) {
    return 'New program ready: $name';
  }

  @override
  String programsActionFailed(String error) {
    return 'That didn\'t work: $error';
  }

  @override
  String get programEditorNewTitle => 'New program';

  @override
  String get programEditorEditTitle => 'Edit program';

  @override
  String get programEditorName => 'Program name';

  @override
  String get programEditorDefaultName => 'My program';

  @override
  String get programEditorSaved => 'Program saved';

  @override
  String get programEditorNeedsTraining => 'Add at least one training day';

  @override
  String get programEditorUnsavedTitle => 'Leave without saving?';

  @override
  String get programEditorLeave => 'Leave';

  @override
  String get programEditorKeepEditing => 'Keep editing';

  @override
  String programEditorExercises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercises',
      one: '1 exercise',
      zero: 'No exercises yet',
    );
    return '$_temp0';
  }

  @override
  String get programEditorRestDay => 'Rest day';

  @override
  String get dayEditorName => 'Workout name';

  @override
  String get dayEditorDefaultName => 'Workout';

  @override
  String get dayEditorDuration => 'Session length';

  @override
  String get dayEditorAddExercise => 'Add exercise';

  @override
  String get dayEditorReorderHint => 'Hold and drag to reorder';

  @override
  String get exercisePickerSearch => 'Search exercises';

  @override
  String get exercisePickerAll => 'All';

  @override
  String exercisePickerCustom(String name) {
    return 'Add “$name”';
  }

  @override
  String get exerciseEditorSets => 'Sets';

  @override
  String get exerciseEditorReps => 'Reps';

  @override
  String get exerciseEditorSeconds => 'Seconds';

  @override
  String get exerciseEditorWeight => 'Weight';

  @override
  String get exerciseEditorRest => 'Rest';

  @override
  String exerciseEditorRestValue(int seconds) {
    return '$seconds s';
  }

  @override
  String get exerciseEditorRemove => 'Remove exercise';

  @override
  String get paywallFeaturePhoto => 'Snap your plate, get calories and macros';

  @override
  String get paywallFeatureWeeklyReview => 'A weekly review from your coach';

  @override
  String paywallFeatureChat(int premium, int free) {
    return '$premium coach messages a day instead of $free';
  }

  @override
  String get paywallPlanYearly => 'Yearly';

  @override
  String get paywallPlanMonthly => 'Monthly';

  @override
  String get paywallPlanWeekly => 'Weekly';

  @override
  String paywallPricePerYear(String price) {
    return '$price / year';
  }

  @override
  String paywallPricePerMonth(String price) {
    return '$price / month';
  }

  @override
  String paywallPricePerWeek(String price) {
    return '$price / week';
  }

  @override
  String paywallMonthlyEquivalent(String price) {
    return 'Works out to $price a month';
  }

  @override
  String paywallSave(int percent) {
    return 'Save $percent%';
  }

  @override
  String paywallTrialButton(int days) {
    return 'Try $days days free';
  }

  @override
  String paywallTrialNote(int days, String price) {
    return '$days days free, then $price.';
  }

  @override
  String get paywallWelcome => 'You\'re on Premium now.';

  @override
  String photoFreeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count free photos today',
      one: '1 free photo today',
      zero: 'Today\'s free photo is used up',
    );
    return '$_temp0';
  }

  @override
  String aiChatFreeLimitReached(int premium) {
    return 'That\'s your free messages for today. Premium gives you $premium a day.';
  }

  @override
  String get premiumSeePlans => 'See Premium';

  @override
  String get aiConsentTitle => 'Share data with Google\'s AI?';

  @override
  String get aiConsentIntro =>
      'GainStack\'s AI features run on Google Gemini. When you use one, this is sent to Google:';

  @override
  String get aiConsentItemMeals => 'Meal photos and descriptions';

  @override
  String get aiConsentItemChat => 'Your messages to the coach';

  @override
  String get aiConsentItemProfile =>
      'For programs: age, gender, height, weight, goal, training preferences and equipment';

  @override
  String get aiConsentItemProgress =>
      'For the weekly review: a summary of your calories, weight trend and workouts';

  @override
  String get aiConsentUse =>
      'Your name and email aren\'t included. Google may use this content to improve its products, and human reviewers may read it. Everything else in the app works without AI, and you can change your mind in Settings.';

  @override
  String get aiConsentAllow => 'Allow';

  @override
  String get aiConsentDecline => 'Not now';

  @override
  String get settingsAiConsent => 'Share data with Google\'s AI';

  @override
  String get progressTabActivity => 'Activity';

  @override
  String historyRange(int days) {
    return '$days days';
  }

  @override
  String get historyCaloriesEaten => 'Calories eaten';

  @override
  String get historyWater => 'Water';

  @override
  String historyDailyAverage(String value) {
    return '$value a day on average';
  }

  @override
  String historyGoalDays(String goal, int count, int total) {
    return 'Goal $goal · reached on $count of $total days';
  }

  @override
  String historyBest(String value) {
    return 'Best: $value';
  }

  @override
  String get historyNoData => 'Nothing logged in this period yet';

  @override
  String get historyHealthPrompt =>
      'Connect Apple Health to see your steps and active calories over time';

  @override
  String get goalsTitle => 'Today\'s goals';

  @override
  String goalsStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-day streak',
      one: '1-day streak',
    );
    return '$_temp0';
  }

  @override
  String get goalsStreakHint =>
      'Days in a row you hit at least 80% of your goals';

  @override
  String get goalsAllDone => 'All done for today. Nice work.';

  @override
  String get goalsAskTitle => 'What\'s your goal for today?';

  @override
  String get goalsAskBody =>
      'Add your own on top of the ones the app tracks for you.';

  @override
  String get goalsAdd => 'Add a goal';

  @override
  String get goalsSkip => 'Not today';

  @override
  String get goalsAddHint => 'e.g. 100 squats, no sugar';

  @override
  String get goalsRecent => 'From recent days';

  @override
  String get goalWorkout => 'Finish today\'s workout';

  @override
  String goalSteps(String steps) {
    return 'Walk $steps steps';
  }

  @override
  String goalWater(String liters) {
    return 'Drink $liters L of water';
  }

  @override
  String goalProtein(int grams) {
    return 'Eat $grams g of protein';
  }

  @override
  String goalMeals(int count) {
    return 'Log $count meals';
  }

  @override
  String historyOnTargetDays(String goal, int count, int total) {
    return 'Goal $goal ± 10% · on target $count of $total days';
  }

  @override
  String get feedbackSubject => 'GainStack feedback';

  @override
  String feedbackBody(String version, String os, String language) {
    return 'Tell us what\'s working, what isn\'t, or what you\'d like to see:\n\n\n\n---\nApp $version · $os · $language';
  }

  @override
  String feedbackNoMailApp(String email) {
    return 'No mail app set up. Write to us at $email';
  }

  @override
  String get feedbackCopy => 'Copy';

  @override
  String get goalsTodayOnly => 'Today only';

  @override
  String get goalsEveryDay => 'Every day';

  @override
  String get goalsEveryDayHint =>
      'It\'ll be on your list every day until you remove it.';

  @override
  String goalsStopTitle(String title) {
    return 'Stop “$title” coming back every day?';
  }

  @override
  String get goalsStopBody =>
      'It leaves your list from today. Past days still count for your streak.';

  @override
  String get goalsStop => 'Stop';

  @override
  String get goalsAskTitleExtra => 'Anything extra for today?';

  @override
  String get editEntryTitle => 'Edit food';

  @override
  String get editEntryName => 'Name';

  @override
  String get editEntryAmount => 'Amount (g)';

  @override
  String get editEntryMeal => 'Meal';

  @override
  String get editEntryDelete => 'Remove from log';

  @override
  String activeWorkoutEndExercise(int done, int total) {
    return 'Finish this exercise ($done/$total sets)';
  }

  @override
  String get activeWorkoutExercisesHint => 'Tap any exercise to do it now.';

  @override
  String get activeWorkoutDoNow => 'Do now';

  @override
  String get activeWorkoutSkipped => 'Skipped';

  @override
  String get rewardedAdUnavailable =>
      'No video available right now. Try again in a bit.';

  @override
  String aiChatWatchAdForMessages(int count) {
    return 'Watch a video: +$count messages';
  }

  @override
  String get photoFreeUsedUp => 'You\'ve used today\'s free photo';

  @override
  String get photoWatchAdForOne => 'Watch a video for 1 more scan';

  @override
  String weightChangeSince(String change, String date) {
    return '$change since $date';
  }

  @override
  String weightToGoal(String amount) {
    return '$amount to goal';
  }

  @override
  String get weightGoalReached => 'Goal reached';

  @override
  String get activeWorkoutSwap => 'Swap';

  @override
  String activeWorkoutSwapTitle(String exercise) {
    return 'Do this instead of $exercise';
  }

  @override
  String get activeWorkoutAddExercise => 'Add an exercise';

  @override
  String get homeOtherWorkout => 'Do a different workout';

  @override
  String get workoutPickerTitle => 'What are you training today?';

  @override
  String get workoutPickerMissed => 'Missed';

  @override
  String get workoutPickerDone => 'Done';

  @override
  String get workoutPickerFree => 'Free workout';

  @override
  String get workoutPickerFreeHint => 'Pick exercises as you go';

  @override
  String get workoutPickerFirstExercise => 'Pick your first exercise';

  @override
  String get mealPlanTitle => 'Meal plan';

  @override
  String get mealPlansTitle => 'My meal plans';

  @override
  String get mealPlanManage => 'See week';

  @override
  String get mealPlanNothingPlanned => 'Nothing planned for this day.';

  @override
  String get mealPlanStartTitle => 'Plan your week of meals';

  @override
  String get mealPlanStartBody =>
      'Tick each meal as you eat it and it\'s logged for you.';

  @override
  String mealPlanEaten(int done, int total) {
    return '$done of $total eaten';
  }

  @override
  String mealPlanMealMacros(int kcal, int protein) {
    return '$kcal kcal · $protein g protein';
  }

  @override
  String get mealPlanSaveFailed =>
      'That couldn\'t be saved. Check your connection and try again.';

  @override
  String get mealPlanAiTitle => 'Your week, planned';

  @override
  String get mealPlanAiBody =>
      'Built around your calorie and macro targets, with more carbs on training days.';

  @override
  String get mealPlanAiMealsPerDay => 'Meals a day';

  @override
  String get mealPlanAiAvoid => 'Leave out';

  @override
  String get mealPlanAiAvoidHint => 'Peanuts, fish, lactose…';

  @override
  String get mealPlanAiWishes => 'Anything else?';

  @override
  String get mealPlanAiWishesHint =>
      'Quick breakfasts, cheap, cook once for two days…';

  @override
  String get mealPlanAiAllergyNote =>
      'If you have an allergy, check every ingredient yourself. The AI can make mistakes.';

  @override
  String get mealPlanAiCreate => 'Create my plan';

  @override
  String get mealPlanAiCreating =>
      'Writing your week of meals. This can take up to a minute.';

  @override
  String get mealPlanAiFailed =>
      'The plan couldn\'t be created. Try again in a minute.';

  @override
  String get mealPlanUse => 'Use this plan';

  @override
  String mealPlanSwitched(String name) {
    return 'You\'re now following $name';
  }

  @override
  String get mealPlanDeleteTitle => 'Delete this meal plan?';

  @override
  String get mealPlanDeleteBody =>
      'Meals you\'ve already ticked stay in your diary.';

  @override
  String mealPlanAverage(String kcal) {
    return '$kcal kcal a day';
  }

  @override
  String get mealPlanDefaultName => 'My meal plan';

  @override
  String get mealPlanNewTitle => 'New meal plan';

  @override
  String get mealPlanName => 'Plan name';

  @override
  String get mealPlanAddMeal => 'Add a meal';

  @override
  String get mealPlanCopyDay => 'Copy this day to others';

  @override
  String mealPlanCopyTitle(String day) {
    return 'Copy $day to';
  }

  @override
  String get mealPlanCopyBody => 'This replaces what\'s planned on those days.';

  @override
  String get mealPlanCopyAction => 'Copy';

  @override
  String mealPlanCopied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copied to $count days',
      one: 'Copied to 1 day',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanNeedsMeals => 'Add at least one meal first';

  @override
  String get mealPlanSaved => 'Meal plan saved';

  @override
  String get mealPlanNotFound => 'This plan no longer exists';

  @override
  String get aiConsentItemMealPlans =>
      'For meal plans: calorie and macro targets, diet, foods to leave out and your requests';

  @override
  String get consistencyLegendWorkout => 'Workout';

  @override
  String get consistencyLegendMissed => 'Missed';

  @override
  String get consistencyLegendMeals => 'Meals';

  @override
  String get consistencyTapDay => 'Tap a day to see what you did';

  @override
  String get consistencyProgram => 'Program';

  @override
  String consistencyProgramDetail(int done, int planned) {
    return '$done of $planned workouts';
  }

  @override
  String get consistencyNoProgram => 'Nothing planned yet this month';

  @override
  String consistencyMealsDetail(int done, int planned) {
    return '$done of $planned meals';
  }

  @override
  String get consistencyNoMealPlan => 'No meal plan this month';

  @override
  String get consistencyWorkouts => 'Workouts';

  @override
  String get consistencyRecords => 'Records';

  @override
  String get consistencyVolumeTitle => 'Weight lifted, week by week';

  @override
  String consistencyVolumeWeek(String amount) {
    return '$amount this week';
  }

  @override
  String get dayDetailWorkout => 'Workout';

  @override
  String get dayDetailNutrition => 'Nutrition';

  @override
  String get dayDetailNoWorkout => 'No workout logged';

  @override
  String dayDetailPlanned(String name) {
    return 'Your program had $name on this day.';
  }

  @override
  String get dayDetailRest => 'Nothing was missed on this day.';

  @override
  String get dayDetailLifted => 'Lifted';

  @override
  String get dayDetailSetsDone => 'Sets';

  @override
  String dayDetailMinutes(int count) {
    return '$count min';
  }

  @override
  String dayDetailFollowed(int percent, int done, int planned) {
    return '$percent% of the program · $done of $planned sets';
  }

  @override
  String get dayDetailSkipped => 'Not done';

  @override
  String dayDetailSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sets',
      one: '1 set',
    );
    return '$_temp0';
  }

  @override
  String get dayDetailNotInPlan => 'Not in the program';

  @override
  String dayDetailSetsShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sets short',
      one: '1 set short',
    );
    return '$_temp0';
  }

  @override
  String get dayDetailEaten => 'What you ate';

  @override
  String get dayDetailNothingLogged => 'No food was logged on this day.';

  @override
  String get pastWorkoutAdd => 'I trained this day';

  @override
  String get pastWorkoutTitle => 'Which workout did you do?';

  @override
  String get pastWorkoutConfirm =>
      'Every set will be logged with the weights and reps in your program.';

  @override
  String get dayDetailStandIn => 'Swapped in';

  @override
  String get measurementsHistory => 'By date';

  @override
  String get measurementsNoChange => 'No change';

  @override
  String measurementsLast(String value) {
    return 'Last: $value';
  }

  @override
  String get measurementsEditTitle => 'Edit measurements';

  @override
  String measurementsInvalid(String name) {
    return 'Check the number for $name.';
  }

  @override
  String get measurementsNothingEntered => 'Enter at least one measurement.';

  @override
  String get measurementsDeleteTitle => 'Delete the measurements of this date?';

  @override
  String get measurementShoulders => 'Shoulders';

  @override
  String get measurementForearm => 'Forearm';

  @override
  String get measurementCalf => 'Calf';

  @override
  String get workoutDoneToday => 'Done today';

  @override
  String workoutDoneOn(String day) {
    return 'Done on $day';
  }

  @override
  String get workoutSeeResult => 'See how it went';

  @override
  String get workoutDoAgain => 'Do it again';

  @override
  String setRepsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reps',
      one: '1 rep',
    );
    return '$_temp0';
  }

  @override
  String get settingsCredits => 'Credits';

  @override
  String get creditsPhotosTitle => 'Exercise photos';

  @override
  String get creditsPhotosBody =>
      'From the wger.de community, under Creative Commons licenses. Open a photo to see who made it and its license. Photos are scaled and cropped to fit.';

  @override
  String get creditsFoodTitle => 'Packaged food data';

  @override
  String get creditsFoodBody =>
      'Contains information from Open Food Facts, made available under the Open Database License (ODbL).';

  @override
  String get creditsOpenSourceTitle => 'Open-source software';

  @override
  String get creditsOpenSourceBody =>
      'Licenses of the libraries and fonts used in the app';

  @override
  String photoCredit(String author, String license) {
    return 'Photo: $author, $license';
  }

  @override
  String get foodGroupGrains => 'Grains';

  @override
  String get foodGroupProtein => 'Protein';

  @override
  String get foodGroupDairy => 'Dairy';

  @override
  String get foodGroupVegetables => 'Vegetables';

  @override
  String get foodGroupFruit => 'Fruit';

  @override
  String get foodGroupMeals => 'Meals';

  @override
  String get foodGroupSweets => 'Sweets';

  @override
  String get foodGroupDrinks => 'Drinks';

  @override
  String get settingsAppSection => 'App';
}
