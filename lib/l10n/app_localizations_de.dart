// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'GainStack';

  @override
  String get settingsScreenTitle => 'Einstellungen';

  @override
  String get authSignUpTitle => 'Konto erstellen';

  @override
  String get authSignInTitle => 'Willkommen zurück';

  @override
  String get authSignUpSubtitle =>
      'Erstelle ein Konto, dann stellen wir gemeinsam deinen Plan auf.';

  @override
  String get authSignInSubtitle =>
      'Melde dich an und mach da weiter, wo du aufgehört hast.';

  @override
  String get authContinueWithApple => 'Weiter mit Apple';

  @override
  String get authContinueWithGoogle => 'Weiter mit Google';

  @override
  String get authOrWithEmail => 'oder mit E-Mail';

  @override
  String get authEmailHint => 'E-Mail';

  @override
  String get authPasswordHint => 'Passwort';

  @override
  String get authSignUpButton => 'Registrieren';

  @override
  String get authSignInButton => 'Anmelden';

  @override
  String get authSwitchToSignIn => 'Schon ein Konto? Anmelden';

  @override
  String get authSwitchToSignUp => 'Neu hier? Konto erstellen';

  @override
  String get authForgotPassword => 'Passwort vergessen?';

  @override
  String get authResetPasswordTitle => 'Passwort zurücksetzen';

  @override
  String get authResetPasswordMessage =>
      'Gib deine E-Mail ein, wir schicken dir einen Link zum Zurücksetzen.';

  @override
  String get authResetPasswordSend => 'Link senden';

  @override
  String get authResetPasswordSent =>
      'Falls die E-Mail registriert ist, wurde ein Link verschickt.';

  @override
  String get authResetPasswordFailed =>
      'Der Link konnte nicht gesendet werden. Bitte versuch es erneut.';

  @override
  String get authNewPasswordTitle => 'Neues Passwort festlegen';

  @override
  String get authNewPasswordHint => 'Neues Passwort';

  @override
  String get authNewPasswordButton => 'Passwort aktualisieren';

  @override
  String get authNewPasswordSuccess => 'Passwort aktualisiert.';

  @override
  String get onboardingContinue => 'Weiter';

  @override
  String get onboardingWelcomeHeadline =>
      'Training und Ernährung in einem Plan.';

  @override
  String get onboardingWelcomeSubtitle =>
      'Ein paar kurze Fragen, dann erstellen wir ein Programm und ein Kalorienziel, die zu dir passen.';

  @override
  String get onboardingGetStarted => 'Los geht\'s';

  @override
  String get onboardingNameTitle => 'Wie sollen wir dich nennen?';

  @override
  String get onboardingNameHint => 'Dein Name';

  @override
  String get onboardingGenderTitle => 'Was ist dein Geschlecht?';

  @override
  String get onboardingGenderMale => 'Männlich';

  @override
  String get onboardingGenderFemale => 'Weiblich';

  @override
  String get onboardingGenderUnspecified => 'Keine Angabe';

  @override
  String get onboardingAgeTitle => 'Wie alt bist du?';

  @override
  String get onboardingHeightTitle => 'Deine Größe (cm)';

  @override
  String get onboardingWeightTitle => 'Dein Gewicht (kg)';

  @override
  String get onboardingTargetWeightTitle => 'Zielgewicht (kg)';

  @override
  String get onboardingFitnessLevelTitle => 'Wie fit bist du?';

  @override
  String get fitnessBeginnerLabel => 'Anfänger';

  @override
  String get fitnessBeginnerSubtitle => 'Lerne die Grundübungen (0–1 Jahr)';

  @override
  String get fitnessIntermediateLabel => 'Fortgeschritten';

  @override
  String get fitnessIntermediateSubtitle => 'Trainiere regelmäßig (1–3 Jahre)';

  @override
  String get fitnessAdvancedLabel => 'Erfahren';

  @override
  String get fitnessAdvancedSubtitle =>
      'Schweres Training & Periodisierung (3+ Jahre)';

  @override
  String get onboardingPrimaryGoalTitle => 'Was ist dein Hauptziel?';

  @override
  String get goalLoseWeight => 'Abnehmen';

  @override
  String get goalBuildMuscle => 'Muskeln aufbauen';

  @override
  String get goalLoseFat => 'Fett verlieren';

  @override
  String get goalMaintainFitness => 'Fit bleiben';

  @override
  String get onboardingDaysPerWeekTitle =>
      'An wie vielen Tagen pro Woche willst du trainieren?';

  @override
  String get onboardingMostPopular => 'Am häufigsten gewählt';

  @override
  String get onboardingDurationTitle => 'Wie lang sollen deine Workouts sein?';

  @override
  String onboardingDurationMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get onboardingLocationTitle => 'Wo trainierst du?';

  @override
  String get locationGym => 'Studio';

  @override
  String get locationHome => 'Zuhause';

  @override
  String get locationBoth => 'Beides';

  @override
  String get onboardingEquipmentLabel => 'Ausrüstung';

  @override
  String get onboardingActivityLevelTitle => 'Wie aktiv bist du im Alltag?';

  @override
  String get activitySedentaryLabel => 'Wenig aktiv';

  @override
  String get activitySedentarySubtitle => 'Bürojob, wenig Bewegung';

  @override
  String get activityModeratelyActiveLabel => 'Mäßig aktiv';

  @override
  String get activityModeratelyActiveSubtitle => '~7.500 Schritte/Tag';

  @override
  String get activityVeryActiveLabel => 'Sehr aktiv';

  @override
  String get activityVeryActiveSubtitle =>
      '10.000+ Schritte/Tag, körperliche Arbeit';

  @override
  String get onboardingNutritionPrefTitle => 'Wie ernährst du dich?';

  @override
  String get nutritionStandard => 'Standard';

  @override
  String get nutritionHighProtein => 'Proteinreich';

  @override
  String get nutritionKeto => 'Ketogen';

  @override
  String get nutritionVegetarian => 'Vegetarisch';

  @override
  String get nutritionVegan => 'Vegan';

  @override
  String get onboardingCalculatingLine1 =>
      'Dein Kalorienbedarf wird berechnet…';

  @override
  String get onboardingCalculatingLine2 => 'Dein Wochenprogramm wird erstellt…';

  @override
  String onboardingPlanReadyTitle(String name) {
    return '$name, dein Plan ist fertig';
  }

  @override
  String get onboardingDefaultName => 'Sportler';

  @override
  String get onboardingDailyCalories => 'Tägliche Kalorien';

  @override
  String get macroProtein => 'Protein';

  @override
  String get macroCarbs => 'Kohlenhydrate';

  @override
  String get macroFat => 'Fett';

  @override
  String onboardingDaysPerWeekProgram(int days) {
    return '$days Tage pro Woche';
  }

  @override
  String get onboardingPlanTagline => 'Kraft und Körperzusammensetzung';

  @override
  String get onboardingStartMyPlan => 'Plan starten';

  @override
  String get homeGreetingMorning => 'Guten Morgen';

  @override
  String get homeGreetingAfternoon => 'Guten Tag';

  @override
  String get homeGreetingEvening => 'Guten Abend';

  @override
  String get homeDefaultAthleteName => 'Sportler';

  @override
  String homeCaloriesLeft(int count) {
    return 'noch $count';
  }

  @override
  String get homeTodaysWorkoutLabel => 'HEUTIGES WORKOUT';

  @override
  String get homeRestDayMessage => 'Ruhetag. Erholung gehört zum Plan.';

  @override
  String get homeNoWorkoutPlanned => 'Noch kein Workout geplant.';

  @override
  String homeWorkoutSummary(int minutes, int count) {
    return '$minutes Min. · $count Übungen';
  }

  @override
  String get homeStartWorkout => 'Workout starten';

  @override
  String get homeWeightGoalLabel => 'GEWICHTSZIEL';

  @override
  String homeWeightRemaining(String weight) {
    return 'Noch $weight';
  }

  @override
  String get homeQuickActionAddMeal => 'Mahlzeit';

  @override
  String get homeQuickActionLogWeight => 'Gewicht';

  @override
  String get homeQuickActionViewProgress => 'Fortschritt';

  @override
  String genericError(String error) {
    return 'Fehler: $error';
  }

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get weekdayMonday => 'Montag';

  @override
  String get weekdayTuesday => 'Dienstag';

  @override
  String get weekdayWednesday => 'Mittwoch';

  @override
  String get weekdayThursday => 'Donnerstag';

  @override
  String get weekdayFriday => 'Freitag';

  @override
  String get weekdaySaturday => 'Samstag';

  @override
  String get weekdaySunday => 'Sonntag';

  @override
  String get workoutsScreenTitle => 'Diese Woche';

  @override
  String get workoutsAiUpdateTooltip => 'Neues Programm mit KI';

  @override
  String workoutsAiUpdateFailedSnackbar(String error) {
    return 'Die KI konnte das Programm nicht erstellen: $error';
  }

  @override
  String workoutsFailedToLoad(String error) {
    return 'Programm konnte nicht geladen werden: $error';
  }

  @override
  String get workoutsOnboardingCta =>
      'Schließ die Einrichtung ab, um dein Wochenprogramm zu erstellen.';

  @override
  String get workoutsCreateMyPlan => 'Plan erstellen';

  @override
  String get activeWorkoutNoExercises => 'Keine Übungen für diesen Tag.';

  @override
  String activeWorkoutExerciseCounter(int current, int total) {
    return 'Übung $current von $total';
  }

  @override
  String activeWorkoutSetCounter(int current, int total) {
    return 'Satz $current von $total';
  }

  @override
  String activeWorkoutTarget(String weight, String reps) {
    return 'Ziel: $weight kg × $reps Wdh.';
  }

  @override
  String get activeWorkoutWeightLabel => 'GEWICHT (KG)';

  @override
  String get activeWorkoutRepsLabel => 'WDH.';

  @override
  String get activeWorkoutSkipExercise => 'Übung überspringen';

  @override
  String get activeWorkoutAddSet => 'Satz hinzufügen';

  @override
  String get activeWorkoutCompleteSet => 'Satz abschließen';

  @override
  String get activeWorkoutEndTitle => 'Workout beenden?';

  @override
  String get activeWorkoutEndContent =>
      'Dein Fortschritt in dieser Einheit geht verloren.';

  @override
  String get activeWorkoutEndConfirm => 'Workout beenden';

  @override
  String get workoutDetailNotFound => 'Workout nicht gefunden';

  @override
  String get workoutDetailStartButton => 'Workout starten';

  @override
  String get workoutSummarySessionNotFound => 'Einheit nicht gefunden';

  @override
  String get workoutSummaryComplete => 'Workout abgeschlossen';

  @override
  String get workoutSummaryDuration => 'Dauer';

  @override
  String get workoutSummaryTotalVolume => 'Gesamtvolumen';

  @override
  String get workoutSummarySetsCompleted => 'Sätze';

  @override
  String get workoutSummaryEstCalories => 'Geschätzte kcal';

  @override
  String workoutSummaryNewPr(String weight, String reps) {
    return 'Neue Bestleistung: $weight × $reps';
  }

  @override
  String get workoutSummaryEncouragement =>
      'Gute Einheit. Jeder erfasste Satz macht den Plan für nächste Woche genauer.';

  @override
  String get workoutSummaryFinish => 'Fertig';

  @override
  String get commonAdd => 'Hinzufügen';

  @override
  String get nutritionToday => 'Heute';

  @override
  String nutritionCaloriesProgress(int consumed, int goal) {
    return '$consumed / $goal kcal';
  }

  @override
  String get mealTypeBreakfast => 'Frühstück';

  @override
  String get mealTypeLunch => 'Mittagessen';

  @override
  String get mealTypeDinner => 'Abendessen';

  @override
  String get mealTypeSnack => 'Snack';

  @override
  String foodLoggerTitle(String mealType) {
    return 'Zu $mealType hinzufügen';
  }

  @override
  String get foodLoggerSearchTab => 'Suchen';

  @override
  String get foodLoggerQuickAddTab => 'Schnell hinzufügen';

  @override
  String get foodLoggerSearchHint => 'Lebensmittel oder Marke suchen...';

  @override
  String get barcodeScannerTitle => 'Barcode scannen';

  @override
  String get barcodeScannerHint =>
      'Richte die Kamera auf den Barcode eines Produkts';

  @override
  String get barcodeScannerNotFound =>
      'Zu diesem Barcode wurde kein Produkt gefunden.';

  @override
  String get aiChatTitle => 'KI-Coach';

  @override
  String get aiChatInputHint => 'Frag zu Training, Ernährung oder Erholung';

  @override
  String get aiChatEmptyState =>
      'Frag mich alles zu Training, Ernährung oder Erholung.';

  @override
  String aiChatRemainingToday(int count) {
    return 'Heute noch $count Nachrichten';
  }

  @override
  String get aiChatLimitReached =>
      'Das war das Nachrichtenlimit für heute. Morgen geht\'s weiter.';

  @override
  String healthConnectPrompt(String app) {
    return 'Verbinde $app, um Schritte und verbrannte Kalorien zu sehen';
  }

  @override
  String get healthStepsLabel => 'Schritte';

  @override
  String get healthCaloriesBurnedLabel => 'Aktive kcal';

  @override
  String get achievementsTitle => 'Erfolge';

  @override
  String achievementsUnlockedCount(int unlocked, int total) {
    return '$unlocked/$total freigeschaltet';
  }

  @override
  String get achievementFirstWorkoutTitle => 'Erster Schritt';

  @override
  String get achievementFirstWorkoutDesc => 'Schließ dein erstes Workout ab';

  @override
  String get achievementWorkout5Title => 'Auf dem Weg';

  @override
  String get achievementWorkout5Desc => 'Schließ 5 Workouts ab';

  @override
  String get achievementWorkout25Title => 'Drangeblieben';

  @override
  String get achievementWorkout25Desc => 'Schließ 25 Workouts ab';

  @override
  String get achievementWorkout100Title => 'Hunderter-Club';

  @override
  String get achievementWorkout100Desc => 'Schließ 100 Workouts ab';

  @override
  String get achievementFirstPrTitle => 'Neue Bestleistung';

  @override
  String get achievementFirstPrDesc =>
      'Stell deine erste persönliche Bestleistung auf';

  @override
  String get achievementStreak3Title => 'Im Flow';

  @override
  String get achievementStreak3Desc => '3 Tage Trainingsserie';

  @override
  String get achievementStreak7Title => 'Eine starke Woche';

  @override
  String get achievementStreak7Desc => '7 Tage Trainingsserie';

  @override
  String get achievementStreak30Title => 'Nicht zu stoppen';

  @override
  String get achievementStreak30Desc => '30 Tage Trainingsserie';

  @override
  String get achievementWeightLogged5Title => 'Am Ball';

  @override
  String get achievementWeightLogged5Desc => 'Trag dein Gewicht 5-mal ein';

  @override
  String get achievementWeightLogged30Title => 'Datenprofi';

  @override
  String get achievementWeightLogged30Desc => 'Trag dein Gewicht 30-mal ein';

  @override
  String get waterCardTitle => 'Wasser';

  @override
  String waterCardAmount(int consumed, int goal) {
    return '$consumed/$goal ml';
  }

  @override
  String get foodLoggerNoResultsTitle => 'Keine Ergebnisse';

  @override
  String get foodLoggerNoResultsMessage => 'Versuch einen anderen Suchbegriff.';

  @override
  String foodLoggerNutritionSummary(
      String kcal, String protein, String carbs, String fat) {
    return '$kcal kcal / 100 g • E:$protein g K:$carbs g F:$fat g';
  }

  @override
  String foodLoggerQuantitySummary(
      String kcal, String protein, String carbs, String fat) {
    return '$kcal kcal — E: $protein g, K: $carbs g, F: $fat g';
  }

  @override
  String get foodLoggerAiHint =>
      'z. B. 3 Eier, 100 g Reis, eine Handvoll Mandeln';

  @override
  String get foodLoggerAiFillButton => 'Mit KI ausfüllen';

  @override
  String get foodLoggerAiParsing => 'Wird ausgewertet...';

  @override
  String get foodLoggerOrManualEntry => 'oder manuell eingeben';

  @override
  String foodLoggerAiParseFailedSnackbar(String error) {
    return 'Die KI konnte die Mahlzeit nicht auswerten: $error';
  }

  @override
  String get quickAddCaloriesLabel => 'Kalorien';

  @override
  String get quickAddProteinLabel => 'Protein (g)';

  @override
  String get quickAddCarbsLabel => 'Kohlenhydrate (g)';

  @override
  String get quickAddFatLabel => 'Fett (g)';

  @override
  String get quickAddEntryDefaultName => 'Schnell hinzugefügt';

  @override
  String get progressScreenTitle => 'Fortschritt';

  @override
  String get progressTabWeight => 'Gewicht';

  @override
  String get progressTabStrength => 'Kraft';

  @override
  String get progressTabConsistency => 'Beständigkeit';

  @override
  String get progressTabMeasurements => 'Maße';

  @override
  String get progressWeightChartTitle => 'Gewicht';

  @override
  String get progressStrengthEmptyTitle => 'Noch keine Kraftdaten';

  @override
  String get progressStrengthEmptyMessage =>
      'Schließ ein Workout ab, um dein geschätztes 1RM zu verfolgen.';

  @override
  String progressStrengthChartTitle(String exercise) {
    return '$exercise';
  }

  @override
  String get progressCurrentStreak => 'Aktuelle Serie';

  @override
  String get progressLongestStreak => 'Längste Serie';

  @override
  String get progressConsistencyLabel => 'Beständigkeit';

  @override
  String get measurementWaist => 'Taille';

  @override
  String get measurementNeck => 'Hals';

  @override
  String get measurementHip => 'Hüfte';

  @override
  String get measurementChest => 'Brust';

  @override
  String get measurementBiceps => 'Bizeps';

  @override
  String get measurementThigh => 'Oberschenkel';

  @override
  String get measurementsBodyFatHint =>
      'Trag Taillen- und Halsumfang ein, um deinen Körperfettanteil zu sehen.';

  @override
  String measurementsBodyFatLabel(String category) {
    return 'Körperfett · $category';
  }

  @override
  String get bodyFatCategoryEssential => 'Essenzielles Fett';

  @override
  String get bodyFatCategoryAthletic => 'Athletisch';

  @override
  String get bodyFatCategoryFitness => 'Fit';

  @override
  String get bodyFatCategoryAverage => 'Durchschnitt';

  @override
  String get bodyFatCategoryHigh => 'Hoch';

  @override
  String get measurementsAddButton => 'Maß hinzufügen';

  @override
  String get measurementsEmptyTitle => 'Noch keine Maße';

  @override
  String get measurementsEmptyMessage =>
      'Füg dein erstes Maß hinzu, um mit dem Tracking zu beginnen.';

  @override
  String measurementsChartTitle(String measurement) {
    return '$measurement (cm)';
  }

  @override
  String get measurementsSheetTitle => 'Maß hinzufügen';

  @override
  String measurementsFieldHint(String measurement) {
    return '$measurement (cm)';
  }

  @override
  String get commonSave => 'Speichern';

  @override
  String get profileScreenTitle => 'Profil';

  @override
  String profileLoadError(String error) {
    return 'Profil konnte nicht geladen werden: $error';
  }

  @override
  String get profileEmptyTitle => 'Noch kein Profil';

  @override
  String get profileEmptyMessage =>
      'Schließ die Einrichtung ab, um dein Profil anzulegen.';

  @override
  String get bioAge => 'Alter';

  @override
  String get bioHeight => 'Größe';

  @override
  String get bioWeight => 'Gewicht';

  @override
  String get bioLevel => 'Level';

  @override
  String get profileGoalsTile => 'Ziele';

  @override
  String get profileSignOut => 'Abmelden';

  @override
  String get goalsEmptyTitle => 'Keine Ziele festgelegt';

  @override
  String get goalsEmptyMessage =>
      'Schließ die Einrichtung ab, um deine Ziele festzulegen.';

  @override
  String get goalsCurrentLabel => 'Aktuell';

  @override
  String get goalsTargetLabel => 'Ziel';

  @override
  String get goalsRemainingLabel => 'Verbleibend';

  @override
  String get goalsWeeklyWorkoutLabel => 'WORKOUTS PRO WOCHE';

  @override
  String get goalsDailyCalorieLabel => 'KALORIEN PRO TAG';

  @override
  String get goalsProteinLabel => 'PROTEIN PRO TAG';

  @override
  String get settingsWorkoutSection => 'Training';

  @override
  String get settingsDefaultRestTime => 'Standard-Pausenzeit';

  @override
  String get settingsAutoStartNextSet => 'Nächsten Satz automatisch starten';

  @override
  String get settingsWeightUnit => 'Gewichtseinheit';

  @override
  String get settingsDistanceUnit => 'Entfernungseinheit';

  @override
  String get settingsSound => 'Ton';

  @override
  String get settingsHaptics => 'Vibration';

  @override
  String get settingsCountdownBeep => 'Countdown-Ton (3-2-1)';

  @override
  String get settingsNutritionSection => 'Ernährung';

  @override
  String get settingsAutoCalculateTargets =>
      'Ziele automatisch berechnen (TDEE)';

  @override
  String get settingsFoodDatabase => 'Lebensmitteldatenbank';

  @override
  String get settingsFoodDbGlobal => 'Global (alle)';

  @override
  String get settingsFoodDbTurkey => 'Türkei';

  @override
  String get settingsFoodDbGermany => 'Deutschland';

  @override
  String get settingsFoodDbUK => 'Vereinigtes Königreich';

  @override
  String get settingsFoodDbUS => 'Vereinigte Staaten';

  @override
  String get settingsFoodDbFrance => 'Frankreich';

  @override
  String settingsManualMacroEditing(
      String calories, String protein, String carbs, String fat) {
    return 'Makros manuell: Kalorien $calories · Protein $protein g · Kohlenhydrate $carbs g · Fett $fat g';
  }

  @override
  String get settingsNotificationsSection => 'Benachrichtigungen';

  @override
  String get settingsEnableNotifications => 'Erinnerungen';

  @override
  String get settingsAppearanceSection => 'Sprache';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String get settingsAccountSection => 'Konto & Support';

  @override
  String get muscleGroupChest => 'Brust';

  @override
  String get muscleGroupBack => 'Rücken';

  @override
  String get muscleGroupShoulders => 'Schultern';

  @override
  String get muscleGroupBiceps => 'Bizeps';

  @override
  String get muscleGroupTriceps => 'Trizeps';

  @override
  String get muscleGroupLegs => 'Beine';

  @override
  String get muscleGroupGlutes => 'Gesäß';

  @override
  String get muscleGroupCore => 'Rumpf';

  @override
  String get muscleGroupCardio => 'Cardio';

  @override
  String get muscleGroupFullBody => 'Ganzkörper';

  @override
  String get settingsSubscription => 'Abo';

  @override
  String get paywallTitle => 'GainStack Premium';

  @override
  String get paywallSubtitle =>
      'Erfasse Mahlzeiten per Foto und lass die KI dein Training und Essen planen.';

  @override
  String get paywallFeatureNoAds => 'Keine Werbung';

  @override
  String get paywallFeatureAiWorkouts =>
      'Trainings- und Ernährungspläne von der KI';

  @override
  String get paywallFeatureAiMeals => 'Mahlzeiten per Texteingabe erfassen';

  @override
  String get paywallSubscribeButton => 'Abonnieren';

  @override
  String get paywallRestoreButton => 'Käufe wiederherstellen';

  @override
  String get paywallUnavailable => 'Abos sind noch nicht verfügbar.';

  @override
  String get paywallAlreadySubscribed =>
      'Du hast Premium. Danke für deine Unterstützung.';

  @override
  String get paywallPurchaseFailed =>
      'Der Kauf konnte nicht abgeschlossen werden. Bitte versuch es erneut.';

  @override
  String get paywallRestoreSuccess => 'Käufe wiederhergestellt.';

  @override
  String get paywallRestoreNone =>
      'Für dieses Konto wurden keine früheren Käufe gefunden.';

  @override
  String get settingsSendFeedback => 'Feedback senden';

  @override
  String get settingsPrivacyPolicy => 'Datenschutzerklärung';

  @override
  String get settingsDeleteAccount => 'Konto löschen';

  @override
  String get settingsDeleteAccountConfirmTitle => 'Konto löschen?';

  @override
  String get settingsDeleteAccountConfirmMessage =>
      'Dein Konto und alle Daten – Workouts, Ernährungseinträge, Fortschritt, alles – werden dauerhaft gelöscht. Das kann nicht rückgängig gemacht werden.';

  @override
  String get settingsDeleteAccountConfirmButton => 'Endgültig löschen';

  @override
  String get settingsDeleteAccountFailed =>
      'Konto konnte nicht gelöscht werden. Bitte versuch es erneut.';

  @override
  String settingsSecondsFormat(int seconds) {
    return '$seconds s';
  }

  @override
  String get mealCardNoItems => 'Noch nichts eingetragen';

  @override
  String get mealCardAddFood => 'Lebensmittel hinzufügen';

  @override
  String workoutCardSummary(int minutes, int count) {
    return '$minutes Min. · $count Übungen';
  }

  @override
  String exerciseCardSetsReps(int sets, int reps) {
    return '$sets × $reps';
  }

  @override
  String exerciseCardLastBest(String value) {
    return 'Zuletzt: $value';
  }

  @override
  String get restTimerLabel => 'Pause';

  @override
  String get restTimerSubtract => '-15 s';

  @override
  String get restTimerSkip => 'Pause überspringen';

  @override
  String get restTimerAdd => '+30 s';

  @override
  String get splashTagline =>
      'Training, Ernährung und Fortschritt an einem Ort.';

  @override
  String get lineChartNoData => 'Noch keine Daten';

  @override
  String get weightLogButton => 'Gewicht eintragen';

  @override
  String get weightFieldHint => 'Gewicht';

  @override
  String get navHome => 'Start';

  @override
  String get navWorkouts => 'Training';

  @override
  String get navNutrition => 'Ernährung';

  @override
  String get navProgress => 'Fortschritt';

  @override
  String get navProfile => 'Profil';

  @override
  String get weekdayInitials => 'M,D,M,D,F,S,S';

  @override
  String get streakLabel => 'Tage in Folge';

  @override
  String get authErrorInvalidCredentials => 'E-Mail oder Passwort ist falsch.';

  @override
  String get authErrorEmailNotConfirmed =>
      'Bestätige zuerst deine E-Mail. Sieh in deinem Posteingang nach.';

  @override
  String get authErrorUserExists =>
      'Für diese E-Mail gibt es schon ein Konto. Versuch dich anzumelden.';

  @override
  String get authErrorWeakPassword =>
      'Das Passwort ist zu schwach. Nutze mindestens 6 Zeichen.';

  @override
  String get authErrorInvalidEmail =>
      'Diese E-Mail-Adresse sieht nicht richtig aus.';

  @override
  String get authErrorRateLimited =>
      'Zu viele Versuche. Warte eine Minute und versuch es erneut.';

  @override
  String get authErrorNetwork =>
      'Keine Verbindung. Prüf dein Internet und versuch es erneut.';

  @override
  String get authErrorGeneric =>
      'Anmeldung fehlgeschlagen. Bitte versuch es erneut.';

  @override
  String get authErrorMissingFields =>
      'Gib deine E-Mail und dein Passwort ein.';

  @override
  String get authConfirmEmailSent =>
      'Wir haben dir einen Bestätigungslink geschickt. Öffne ihn, um die Registrierung abzuschließen.';

  @override
  String get notifWorkoutTitle => 'Dein Workout wartet';

  @override
  String get notifWorkoutBody =>
      'Heute noch kein Workout eingetragen. Hast du 20 Minuten?';

  @override
  String get notifMealTitle => 'Mahlzeit eintragen';

  @override
  String get notifLunchBody =>
      'Mittagszeit. Trag ein, was du gegessen hast, solange du es noch weißt.';

  @override
  String get notifDinnerBody =>
      'Abendessenszeit. Trag ein, was du gegessen hast, solange du es noch weißt.';

  @override
  String get dayFullBodyA => 'Ganzkörper A';

  @override
  String get dayFullBodyB => 'Ganzkörper B';

  @override
  String get dayFullBodyC => 'Ganzkörper C';

  @override
  String get dayFullBody => 'Ganzkörper';

  @override
  String get dayUpperBodyPower => 'Oberkörper · Kraft';

  @override
  String get dayUpperBodyHypertrophy => 'Oberkörper · Volumen';

  @override
  String get dayUpperBody => 'Oberkörper';

  @override
  String get dayLowerBodyFocus => 'Unterkörper · Kraft';

  @override
  String get dayLowerBody => 'Unterkörper';

  @override
  String get dayPush => 'Push';

  @override
  String get dayPull => 'Pull';

  @override
  String get dayLegsCore => 'Beine & Rumpf';

  @override
  String get dayActiveRecovery => 'Aktive Erholung';

  @override
  String get dayRest => 'Ruhetag';

  @override
  String get programFullBody => 'Ganzkörperprogramm';

  @override
  String get programUpperLower => 'Oberkörper/Unterkörper-Split';

  @override
  String get exBenchPress => 'Bankdrücken';

  @override
  String get exInclineDumbbellPress => 'Schrägbankdrücken mit Kurzhanteln';

  @override
  String get exOverheadPress => 'Schulterdrücken';

  @override
  String get exTricepsPushdown => 'Trizepsdrücken am Kabel';

  @override
  String get exLateralRaise => 'Seitheben';

  @override
  String get exDeadlift => 'Kreuzheben';

  @override
  String get exPullUp => 'Klimmzug';

  @override
  String get exBarbellRow => 'Langhantelrudern';

  @override
  String get exFacePull => 'Face Pull';

  @override
  String get exBicepCurl => 'Bizepscurl';

  @override
  String get exBackSquat => 'Kniebeuge';

  @override
  String get exRomanianDeadlift => 'Rumänisches Kreuzheben';

  @override
  String get exLegPress => 'Beinpresse';

  @override
  String get exWalkingLunge => 'Ausfallschritte im Gehen';

  @override
  String get exPlank => 'Unterarmstütz';

  @override
  String get exGobletSquat => 'Goblet Squat';

  @override
  String get exPushUp => 'Liegestütz';

  @override
  String get exDumbbellRow => 'Kurzhantelrudern';

  @override
  String activeWorkoutLastTime(String value) {
    return 'Letztes Mal: $value';
  }

  @override
  String get activeWorkoutSetHeader => 'SATZ';

  @override
  String get activeWorkoutPreviousHeader => 'ZULETZT';

  @override
  String get activeWorkoutExercisesHeader => 'ÜBUNGEN';

  @override
  String activeWorkoutCurrentSet(int number) {
    return 'Satz $number';
  }

  @override
  String activeWorkoutRestNext(String label) {
    return 'Als Nächstes: $label';
  }

  @override
  String activeWorkoutFinishContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deine $count abgeschlossenen Sätze werden gespeichert.',
      one: 'Dein abgeschlossener Satz wird gespeichert.',
    );
    return '$_temp0';
  }

  @override
  String get activeWorkoutFinishSave => 'Beenden und speichern';

  @override
  String get activeWorkoutDiscard => 'Workout verwerfen';

  @override
  String get activeWorkoutKeepGoing => 'Weitermachen';

  @override
  String get activeWorkoutFinishNow => 'Beenden';

  @override
  String activeWorkoutSetsDone(int done, int total) {
    return '$done/$total Sätze';
  }

  @override
  String workoutSummaryExerciseLine(int sets, String best) {
    String _temp0 = intl.Intl.pluralLogic(
      sets,
      locale: localeName,
      other: '$sets Sätze',
      one: '1 Satz',
    );
    return '$_temp0 · bester $best';
  }

  @override
  String get workoutDetailMuscles => 'Muskeln';

  @override
  String workoutDetailRest(int seconds) {
    return '$seconds s Pause';
  }

  @override
  String get equipmentBarbell => 'Langhantel';

  @override
  String get equipmentDumbbell => 'Kurzhanteln';

  @override
  String get equipmentBench => 'Bank';

  @override
  String get equipmentCable => 'Kabelzug';

  @override
  String get equipmentMachine => 'Geräte';

  @override
  String get equipmentResistanceBand => 'Widerstandsband';

  @override
  String get equipmentBodyweight => 'Körpergewicht';

  @override
  String get equipmentKettlebell => 'Kettlebell';

  @override
  String get aiChatSuggestion1 => 'Wie viel Protein brauche ich am Tag?';

  @override
  String get aiChatSuggestion2 => 'Was sollte ich vor dem Training essen?';

  @override
  String get aiChatSuggestion3 =>
      'Mein Bankdrücken stagniert. Was sollte ich ändern?';

  @override
  String paywallAutoRenewNote(String store) {
    return 'Verlängert sich automatisch bis zur Kündigung. Du kannst jederzeit in den $store-Einstellungen kündigen.';
  }

  @override
  String get paywallTerms => 'Nutzungsbedingungen';

  @override
  String progressionIncreaseWeight(String weight) {
    return 'Heute +$weight. Letztes Mal hast du alle Wiederholungen geschafft';
  }

  @override
  String progressionIncreaseReps(int reps) {
    return 'Heute +$reps Wdh. Letztes Mal saßen alle Sätze';
  }

  @override
  String get progressionRepeat =>
      'Gleiches Gewicht. Schaffe alle Ziel-Wdh., dann geht\'s hoch';

  @override
  String progressionDeload(String weight) {
    return 'Leichter Tag: $weight. Seit 3 Einheiten kein Fortschritt, neu aufbauen';
  }

  @override
  String fuelHeavyDay(String workout, int carbs, int kcal) {
    return '$workout: +$carbs g Kohlenhydrate (+$kcal kcal)';
  }

  @override
  String fuelTrainingDay(int carbs, int kcal) {
    return 'Trainingstag: +$carbs g Kohlenhydrate (+$kcal kcal)';
  }

  @override
  String fuelRestDay(int carbs, int kcal) {
    return 'Ruhetag: −$carbs g Kohlenhydrate (−$kcal kcal)';
  }

  @override
  String get fuelExplainer =>
      'Die heutigen Ziele richten sich nach deinem Training. Die Wochensumme bleibt gleich.';

  @override
  String get fuelPostWorkoutTitle => 'Nach dem Training';

  @override
  String fuelPostWorkoutProtein(int grams) {
    return 'Heute fehlen noch $grams g Protein. Eine gute Regenerationsmahlzeit bringt dich hin.';
  }

  @override
  String get fuelPostWorkoutDone =>
      'Proteinziel erreicht. Die Regeneration läuft.';

  @override
  String get fuelAddMeal => 'Mahlzeit eintragen';

  @override
  String get portionServing => 'Portion';

  @override
  String get portionBowl => 'Schüssel';

  @override
  String get portionLadle => 'Kelle';

  @override
  String get portionSlice => 'Scheibe';

  @override
  String get portionPiece => 'Stück';

  @override
  String get portionGlass => 'Glas';

  @override
  String get portionTbsp => 'EL';

  @override
  String get portionHandful => 'Handvoll';

  @override
  String get portionSkewer => 'Spieß';

  @override
  String get portionWrap => 'Wrap';

  @override
  String get photoLogButton => 'Teller fotografieren';

  @override
  String get photoLogHint =>
      'Die KI erkennt die Gerichte und schätzt die Portionen.';

  @override
  String get photoSourceCamera => 'Kamera';

  @override
  String get photoSourceGallery => 'Mediathek';

  @override
  String get photoAnalyzing => 'Teller wird analysiert…';

  @override
  String get photoNoFood => 'Auf dem Foto wurde kein Essen gefunden.';

  @override
  String get mealReviewTitle => 'Vor dem Hinzufügen prüfen';

  @override
  String get mealReviewSubtitle =>
      'Das sind KI-Schätzungen. Entferne, was nicht stimmt.';

  @override
  String mealReviewAdd(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge hinzufügen',
      one: '1 Eintrag hinzufügen',
    );
    return '$_temp0';
  }

  @override
  String get checkinTitle => 'Wochen-Check-in';

  @override
  String get checkinTraining => 'Training';

  @override
  String checkinSessions(int done, int target) {
    return '$done von $target Trainings';
  }

  @override
  String checkinVolumeChange(String change) {
    return 'Volumen $change ggü. Vorwoche';
  }

  @override
  String checkinVolumeTotal(String volume) {
    return 'Gesamtvolumen $volume';
  }

  @override
  String checkinPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Rekorde',
      one: '1 neuer Rekord',
      zero: 'Keine neuen Rekorde',
    );
    return '$_temp0';
  }

  @override
  String get checkinEnergy => 'Energie';

  @override
  String get checkinAvgIntake => 'Ø Aufnahme';

  @override
  String get checkinWeightTrend => 'Gewichtstrend';

  @override
  String checkinPerWeek(String value) {
    return '$value / Woche';
  }

  @override
  String get checkinMaintenance => 'Geschätzter Erhaltungsbedarf';

  @override
  String checkinNeedMoreData(int days) {
    return 'Um deinen echten Kalorienbedarf zu schätzen, trage an mindestens 7 Tagen dein Essen ein und wiege dich zweimal im Abstand einer Woche. Bisher eingetragene Tage: $days.';
  }

  @override
  String get checkinTarget => 'Dein Ziel';

  @override
  String checkinSuggest(int from, int to) {
    return '$from → $to kcal pro Tag';
  }

  @override
  String checkinSuggestCarbs(int from, int to) {
    return 'Kohlenhydrate $from → $to g. Protein und Fett bleiben gleich.';
  }

  @override
  String get checkinOnTrack => 'Du bist auf Kurs. Behalte die aktuellen Ziele.';

  @override
  String get checkinApply => 'Ziele aktualisieren';

  @override
  String get checkinKeep => 'Aktuelle Ziele behalten';

  @override
  String get checkinApplied => 'Ziele aktualisiert.';

  @override
  String get checkinCoachButton => 'Einschätzung vom Coach';

  @override
  String get checkinCoachTitle => 'Coach';

  @override
  String get checkinDueTitle => 'Dein Wochen-Check-in ist bereit';

  @override
  String get checkinDueBody =>
      'Sieh dir die Woche an und justiere deine Ziele.';

  @override
  String get checkinDone => 'Fertig';

  @override
  String get liveRestTitle => 'Pause';

  @override
  String liveNext(String what) {
    return 'Als Nächstes: $what';
  }

  @override
  String get livePaused => 'Pausiert';

  @override
  String liveSetTarget(int set, String weight, int reps) {
    return 'Satz $set · $weight × $reps';
  }

  @override
  String liveSetReps(int set, int reps) {
    return 'Satz $set · $reps Wdh.';
  }

  @override
  String get restOverTitle => 'Pause vorbei';

  @override
  String get widgetKcalLeft => 'kcal übrig';

  @override
  String get widgetProtein => 'Protein';

  @override
  String get widgetStreak => 'Tage in Folge';

  @override
  String get widgetRestDay => 'Ruhetag';

  @override
  String get portionCup => 'Tasse';

  @override
  String get portionScoop => 'Kugel';

  @override
  String get programsTitle => 'Meine Programme';

  @override
  String get programsActive => 'Aktiv';

  @override
  String get programSourceStarter => 'Starter';

  @override
  String get programSourceAi => 'KI-Coach';

  @override
  String get programSourceCustom => 'Eigenes';

  @override
  String programsTrainingDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Trainingstage',
      one: '1 Trainingstag',
    );
    return '$_temp0';
  }

  @override
  String get programsUse => 'Dieses Programm nutzen';

  @override
  String get programsEdit => 'Bearbeiten';

  @override
  String get programsDuplicate => 'Duplizieren';

  @override
  String get programsDelete => 'Löschen';

  @override
  String get programsDeleteTitle => 'Dieses Programm löschen?';

  @override
  String get programsDeleteBody =>
      'Nur der Plan wird entfernt. Deine erfassten Trainings und Rekorde bleiben.';

  @override
  String programsCopyName(String name) {
    return '$name (Kopie)';
  }

  @override
  String get programsCreateAi => 'Mit KI erstellen';

  @override
  String get programsCreateOwn => 'Selbst erstellen';

  @override
  String programsSwitched(String name) {
    return 'Aktives Programm: $name';
  }

  @override
  String get programsAiConfirmTitle => 'Neues Programm mit KI erstellen?';

  @override
  String get programsAiConfirmBody =>
      'Dein KI-Coach erstellt aus deinem Profil eine neue Woche und macht sie zu deinem aktiven Programm. Dein aktuelles Programm bleibt unter Meine Programme, du kannst jederzeit zurückwechseln.';

  @override
  String get programsAiConfirmAction => 'Erstellen';

  @override
  String get programsAiCreating => 'Dein Coach erstellt das Programm…';

  @override
  String programsAiCreated(String name) {
    return 'Neues Programm bereit: $name';
  }

  @override
  String programsActionFailed(String error) {
    return 'Das hat nicht geklappt: $error';
  }

  @override
  String get programEditorNewTitle => 'Neues Programm';

  @override
  String get programEditorEditTitle => 'Programm bearbeiten';

  @override
  String get programEditorName => 'Programmname';

  @override
  String get programEditorDefaultName => 'Mein Programm';

  @override
  String get programEditorSaved => 'Programm gespeichert';

  @override
  String get programEditorNeedsTraining =>
      'Füge mindestens einen Trainingstag hinzu';

  @override
  String get programEditorUnsavedTitle => 'Ohne Speichern verlassen?';

  @override
  String get programEditorLeave => 'Verlassen';

  @override
  String get programEditorKeepEditing => 'Weiter bearbeiten';

  @override
  String programEditorExercises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Übungen',
      one: '1 Übung',
      zero: 'Noch keine Übungen',
    );
    return '$_temp0';
  }

  @override
  String get programEditorRestDay => 'Ruhetag';

  @override
  String get dayEditorName => 'Name des Trainings';

  @override
  String get dayEditorDefaultName => 'Training';

  @override
  String get dayEditorDuration => 'Trainingsdauer';

  @override
  String get dayEditorAddExercise => 'Übung hinzufügen';

  @override
  String get dayEditorReorderHint => 'Gedrückt halten und ziehen zum Sortieren';

  @override
  String get exercisePickerSearch => 'Übungen suchen';

  @override
  String get exercisePickerAll => 'Alle';

  @override
  String exercisePickerCustom(String name) {
    return '„$name“ hinzufügen';
  }

  @override
  String get exerciseEditorSets => 'Sätze';

  @override
  String get exerciseEditorReps => 'Wdh.';

  @override
  String get exerciseEditorSeconds => 'Sekunden';

  @override
  String get exerciseEditorWeight => 'Gewicht';

  @override
  String get exerciseEditorRest => 'Pause';

  @override
  String exerciseEditorRestValue(int seconds) {
    return '$seconds s';
  }

  @override
  String get exerciseEditorRemove => 'Übung entfernen';

  @override
  String get paywallFeaturePhoto =>
      'Teller fotografieren, Kalorien und Makros sehen';

  @override
  String get paywallFeatureWeeklyReview =>
      'Wöchentliche Auswertung von deinem Coach';

  @override
  String paywallFeatureChat(int premium, int free) {
    return '$premium Coach-Nachrichten am Tag statt $free';
  }

  @override
  String get paywallPlanYearly => 'Jährlich';

  @override
  String get paywallPlanMonthly => 'Monatlich';

  @override
  String get paywallPlanWeekly => 'Wöchentlich';

  @override
  String paywallPricePerYear(String price) {
    return '$price / Jahr';
  }

  @override
  String paywallPricePerMonth(String price) {
    return '$price / Monat';
  }

  @override
  String paywallPricePerWeek(String price) {
    return '$price / Woche';
  }

  @override
  String paywallMonthlyEquivalent(String price) {
    return 'Umgerechnet $price im Monat';
  }

  @override
  String paywallSave(int percent) {
    return '$percent % sparen';
  }

  @override
  String paywallTrialButton(int days) {
    return '$days Tage kostenlos testen';
  }

  @override
  String paywallTrialNote(int days, String price) {
    return '$days Tage kostenlos, danach $price.';
  }

  @override
  String get paywallWelcome => 'Du hast jetzt Premium.';

  @override
  String photoFreeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Heute $count Gratis-Fotos',
      one: 'Heute 1 Gratis-Foto',
      zero: 'Dein Gratis-Foto für heute ist aufgebraucht',
    );
    return '$_temp0';
  }

  @override
  String aiChatFreeLimitReached(int premium) {
    return 'Deine kostenlosen Nachrichten für heute sind verbraucht. Mit Premium sind es $premium am Tag.';
  }

  @override
  String get premiumSeePlans => 'Premium ansehen';

  @override
  String get aiConsentTitle => 'Daten mit der KI von Google teilen?';

  @override
  String get aiConsentIntro =>
      'Die KI-Funktionen von GainStack laufen über Google Gemini. Wenn du eine nutzt, wird Folgendes an Google gesendet:';

  @override
  String get aiConsentItemMeals => 'Fotos und Beschreibungen deiner Mahlzeiten';

  @override
  String get aiConsentItemChat => 'Deine Nachrichten an den Coach';

  @override
  String get aiConsentItemProfile =>
      'Für Programme: Alter, Geschlecht, Größe, Gewicht, Ziel, Trainingsvorlieben und Geräte';

  @override
  String get aiConsentItemProgress =>
      'Für die Wochenauswertung: eine Übersicht zu Kalorien, Gewichtsverlauf und Training';

  @override
  String get aiConsentUse =>
      'Dein Name und deine E-Mail sind nicht dabei. Google kann diese Inhalte zur Verbesserung seiner Produkte nutzen, und Prüfer können sie lesen. Alles andere in der App funktioniert ohne KI, und du kannst deine Wahl in den Einstellungen ändern.';

  @override
  String get aiConsentAllow => 'Erlauben';

  @override
  String get aiConsentDecline => 'Jetzt nicht';

  @override
  String get settingsAiConsent => 'Daten mit der KI von Google teilen';

  @override
  String get progressTabActivity => 'Aktivität';

  @override
  String historyRange(int days) {
    return '$days Tage';
  }

  @override
  String get historyCaloriesEaten => 'Gegessene Kalorien';

  @override
  String get historyWater => 'Wasser';

  @override
  String historyDailyAverage(String value) {
    return 'Im Schnitt $value am Tag';
  }

  @override
  String historyGoalDays(String goal, int count, int total) {
    return 'Ziel $goal · an $count von $total Tagen erreicht';
  }

  @override
  String historyBest(String value) {
    return 'Bestwert: $value';
  }

  @override
  String get historyNoData => 'In diesem Zeitraum noch nichts erfasst';

  @override
  String get historyHealthPrompt =>
      'Verbinde Apple Health, um Schritte und aktive Kalorien im Verlauf zu sehen';

  @override
  String get goalsTitle => 'Ziele für heute';

  @override
  String goalsStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage in Folge',
      one: '1 Tag in Folge',
    );
    return '$_temp0';
  }

  @override
  String get goalsStreakHint =>
      'Tage in Folge mit mindestens 80 % deiner Ziele';

  @override
  String get goalsAllDone => 'Für heute alles erledigt. Stark.';

  @override
  String get goalsAskTitle => 'Was ist dein Ziel für heute?';

  @override
  String get goalsAskBody =>
      'Ergänze eigene Ziele zu denen, die die App für dich verfolgt.';

  @override
  String get goalsAdd => 'Ziel hinzufügen';

  @override
  String get goalsSkip => 'Heute nicht';

  @override
  String get goalsAddHint => 'z. B. 100 Kniebeugen, kein Zucker';

  @override
  String get goalsRecent => 'Aus den letzten Tagen';

  @override
  String get goalWorkout => 'Heutiges Training abschließen';

  @override
  String goalSteps(String steps) {
    return '$steps Schritte gehen';
  }

  @override
  String goalWater(String liters) {
    return '$liters L Wasser trinken';
  }

  @override
  String goalProtein(int grams) {
    return '$grams g Protein essen';
  }

  @override
  String goalMeals(int count) {
    return '$count Mahlzeiten erfassen';
  }

  @override
  String historyOnTargetDays(String goal, int count, int total) {
    return 'Ziel $goal ± 10 % · an $count von $total Tagen im Ziel';
  }

  @override
  String get feedbackSubject => 'GainStack-Feedback';

  @override
  String feedbackBody(String version, String os, String language) {
    return 'Was funktioniert, was nicht, und was wünschst du dir?\n\n\n\n---\nApp $version · $os · $language';
  }

  @override
  String feedbackNoMailApp(String email) {
    return 'Keine Mail-App eingerichtet. Schreib uns an $email';
  }

  @override
  String get feedbackCopy => 'Kopieren';

  @override
  String get goalsTodayOnly => 'Nur heute';

  @override
  String get goalsEveryDay => 'Jeden Tag';

  @override
  String get goalsEveryDayHint =>
      'Steht jeden Tag auf deiner Liste, bis du es entfernst.';

  @override
  String goalsStopTitle(String title) {
    return '„$title“ nicht mehr jeden Tag anzeigen?';
  }

  @override
  String get goalsStopBody =>
      'Es verschwindet ab heute von deiner Liste. Vergangene Tage zählen weiter für deine Serie.';

  @override
  String get goalsStop => 'Entfernen';

  @override
  String get goalsAskTitleExtra => 'Heute noch etwas extra?';

  @override
  String get editEntryTitle => 'Eintrag bearbeiten';

  @override
  String get editEntryName => 'Name';

  @override
  String get editEntryAmount => 'Menge (g)';

  @override
  String get editEntryMeal => 'Mahlzeit';

  @override
  String get editEntryDelete => 'Aus dem Protokoll entfernen';

  @override
  String activeWorkoutEndExercise(int done, int total) {
    return 'Übung beenden ($done/$total Sätze)';
  }

  @override
  String get activeWorkoutExercisesHint =>
      'Tippe auf eine Übung, um sie jetzt zu machen.';

  @override
  String get activeWorkoutDoNow => 'Jetzt';

  @override
  String get activeWorkoutSkipped => 'Übersprungen';

  @override
  String get rewardedAdUnavailable =>
      'Gerade ist kein Video verfügbar. Versuch es gleich noch mal.';

  @override
  String aiChatWatchAdForMessages(int count) {
    return 'Video ansehen: +$count Nachrichten';
  }

  @override
  String get photoFreeUsedUp => 'Dein Gratis-Foto für heute ist aufgebraucht';

  @override
  String get photoWatchAdForOne => 'Video: 1 weiterer Scan';

  @override
  String weightChangeSince(String change, String date) {
    return '$change seit $date';
  }

  @override
  String weightToGoal(String amount) {
    return 'Noch $amount bis zum Ziel';
  }

  @override
  String get weightGoalReached => 'Ziel erreicht';

  @override
  String get activeWorkoutSwap => 'Tauschen';

  @override
  String activeWorkoutSwapTitle(String exercise) {
    return 'Statt $exercise';
  }

  @override
  String get activeWorkoutAddExercise => 'Übung hinzufügen';

  @override
  String get homeOtherWorkout => 'Anderes Training machen';

  @override
  String get workoutPickerTitle => 'Was trainierst du heute?';

  @override
  String get workoutPickerMissed => 'Verpasst';

  @override
  String get workoutPickerDone => 'Erledigt';

  @override
  String get workoutPickerFree => 'Freies Training';

  @override
  String get workoutPickerFreeHint => 'Übungen unterwegs auswählen';

  @override
  String get workoutPickerFirstExercise => 'Wähle deine erste Übung';

  @override
  String get mealPlanTitle => 'Ernährungsplan';

  @override
  String get mealPlansTitle => 'Meine Ernährungspläne';

  @override
  String get mealPlanManage => 'Woche ansehen';

  @override
  String get mealPlanNothingPlanned => 'Für diesen Tag ist nichts geplant.';

  @override
  String get mealPlanStartTitle => 'Plane deine Mahlzeiten';

  @override
  String get mealPlanStartBody =>
      'Hake jede Mahlzeit ab, dann ist sie eingetragen.';

  @override
  String mealPlanEaten(int done, int total) {
    return '$done von $total gegessen';
  }

  @override
  String mealPlanMealMacros(int kcal, int protein) {
    return '$kcal kcal · $protein g Eiweiß';
  }

  @override
  String get mealPlanSaveFailed =>
      'Das konnte nicht gespeichert werden. Prüfe deine Verbindung und versuch es noch mal.';

  @override
  String get mealPlanAiTitle => 'Deine Woche, geplant';

  @override
  String get mealPlanAiBody =>
      'Passend zu deinen Kalorien- und Makrozielen, mit mehr Kohlenhydraten an Trainingstagen.';

  @override
  String get mealPlanAiMealsPerDay => 'Mahlzeiten pro Tag';

  @override
  String get mealPlanAiAvoid => 'Weglassen';

  @override
  String get mealPlanAiAvoidHint => 'Erdnüsse, Fisch, Laktose …';

  @override
  String get mealPlanAiWishes => 'Sonst noch etwas?';

  @override
  String get mealPlanAiWishesHint =>
      'Schnelles Frühstück, günstig, einmal für zwei Tage kochen …';

  @override
  String get mealPlanAiAllergyNote =>
      'Prüfe bei einer Allergie jede Zutat selbst. Die KI kann Fehler machen.';

  @override
  String get mealPlanAiCreate => 'Plan erstellen';

  @override
  String get mealPlanAiCreating =>
      'Deine Woche wird geplant. Das kann bis zu einer Minute dauern.';

  @override
  String get mealPlanAiFailed =>
      'Der Plan konnte nicht erstellt werden. Versuch es in einer Minute noch mal.';

  @override
  String get mealPlanUse => 'Diesen Plan nutzen';

  @override
  String mealPlanSwitched(String name) {
    return 'Du folgst jetzt $name';
  }

  @override
  String get mealPlanDeleteTitle => 'Diesen Ernährungsplan löschen?';

  @override
  String get mealPlanDeleteBody =>
      'Bereits abgehakte Mahlzeiten bleiben in deinem Tagebuch.';

  @override
  String mealPlanAverage(String kcal) {
    return '$kcal kcal pro Tag';
  }

  @override
  String get mealPlanDefaultName => 'Mein Ernährungsplan';

  @override
  String get mealPlanNewTitle => 'Neuer Ernährungsplan';

  @override
  String get mealPlanName => 'Name des Plans';

  @override
  String get mealPlanAddMeal => 'Mahlzeit hinzufügen';

  @override
  String get mealPlanCopyDay => 'Diesen Tag kopieren';

  @override
  String mealPlanCopyTitle(String day) {
    return '$day kopieren nach';
  }

  @override
  String get mealPlanCopyBody => 'Das ersetzt die Planung an diesen Tagen.';

  @override
  String get mealPlanCopyAction => 'Kopieren';

  @override
  String mealPlanCopied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Auf $count Tage kopiert',
      one: 'Auf 1 Tag kopiert',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanNeedsMeals => 'Füge zuerst eine Mahlzeit hinzu';

  @override
  String get mealPlanSaved => 'Ernährungsplan gespeichert';

  @override
  String get mealPlanNotFound => 'Diesen Plan gibt es nicht mehr';

  @override
  String get aiConsentItemMealPlans =>
      'Für Ernährungspläne: Kalorien- und Makroziele, Ernährungsweise, unerwünschte Lebensmittel und deine Wünsche';

  @override
  String get consistencyLegendWorkout => 'Training';

  @override
  String get consistencyLegendMissed => 'Verpasst';

  @override
  String get consistencyLegendMeals => 'Mahlzeiten';

  @override
  String get consistencyTapDay => 'Tippe auf einen Tag für die Details';

  @override
  String get consistencyProgram => 'Programm';

  @override
  String consistencyProgramDetail(int done, int planned) {
    return '$done von $planned Trainings';
  }

  @override
  String get consistencyNoProgram => 'Diesen Monat noch nichts geplant';

  @override
  String consistencyMealsDetail(int done, int planned) {
    return '$done von $planned Mahlzeiten';
  }

  @override
  String get consistencyNoMealPlan => 'Diesen Monat kein Ernährungsplan';

  @override
  String get consistencyWorkouts => 'Trainings';

  @override
  String get consistencyRecords => 'Rekorde';

  @override
  String get consistencyVolumeTitle => 'Bewegtes Gewicht pro Woche';

  @override
  String consistencyVolumeWeek(String amount) {
    return '$amount diese Woche';
  }

  @override
  String get dayDetailWorkout => 'Training';

  @override
  String get dayDetailNutrition => 'Ernährung';

  @override
  String get dayDetailNoWorkout => 'Kein Training eingetragen';

  @override
  String dayDetailPlanned(String name) {
    return 'Laut Programm stand $name an.';
  }

  @override
  String get dayDetailRest => 'An diesem Tag fehlt nichts.';

  @override
  String get dayDetailLifted => 'Bewegt';

  @override
  String get dayDetailSetsDone => 'Sätze';

  @override
  String dayDetailMinutes(int count) {
    return '$count Min.';
  }

  @override
  String dayDetailFollowed(int percent, int done, int planned) {
    return '$percent % vom Programm · $done von $planned Sätzen';
  }

  @override
  String get dayDetailSkipped => 'Nicht gemacht';

  @override
  String dayDetailSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sätze',
      one: '1 Satz',
    );
    return '$_temp0';
  }

  @override
  String get dayDetailNotInPlan => 'Nicht im Programm';

  @override
  String dayDetailSetsShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sätze zu wenig',
      one: '1 Satz zu wenig',
    );
    return '$_temp0';
  }

  @override
  String get dayDetailEaten => 'Gegessen';

  @override
  String get dayDetailNothingLogged =>
      'An diesem Tag wurde nichts eingetragen.';

  @override
  String get pastWorkoutAdd => 'Ich habe trainiert';

  @override
  String get pastWorkoutTitle => 'Welches Training war es?';

  @override
  String get pastWorkoutConfirm =>
      'Alle Sätze werden mit den Gewichten und Wiederholungen aus deinem Programm eingetragen.';

  @override
  String get dayDetailStandIn => 'Als Ersatz';

  @override
  String get measurementsHistory => 'Nach Datum';

  @override
  String get measurementsNoChange => 'Unverändert';

  @override
  String measurementsLast(String value) {
    return 'Zuletzt: $value';
  }

  @override
  String get measurementsEditTitle => 'Maße bearbeiten';

  @override
  String measurementsInvalid(String name) {
    return 'Prüfe die Zahl bei $name.';
  }

  @override
  String get measurementsNothingEntered => 'Gib mindestens ein Maß ein.';

  @override
  String get measurementsDeleteTitle => 'Maße von diesem Datum löschen?';

  @override
  String get measurementShoulders => 'Schultern';

  @override
  String get measurementForearm => 'Unterarm';

  @override
  String get measurementCalf => 'Wade';

  @override
  String get workoutDoneToday => 'Heute erledigt';

  @override
  String workoutDoneOn(String day) {
    return 'Erledigt am $day';
  }

  @override
  String get workoutSeeResult => 'Ergebnis ansehen';

  @override
  String get workoutDoAgain => 'Noch einmal machen';

  @override
  String setRepsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wdh.',
      one: '1 Wdh.',
    );
    return '$_temp0';
  }

  @override
  String get settingsCredits => 'Quellen';

  @override
  String get creditsPhotosTitle => 'Übungsfotos';

  @override
  String get creditsPhotosBody =>
      'Aus der wger.de-Community, unter Creative-Commons-Lizenzen. Öffne ein Foto, um Urheber und Lizenz zu sehen. Fotos werden skaliert und zugeschnitten.';

  @override
  String get creditsFoodTitle => 'Daten zu verpackten Lebensmitteln';

  @override
  String get creditsFoodBody =>
      'Enthält Informationen von Open Food Facts, bereitgestellt unter der Open Database License (ODbL).';

  @override
  String get creditsOpenSourceTitle => 'Open-Source-Software';

  @override
  String get creditsOpenSourceBody =>
      'Lizenzen der verwendeten Bibliotheken und Schriften';

  @override
  String photoCredit(String author, String license) {
    return 'Foto: $author, $license';
  }

  @override
  String get foodGroupGrains => 'Getreide';

  @override
  String get foodGroupProtein => 'Eiweiß';

  @override
  String get foodGroupDairy => 'Milchprodukte';

  @override
  String get foodGroupVegetables => 'Gemüse';

  @override
  String get foodGroupFruit => 'Obst';

  @override
  String get foodGroupMeals => 'Gerichte';

  @override
  String get foodGroupSweets => 'Süßes';

  @override
  String get foodGroupDrinks => 'Getränke';

  @override
  String get settingsAppSection => 'App';
}
