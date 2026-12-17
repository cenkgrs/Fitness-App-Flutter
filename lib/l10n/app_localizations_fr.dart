// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'GainStack';

  @override
  String get settingsScreenTitle => 'Réglages';

  @override
  String get authSignUpTitle => 'Créer un compte';

  @override
  String get authSignInTitle => 'Bon retour';

  @override
  String get authSignUpSubtitle =>
      'Crée un compte, puis on prépare ton plan ensemble.';

  @override
  String get authSignInSubtitle =>
      'Connecte-toi et reprends là où tu t\'es arrêté.';

  @override
  String get authContinueWithApple => 'Continuer avec Apple';

  @override
  String get authContinueWithGoogle => 'Continuer avec Google';

  @override
  String get authOrWithEmail => 'ou avec un e-mail';

  @override
  String get authEmailHint => 'E-mail';

  @override
  String get authPasswordHint => 'Mot de passe';

  @override
  String get authSignUpButton => 'S\'inscrire';

  @override
  String get authSignInButton => 'Se connecter';

  @override
  String get authSwitchToSignIn => 'Déjà un compte ? Se connecter';

  @override
  String get authSwitchToSignUp => 'Nouveau ? Créer un compte';

  @override
  String get authForgotPassword => 'Mot de passe oublié ?';

  @override
  String get authResetPasswordTitle => 'Réinitialiser le mot de passe';

  @override
  String get authResetPasswordMessage =>
      'Saisis ton e-mail, on t\'envoie un lien de réinitialisation.';

  @override
  String get authResetPasswordSend => 'Envoyer le lien';

  @override
  String get authResetPasswordSent =>
      'Si cet e-mail existe, un lien a été envoyé.';

  @override
  String get authResetPasswordFailed =>
      'Impossible d\'envoyer le lien. Réessaie.';

  @override
  String get authNewPasswordTitle => 'Nouveau mot de passe';

  @override
  String get authNewPasswordHint => 'Nouveau mot de passe';

  @override
  String get authNewPasswordButton => 'Mettre à jour';

  @override
  String get authNewPasswordSuccess => 'Mot de passe mis à jour.';

  @override
  String get onboardingContinue => 'Continuer';

  @override
  String get onboardingWelcomeHeadline =>
      'Entraînement et alimentation, dans un seul plan.';

  @override
  String get onboardingWelcomeSubtitle =>
      'Quelques questions rapides, puis on crée un programme et un objectif calorique qui te correspondent.';

  @override
  String get onboardingGetStarted => 'Commencer';

  @override
  String get onboardingNameTitle => 'Comment on t\'appelle ?';

  @override
  String get onboardingNameHint => 'Ton prénom';

  @override
  String get onboardingGenderTitle => 'Quel est ton sexe ?';

  @override
  String get onboardingGenderMale => 'Homme';

  @override
  String get onboardingGenderFemale => 'Femme';

  @override
  String get onboardingGenderUnspecified => 'Je préfère ne pas répondre';

  @override
  String get onboardingAgeTitle => 'Quel âge as-tu ?';

  @override
  String get onboardingHeightTitle => 'Ta taille (cm)';

  @override
  String get onboardingWeightTitle => 'Ton poids (kg)';

  @override
  String get onboardingTargetWeightTitle => 'Poids cible (kg)';

  @override
  String get onboardingFitnessLevelTitle => 'Quel est ton niveau ?';

  @override
  String get fitnessBeginnerLabel => 'Débutant';

  @override
  String get fitnessBeginnerSubtitle =>
      'J\'apprends les mouvements de base (0-1 an)';

  @override
  String get fitnessIntermediateLabel => 'Intermédiaire';

  @override
  String get fitnessIntermediateSubtitle =>
      'Je m\'entraîne régulièrement (1-3 ans)';

  @override
  String get fitnessAdvancedLabel => 'Avancé';

  @override
  String get fitnessAdvancedSubtitle =>
      'Charges lourdes et périodisation (3 ans et +)';

  @override
  String get onboardingPrimaryGoalTitle => 'Quel est ton objectif principal ?';

  @override
  String get goalLoseWeight => 'Perdre du poids';

  @override
  String get goalBuildMuscle => 'Prendre du muscle';

  @override
  String get goalLoseFat => 'Perdre du gras';

  @override
  String get goalMaintainFitness => 'Rester en forme';

  @override
  String get onboardingDaysPerWeekTitle =>
      'Combien de jours par semaine veux-tu t\'entraîner ?';

  @override
  String get onboardingMostPopular => 'Le plus choisi';

  @override
  String get onboardingDurationTitle =>
      'Combien de temps doivent durer tes séances ?';

  @override
  String onboardingDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get onboardingLocationTitle => 'Où t\'entraînes-tu ?';

  @override
  String get locationGym => 'Salle';

  @override
  String get locationHome => 'Maison';

  @override
  String get locationBoth => 'Les deux';

  @override
  String get onboardingEquipmentLabel => 'Matériel';

  @override
  String get onboardingActivityLevelTitle =>
      'Quel est ton niveau d\'activité au quotidien ?';

  @override
  String get activitySedentaryLabel => 'Sédentaire';

  @override
  String get activitySedentarySubtitle => 'Travail de bureau, peu de mouvement';

  @override
  String get activityModeratelyActiveLabel => 'Modérément actif';

  @override
  String get activityModeratelyActiveSubtitle => '~7 500 pas/jour';

  @override
  String get activityVeryActiveLabel => 'Très actif';

  @override
  String get activityVeryActiveSubtitle => '10 000+ pas/jour, travail physique';

  @override
  String get onboardingNutritionPrefTitle => 'Quelle est ton alimentation ?';

  @override
  String get nutritionStandard => 'Classique';

  @override
  String get nutritionHighProtein => 'Riche en protéines';

  @override
  String get nutritionKeto => 'Cétogène';

  @override
  String get nutritionVegetarian => 'Végétarienne';

  @override
  String get nutritionVegan => 'Végane';

  @override
  String get onboardingCalculatingLine1 => 'Calcul de tes besoins caloriques…';

  @override
  String get onboardingCalculatingLine2 =>
      'Préparation de ton programme de la semaine…';

  @override
  String onboardingPlanReadyTitle(String name) {
    return '$name, ton plan est prêt';
  }

  @override
  String get onboardingDefaultName => 'Athlète';

  @override
  String get onboardingDailyCalories => 'Calories par jour';

  @override
  String get macroProtein => 'Protéines';

  @override
  String get macroCarbs => 'Glucides';

  @override
  String get macroFat => 'Lipides';

  @override
  String onboardingDaysPerWeekProgram(int days) {
    return '$days jours par semaine';
  }

  @override
  String get onboardingPlanTagline => 'Force et composition corporelle';

  @override
  String get onboardingStartMyPlan => 'Démarrer mon plan';

  @override
  String get homeGreetingMorning => 'Bonjour';

  @override
  String get homeGreetingAfternoon => 'Bon après-midi';

  @override
  String get homeGreetingEvening => 'Bonsoir';

  @override
  String get homeDefaultAthleteName => 'Athlète';

  @override
  String homeCaloriesLeft(int count) {
    return 'encore $count';
  }

  @override
  String get homeTodaysWorkoutLabel => 'SÉANCE DU JOUR';

  @override
  String get homeRestDayMessage =>
      'Jour de repos. La récupération fait partie du plan.';

  @override
  String get homeNoWorkoutPlanned => 'Aucune séance prévue pour l\'instant.';

  @override
  String homeWorkoutSummary(int minutes, int count) {
    return '$minutes min · $count exercices';
  }

  @override
  String get homeStartWorkout => 'Commencer la séance';

  @override
  String get homeWeightGoalLabel => 'OBJECTIF DE POIDS';

  @override
  String homeWeightRemaining(String weight) {
    return 'Encore $weight';
  }

  @override
  String get homeQuickActionAddMeal => 'Repas';

  @override
  String get homeQuickActionLogWeight => 'Poids';

  @override
  String get homeQuickActionViewProgress => 'Progrès';

  @override
  String genericError(String error) {
    return 'Erreur : $error';
  }

  @override
  String get commonCancel => 'Annuler';

  @override
  String get weekdayMonday => 'Lundi';

  @override
  String get weekdayTuesday => 'Mardi';

  @override
  String get weekdayWednesday => 'Mercredi';

  @override
  String get weekdayThursday => 'Jeudi';

  @override
  String get weekdayFriday => 'Vendredi';

  @override
  String get weekdaySaturday => 'Samedi';

  @override
  String get weekdaySunday => 'Dimanche';

  @override
  String get workoutsScreenTitle => 'Cette semaine';

  @override
  String get workoutsAiUpdateTooltip => 'Nouveau programme avec l\'IA';

  @override
  String workoutsAiUpdateFailedSnackbar(String error) {
    return 'L\'IA n\'a pas pu créer le programme : $error';
  }

  @override
  String workoutsFailedToLoad(String error) {
    return 'Impossible de charger le programme : $error';
  }

  @override
  String get workoutsOnboardingCta =>
      'Termine la configuration pour générer ton programme de la semaine.';

  @override
  String get workoutsCreateMyPlan => 'Créer mon plan';

  @override
  String get activeWorkoutNoExercises => 'Aucun exercice ce jour-là.';

  @override
  String activeWorkoutExerciseCounter(int current, int total) {
    return 'Exercice $current sur $total';
  }

  @override
  String activeWorkoutSetCounter(int current, int total) {
    return 'Série $current sur $total';
  }

  @override
  String activeWorkoutTarget(String weight, String reps) {
    return 'Objectif : $weight kg × $reps rép.';
  }

  @override
  String get activeWorkoutWeightLabel => 'POIDS (KG)';

  @override
  String get activeWorkoutRepsLabel => 'RÉP.';

  @override
  String get activeWorkoutSkipExercise => 'Passer l\'exercice';

  @override
  String get activeWorkoutAddSet => 'Ajouter une série';

  @override
  String get activeWorkoutCompleteSet => 'Valider la série';

  @override
  String get activeWorkoutEndTitle => 'Terminer la séance ?';

  @override
  String get activeWorkoutEndContent =>
      'Ta progression sur cette séance sera perdue.';

  @override
  String get activeWorkoutEndConfirm => 'Terminer la séance';

  @override
  String get workoutDetailNotFound => 'Séance introuvable';

  @override
  String get workoutDetailStartButton => 'Commencer la séance';

  @override
  String get workoutSummarySessionNotFound => 'Séance introuvable';

  @override
  String get workoutSummaryComplete => 'Séance terminée';

  @override
  String get workoutSummaryDuration => 'Durée';

  @override
  String get workoutSummaryTotalVolume => 'Volume total';

  @override
  String get workoutSummarySetsCompleted => 'Séries';

  @override
  String get workoutSummaryEstCalories => 'kcal estimées';

  @override
  String workoutSummaryNewPr(String weight, String reps) {
    return 'Nouveau record : $weight × $reps';
  }

  @override
  String get workoutSummaryEncouragement =>
      'Bonne séance. Chaque série enregistrée rend le plan de la semaine prochaine plus précis.';

  @override
  String get workoutSummaryFinish => 'Terminé';

  @override
  String get commonAdd => 'Ajouter';

  @override
  String get nutritionToday => 'Aujourd\'hui';

  @override
  String nutritionCaloriesProgress(int consumed, int goal) {
    return '$consumed / $goal kcal';
  }

  @override
  String get mealTypeBreakfast => 'Petit-déjeuner';

  @override
  String get mealTypeLunch => 'Déjeuner';

  @override
  String get mealTypeDinner => 'Dîner';

  @override
  String get mealTypeSnack => 'Collation';

  @override
  String foodLoggerTitle(String mealType) {
    return 'Ajouter au $mealType';
  }

  @override
  String get foodLoggerSearchTab => 'Rechercher';

  @override
  String get foodLoggerQuickAddTab => 'Ajout rapide';

  @override
  String get foodLoggerSearchHint => 'Rechercher un aliment ou une marque...';

  @override
  String get barcodeScannerTitle => 'Scanner un code-barres';

  @override
  String get barcodeScannerHint =>
      'Vise le code-barres du produit avec l\'appareil photo';

  @override
  String get barcodeScannerNotFound =>
      'Aucun produit trouvé pour ce code-barres.';

  @override
  String get aiChatTitle => 'Coach IA';

  @override
  String get aiChatInputHint =>
      'Pose une question sur l\'entraînement, l\'alimentation ou la récupération';

  @override
  String get aiChatEmptyState =>
      'Pose-moi tes questions sur l\'entraînement, la nutrition ou la récupération.';

  @override
  String aiChatRemainingToday(int count) {
    return 'Encore $count messages aujourd\'hui';
  }

  @override
  String get aiChatLimitReached =>
      'Tu as atteint la limite de messages du jour. Elle se réinitialise demain.';

  @override
  String healthConnectPrompt(String app) {
    return 'Connecte $app pour voir tes pas et calories brûlées';
  }

  @override
  String get healthStepsLabel => 'Pas';

  @override
  String get healthCaloriesBurnedLabel => 'kcal actives';

  @override
  String get achievementsTitle => 'Succès';

  @override
  String achievementsUnlockedCount(int unlocked, int total) {
    return '$unlocked/$total débloqués';
  }

  @override
  String get achievementFirstWorkoutTitle => 'Premier pas';

  @override
  String get achievementFirstWorkoutDesc => 'Termine ta première séance';

  @override
  String get achievementWorkout5Title => 'C\'est parti';

  @override
  String get achievementWorkout5Desc => 'Termine 5 séances';

  @override
  String get achievementWorkout25Title => 'Régulier';

  @override
  String get achievementWorkout25Desc => 'Termine 25 séances';

  @override
  String get achievementWorkout100Title => 'Club des 100';

  @override
  String get achievementWorkout100Desc => 'Termine 100 séances';

  @override
  String get achievementFirstPrTitle => 'Nouveau record';

  @override
  String get achievementFirstPrDesc => 'Bats ton premier record personnel';

  @override
  String get achievementStreak3Title => 'Sur la lancée';

  @override
  String get achievementStreak3Desc => '3 jours d\'affilée';

  @override
  String get achievementStreak7Title => 'Une semaine solide';

  @override
  String get achievementStreak7Desc => '7 jours d\'affilée';

  @override
  String get achievementStreak30Title => 'Inarrêtable';

  @override
  String get achievementStreak30Desc => '30 jours d\'affilée';

  @override
  String get achievementWeightLogged5Title => 'Bien suivi';

  @override
  String get achievementWeightLogged5Desc => 'Enregistre ton poids 5 fois';

  @override
  String get achievementWeightLogged30Title => 'Accro aux données';

  @override
  String get achievementWeightLogged30Desc => 'Enregistre ton poids 30 fois';

  @override
  String get waterCardTitle => 'Eau';

  @override
  String waterCardAmount(int consumed, int goal) {
    return '$consumed/$goal ml';
  }

  @override
  String get foodLoggerNoResultsTitle => 'Aucun résultat';

  @override
  String get foodLoggerNoResultsMessage =>
      'Essaie un autre terme de recherche.';

  @override
  String foodLoggerNutritionSummary(
      String kcal, String protein, String carbs, String fat) {
    return '$kcal kcal / 100 g • P:$protein g G:$carbs g L:$fat g';
  }

  @override
  String foodLoggerQuantitySummary(
      String kcal, String protein, String carbs, String fat) {
    return '$kcal kcal — P : $protein g, G : $carbs g, L : $fat g';
  }

  @override
  String get foodLoggerAiHint =>
      'ex. 3 œufs, 100 g de riz, une poignée d\'amandes';

  @override
  String get foodLoggerAiFillButton => 'Remplir avec l\'IA';

  @override
  String get foodLoggerAiParsing => 'Analyse...';

  @override
  String get foodLoggerOrManualEntry => 'ou saisir manuellement';

  @override
  String foodLoggerAiParseFailedSnackbar(String error) {
    return 'L\'IA n\'a pas pu analyser le repas : $error';
  }

  @override
  String get quickAddCaloriesLabel => 'Calories';

  @override
  String get quickAddProteinLabel => 'Protéines (g)';

  @override
  String get quickAddCarbsLabel => 'Glucides (g)';

  @override
  String get quickAddFatLabel => 'Lipides (g)';

  @override
  String get quickAddEntryDefaultName => 'Ajout rapide';

  @override
  String get progressScreenTitle => 'Progrès';

  @override
  String get progressTabWeight => 'Poids';

  @override
  String get progressTabStrength => 'Force';

  @override
  String get progressTabConsistency => 'Régularité';

  @override
  String get progressTabMeasurements => 'Mensurations';

  @override
  String get progressWeightChartTitle => 'Poids';

  @override
  String get progressStrengthEmptyTitle => 'Pas encore de données de force';

  @override
  String get progressStrengthEmptyMessage =>
      'Termine une séance pour suivre ton 1RM estimé.';

  @override
  String progressStrengthChartTitle(String exercise) {
    return '$exercise';
  }

  @override
  String get progressCurrentStreak => 'Série en cours';

  @override
  String get progressLongestStreak => 'Plus longue série';

  @override
  String get progressConsistencyLabel => 'Régularité';

  @override
  String get measurementWaist => 'Taille';

  @override
  String get measurementNeck => 'Cou';

  @override
  String get measurementHip => 'Hanches';

  @override
  String get measurementChest => 'Poitrine';

  @override
  String get measurementBiceps => 'Biceps';

  @override
  String get measurementThigh => 'Cuisse';

  @override
  String get measurementsBodyFatHint =>
      'Ajoute ton tour de taille et de cou pour voir ton taux de masse grasse.';

  @override
  String measurementsBodyFatLabel(String category) {
    return 'Masse grasse · $category';
  }

  @override
  String get bodyFatCategoryEssential => 'Graisse essentielle';

  @override
  String get bodyFatCategoryAthletic => 'Athlétique';

  @override
  String get bodyFatCategoryFitness => 'En forme';

  @override
  String get bodyFatCategoryAverage => 'Moyenne';

  @override
  String get bodyFatCategoryHigh => 'Élevée';

  @override
  String get measurementsAddButton => 'Ajouter une mesure';

  @override
  String get measurementsEmptyTitle => 'Pas encore de mesures';

  @override
  String get measurementsEmptyMessage =>
      'Ajoute ta première mesure pour commencer le suivi.';

  @override
  String measurementsChartTitle(String measurement) {
    return '$measurement (cm)';
  }

  @override
  String get measurementsSheetTitle => 'Ajouter une mesure';

  @override
  String measurementsFieldHint(String measurement) {
    return '$measurement (cm)';
  }

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get profileScreenTitle => 'Profil';

  @override
  String profileLoadError(String error) {
    return 'Impossible de charger le profil : $error';
  }

  @override
  String get profileEmptyTitle => 'Pas encore de profil';

  @override
  String get profileEmptyMessage =>
      'Termine la configuration pour créer ton profil.';

  @override
  String get bioAge => 'Âge';

  @override
  String get bioHeight => 'Taille';

  @override
  String get bioWeight => 'Poids';

  @override
  String get bioLevel => 'Niveau';

  @override
  String get profileGoalsTile => 'Objectifs';

  @override
  String get profileSignOut => 'Se déconnecter';

  @override
  String get goalsEmptyTitle => 'Aucun objectif';

  @override
  String get goalsEmptyMessage =>
      'Termine la configuration pour définir tes objectifs.';

  @override
  String get goalsCurrentLabel => 'Actuel';

  @override
  String get goalsTargetLabel => 'Objectif';

  @override
  String get goalsRemainingLabel => 'Restant';

  @override
  String get goalsWeeklyWorkoutLabel => 'SÉANCES PAR SEMAINE';

  @override
  String get goalsDailyCalorieLabel => 'CALORIES PAR JOUR';

  @override
  String get goalsProteinLabel => 'PROTÉINES PAR JOUR';

  @override
  String get settingsWorkoutSection => 'Entraînement';

  @override
  String get settingsDefaultRestTime => 'Temps de repos par défaut';

  @override
  String get settingsAutoStartNextSet =>
      'Lancer la série suivante automatiquement';

  @override
  String get settingsWeightUnit => 'Unité de poids';

  @override
  String get settingsDistanceUnit => 'Unité de distance';

  @override
  String get settingsSound => 'Son';

  @override
  String get settingsHaptics => 'Vibrations';

  @override
  String get settingsCountdownBeep => 'Bip de compte à rebours (3-2-1)';

  @override
  String get settingsNutritionSection => 'Nutrition';

  @override
  String get settingsAutoCalculateTargets =>
      'Calculer les objectifs automatiquement (TDEE)';

  @override
  String get settingsFoodDatabase => 'Base d\'aliments';

  @override
  String get settingsFoodDbGlobal => 'Mondiale (toutes)';

  @override
  String get settingsFoodDbTurkey => 'Turquie';

  @override
  String get settingsFoodDbGermany => 'Allemagne';

  @override
  String get settingsFoodDbUK => 'Royaume-Uni';

  @override
  String get settingsFoodDbUS => 'États-Unis';

  @override
  String get settingsFoodDbFrance => 'France';

  @override
  String settingsManualMacroEditing(
      String calories, String protein, String carbs, String fat) {
    return 'Macros manuelles : Calories $calories · Protéines $protein g · Glucides $carbs g · Lipides $fat g';
  }

  @override
  String get settingsNotificationsSection => 'Notifications';

  @override
  String get settingsEnableNotifications => 'Rappels';

  @override
  String get settingsAppearanceSection => 'Langue';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Système';

  @override
  String get settingsAccountSection => 'Compte et assistance';

  @override
  String get muscleGroupChest => 'Pectoraux';

  @override
  String get muscleGroupBack => 'Dos';

  @override
  String get muscleGroupShoulders => 'Épaules';

  @override
  String get muscleGroupBiceps => 'Biceps';

  @override
  String get muscleGroupTriceps => 'Triceps';

  @override
  String get muscleGroupLegs => 'Jambes';

  @override
  String get muscleGroupGlutes => 'Fessiers';

  @override
  String get muscleGroupCore => 'Gainage';

  @override
  String get muscleGroupCardio => 'Cardio';

  @override
  String get muscleGroupFullBody => 'Corps entier';

  @override
  String get settingsSubscription => 'Abonnement';

  @override
  String get paywallTitle => 'GainStack Premium';

  @override
  String get paywallSubtitle =>
      'Note tes repas en photo et laisse l\'IA planifier tes séances et tes repas.';

  @override
  String get paywallFeatureNoAds => 'Sans publicité';

  @override
  String get paywallFeatureAiWorkouts =>
      'Programmes et plans repas créés par l\'IA';

  @override
  String get paywallFeatureAiMeals => 'Saisis tes repas en les décrivant';

  @override
  String get paywallSubscribeButton => 'S\'abonner';

  @override
  String get paywallRestoreButton => 'Restaurer les achats';

  @override
  String get paywallUnavailable =>
      'Les abonnements ne sont pas encore disponibles.';

  @override
  String get paywallAlreadySubscribed =>
      'Tu as déjà Premium. Merci pour ton soutien.';

  @override
  String get paywallPurchaseFailed => 'L\'achat n\'a pas pu aboutir. Réessaie.';

  @override
  String get paywallRestoreSuccess => 'Achats restaurés.';

  @override
  String get paywallRestoreNone =>
      'Aucun achat précédent trouvé pour ce compte.';

  @override
  String get settingsSendFeedback => 'Envoyer un avis';

  @override
  String get settingsPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get settingsDeleteAccount => 'Supprimer le compte';

  @override
  String get settingsDeleteAccountConfirmTitle => 'Supprimer ton compte ?';

  @override
  String get settingsDeleteAccountConfirmMessage =>
      'Ton compte et toutes tes données (séances, repas, progrès, tout) seront supprimés définitivement. Cette action est irréversible.';

  @override
  String get settingsDeleteAccountConfirmButton => 'Supprimer définitivement';

  @override
  String get settingsDeleteAccountFailed =>
      'Impossible de supprimer le compte. Réessaie.';

  @override
  String settingsSecondsFormat(int seconds) {
    return '$seconds s';
  }

  @override
  String get mealCardNoItems => 'Rien d\'enregistré pour l\'instant';

  @override
  String get mealCardAddFood => 'Ajouter un aliment';

  @override
  String workoutCardSummary(int minutes, int count) {
    return '$minutes min · $count exercices';
  }

  @override
  String exerciseCardSetsReps(int sets, int reps) {
    return '$sets × $reps';
  }

  @override
  String exerciseCardLastBest(String value) {
    return 'Dernière : $value';
  }

  @override
  String get restTimerLabel => 'Repos';

  @override
  String get restTimerSubtract => '-15 s';

  @override
  String get restTimerSkip => 'Passer le repos';

  @override
  String get restTimerAdd => '+30 s';

  @override
  String get splashTagline =>
      'Entraînement, alimentation et progrès au même endroit.';

  @override
  String get lineChartNoData => 'Pas encore de données';

  @override
  String get weightLogButton => 'Enregistrer le poids';

  @override
  String get weightFieldHint => 'Poids';

  @override
  String get navHome => 'Accueil';

  @override
  String get navWorkouts => 'Séances';

  @override
  String get navNutrition => 'Nutrition';

  @override
  String get navProgress => 'Progrès';

  @override
  String get navProfile => 'Profil';

  @override
  String get weekdayInitials => 'L,M,M,J,V,S,D';

  @override
  String get streakLabel => 'jours d\'affilée';

  @override
  String get authErrorInvalidCredentials => 'E-mail ou mot de passe incorrect.';

  @override
  String get authErrorEmailNotConfirmed =>
      'Confirme d\'abord ton e-mail. Regarde ta boîte de réception.';

  @override
  String get authErrorUserExists =>
      'Un compte existe déjà avec cet e-mail. Essaie de te connecter.';

  @override
  String get authErrorWeakPassword =>
      'Mot de passe trop faible. Utilise au moins 6 caractères.';

  @override
  String get authErrorInvalidEmail =>
      'Cette adresse e-mail ne semble pas valide.';

  @override
  String get authErrorRateLimited =>
      'Trop de tentatives. Attends une minute et réessaie.';

  @override
  String get authErrorNetwork =>
      'Pas de connexion. Vérifie ton internet et réessaie.';

  @override
  String get authErrorGeneric => 'Connexion impossible. Réessaie.';

  @override
  String get authErrorMissingFields => 'Saisis ton e-mail et ton mot de passe.';

  @override
  String get authConfirmEmailSent =>
      'On t\'a envoyé un lien de confirmation par e-mail. Ouvre-le pour finaliser l\'inscription.';

  @override
  String get notifWorkoutTitle => 'Ta séance t\'attend';

  @override
  String get notifWorkoutBody =>
      'Aucune séance enregistrée aujourd\'hui. Tu as 20 minutes ?';

  @override
  String get notifMealTitle => 'Enregistre ton repas';

  @override
  String get notifLunchBody =>
      'C\'est l\'heure du déjeuner. Note ce que tu as mangé tant que tu t\'en souviens.';

  @override
  String get notifDinnerBody =>
      'C\'est l\'heure du dîner. Note ce que tu as mangé tant que tu t\'en souviens.';

  @override
  String get dayFullBodyA => 'Full body A';

  @override
  String get dayFullBodyB => 'Full body B';

  @override
  String get dayFullBodyC => 'Full body C';

  @override
  String get dayFullBody => 'Full body';

  @override
  String get dayUpperBodyPower => 'Haut du corps · Force';

  @override
  String get dayUpperBodyHypertrophy => 'Haut du corps · Volume';

  @override
  String get dayUpperBody => 'Haut du corps';

  @override
  String get dayLowerBodyFocus => 'Bas du corps · Force';

  @override
  String get dayLowerBody => 'Bas du corps';

  @override
  String get dayPush => 'Poussée';

  @override
  String get dayPull => 'Tirage';

  @override
  String get dayLegsCore => 'Jambes et gainage';

  @override
  String get dayActiveRecovery => 'Récupération active';

  @override
  String get dayRest => 'Repos';

  @override
  String get programFullBody => 'Programme full body';

  @override
  String get programUpperLower => 'Split haut/bas';

  @override
  String get exBenchPress => 'Développé couché';

  @override
  String get exInclineDumbbellPress => 'Développé incliné haltères';

  @override
  String get exOverheadPress => 'Développé militaire';

  @override
  String get exTricepsPushdown => 'Extension triceps à la poulie';

  @override
  String get exLateralRaise => 'Élévations latérales';

  @override
  String get exDeadlift => 'Soulevé de terre';

  @override
  String get exPullUp => 'Tractions';

  @override
  String get exBarbellRow => 'Rowing barre';

  @override
  String get exFacePull => 'Face pull';

  @override
  String get exBicepCurl => 'Curl biceps';

  @override
  String get exBackSquat => 'Squat';

  @override
  String get exRomanianDeadlift => 'Soulevé de terre roumain';

  @override
  String get exLegPress => 'Presse à cuisses';

  @override
  String get exWalkingLunge => 'Fentes marchées';

  @override
  String get exPlank => 'Gainage';

  @override
  String get exGobletSquat => 'Goblet squat';

  @override
  String get exPushUp => 'Pompes';

  @override
  String get exDumbbellRow => 'Rowing haltère';

  @override
  String activeWorkoutLastTime(String value) {
    return 'La dernière fois : $value';
  }

  @override
  String get activeWorkoutSetHeader => 'SÉRIE';

  @override
  String get activeWorkoutPreviousHeader => 'PRÉCÉDENT';

  @override
  String get activeWorkoutExercisesHeader => 'EXERCICES';

  @override
  String activeWorkoutCurrentSet(int number) {
    return 'Série $number';
  }

  @override
  String activeWorkoutRestNext(String label) {
    return 'Ensuite : $label';
  }

  @override
  String activeWorkoutFinishContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tes $count séries terminées seront enregistrées.',
      one: 'Ta série terminée sera enregistrée.',
    );
    return '$_temp0';
  }

  @override
  String get activeWorkoutFinishSave => 'Terminer et enregistrer';

  @override
  String get activeWorkoutDiscard => 'Abandonner la séance';

  @override
  String get activeWorkoutKeepGoing => 'Continuer';

  @override
  String get activeWorkoutFinishNow => 'Terminer';

  @override
  String activeWorkoutSetsDone(int done, int total) {
    return '$done/$total séries';
  }

  @override
  String workoutSummaryExerciseLine(int sets, String best) {
    String _temp0 = intl.Intl.pluralLogic(
      sets,
      locale: localeName,
      other: '$sets séries',
      one: '1 série',
    );
    return '$_temp0 · meilleure $best';
  }

  @override
  String get workoutDetailMuscles => 'Muscles';

  @override
  String workoutDetailRest(int seconds) {
    return '$seconds s de repos';
  }

  @override
  String get equipmentBarbell => 'Barre';

  @override
  String get equipmentDumbbell => 'Haltères';

  @override
  String get equipmentBench => 'Banc';

  @override
  String get equipmentCable => 'Poulie';

  @override
  String get equipmentMachine => 'Machines';

  @override
  String get equipmentResistanceBand => 'Élastique';

  @override
  String get equipmentBodyweight => 'Poids du corps';

  @override
  String get equipmentKettlebell => 'Kettlebell';

  @override
  String get aiChatSuggestion1 =>
      'De combien de protéines ai-je besoin par jour ?';

  @override
  String get aiChatSuggestion2 => 'Que manger avant l\'entraînement ?';

  @override
  String get aiChatSuggestion3 =>
      'Je stagne au développé couché. Que changer ?';

  @override
  String paywallAutoRenewNote(String store) {
    return 'Renouvellement automatique jusqu\'à résiliation. Tu peux résilier à tout moment dans les réglages $store.';
  }

  @override
  String get paywallTerms => 'Conditions d\'utilisation';

  @override
  String progressionIncreaseWeight(String weight) {
    return 'Aujourd\'hui +$weight. La dernière fois, tu as fait toutes les répétitions';
  }

  @override
  String progressionIncreaseReps(int reps) {
    return 'Aujourd\'hui +$reps rép. La dernière fois, toutes les séries étaient réussies';
  }

  @override
  String get progressionRepeat =>
      'Même charge. Fais toutes les répétitions pour progresser';

  @override
  String progressionDeload(String weight) {
    return 'Séance allégée : $weight. Pas de progrès depuis 3 séances, on remonte';
  }

  @override
  String fuelHeavyDay(String workout, int carbs, int kcal) {
    return '$workout : +$carbs g de glucides (+$kcal kcal)';
  }

  @override
  String fuelTrainingDay(int carbs, int kcal) {
    return 'Jour d\'entraînement : +$carbs g de glucides (+$kcal kcal)';
  }

  @override
  String fuelRestDay(int carbs, int kcal) {
    return 'Jour de repos : −$carbs g de glucides (−$kcal kcal)';
  }

  @override
  String get fuelExplainer =>
      'Les objectifs du jour suivent ton entraînement. Le total de la semaine reste le même.';

  @override
  String get fuelPostWorkoutTitle => 'Après l\'entraînement';

  @override
  String fuelPostWorkoutProtein(int grams) {
    return 'Il te reste $grams g de protéines aujourd\'hui. Un bon repas de récupération suffira.';
  }

  @override
  String get fuelPostWorkoutDone =>
      'Objectif de protéines atteint. La récupération est sur la bonne voie.';

  @override
  String get fuelAddMeal => 'Ajouter un repas';

  @override
  String get portionServing => 'Portion';

  @override
  String get portionBowl => 'Bol';

  @override
  String get portionLadle => 'Louche';

  @override
  String get portionSlice => 'Tranche';

  @override
  String get portionPiece => 'Pièce';

  @override
  String get portionGlass => 'Verre';

  @override
  String get portionTbsp => 'C. à soupe';

  @override
  String get portionHandful => 'Poignée';

  @override
  String get portionSkewer => 'Brochette';

  @override
  String get portionWrap => 'Wrap';

  @override
  String get photoLogButton => 'Photographie ton assiette';

  @override
  String get photoLogHint =>
      'L\'IA reconnaît les plats et estime les portions.';

  @override
  String get photoSourceCamera => 'Appareil photo';

  @override
  String get photoSourceGallery => 'Photothèque';

  @override
  String get photoAnalyzing => 'Analyse de ton assiette…';

  @override
  String get photoNoFood => 'Aucun aliment trouvé sur la photo.';

  @override
  String get mealReviewTitle => 'Vérifie avant d\'ajouter';

  @override
  String get mealReviewSubtitle =>
      'Ce sont des estimations de l\'IA. Retire ce qui est faux.';

  @override
  String mealReviewAdd(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ajouter $count éléments',
      one: 'Ajouter 1 élément',
    );
    return '$_temp0';
  }

  @override
  String get checkinTitle => 'Bilan de la semaine';

  @override
  String get checkinTraining => 'Entraînement';

  @override
  String checkinSessions(int done, int target) {
    return '$done séances sur $target';
  }

  @override
  String checkinVolumeChange(String change) {
    return 'Volume $change par rapport à la semaine dernière';
  }

  @override
  String checkinVolumeTotal(String volume) {
    return 'Volume total $volume';
  }

  @override
  String checkinPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouveaux records',
      one: '1 nouveau record',
      zero: 'Aucun nouveau record',
    );
    return '$_temp0';
  }

  @override
  String get checkinEnergy => 'Énergie';

  @override
  String get checkinAvgIntake => 'Apport moyen';

  @override
  String get checkinWeightTrend => 'Tendance du poids';

  @override
  String checkinPerWeek(String value) {
    return '$value / semaine';
  }

  @override
  String get checkinMaintenance => 'Maintien estimé';

  @override
  String checkinNeedMoreData(int days) {
    return 'Pour estimer tes vrais besoins, enregistre tes repas au moins 7 jours et pèse-toi deux fois à une semaine d\'écart. Jours enregistrés : $days.';
  }

  @override
  String get checkinTarget => 'Ton objectif';

  @override
  String checkinSuggest(int from, int to) {
    return '$from → $to kcal par jour';
  }

  @override
  String checkinSuggestCarbs(int from, int to) {
    return 'Glucides $from → $to g. Protéines et lipides restent identiques.';
  }

  @override
  String get checkinOnTrack =>
      'Tu es dans le rythme. Garde les objectifs actuels.';

  @override
  String get checkinApply => 'Mettre à jour mes objectifs';

  @override
  String get checkinKeep => 'Garder mes objectifs';

  @override
  String get checkinApplied => 'Objectifs mis à jour.';

  @override
  String get checkinCoachButton => 'Avoir l\'avis du coach';

  @override
  String get checkinCoachTitle => 'Coach';

  @override
  String get checkinDueTitle => 'Ton bilan de la semaine est prêt';

  @override
  String get checkinDueBody =>
      'Vois comment s\'est passée la semaine et ajuste tes objectifs.';

  @override
  String get checkinDone => 'Terminé';

  @override
  String get liveRestTitle => 'Repos';

  @override
  String liveNext(String what) {
    return 'Ensuite : $what';
  }

  @override
  String get livePaused => 'En pause';

  @override
  String liveSetTarget(int set, String weight, int reps) {
    return 'Série $set · $weight × $reps';
  }

  @override
  String liveSetReps(int set, int reps) {
    return 'Série $set · $reps rép.';
  }

  @override
  String get restOverTitle => 'Fin du repos';

  @override
  String get widgetKcalLeft => 'kcal restantes';

  @override
  String get widgetProtein => 'Protéines';

  @override
  String get widgetStreak => 'jours d\'affilée';

  @override
  String get widgetRestDay => 'Jour de repos';

  @override
  String get portionCup => 'Tasse';

  @override
  String get portionScoop => 'Boule';

  @override
  String get programsTitle => 'Mes programmes';

  @override
  String get programsActive => 'Actif';

  @override
  String get programSourceStarter => 'De base';

  @override
  String get programSourceAi => 'Coach IA';

  @override
  String get programSourceCustom => 'Personnel';

  @override
  String programsTrainingDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours d\'entraînement',
      one: '1 jour d\'entraînement',
    );
    return '$_temp0';
  }

  @override
  String get programsUse => 'Utiliser ce programme';

  @override
  String get programsEdit => 'Modifier';

  @override
  String get programsDuplicate => 'Dupliquer';

  @override
  String get programsDelete => 'Supprimer';

  @override
  String get programsDeleteTitle => 'Supprimer ce programme ?';

  @override
  String get programsDeleteBody =>
      'Seul le plan est supprimé. Tes séances enregistrées et records restent.';

  @override
  String programsCopyName(String name) {
    return '$name (copie)';
  }

  @override
  String get programsCreateAi => 'Créer avec l\'IA';

  @override
  String get programsCreateOwn => 'Créer le vôtre';

  @override
  String programsSwitched(String name) {
    return 'Programme actif : $name';
  }

  @override
  String get programsAiConfirmTitle =>
      'Créer un nouveau programme avec l\'IA ?';

  @override
  String get programsAiConfirmBody =>
      'Ton coach IA crée une nouvelle semaine à partir de ton profil et en fait ton programme actif. Ton programme actuel reste dans Mes programmes, tu peux y revenir à tout moment.';

  @override
  String get programsAiConfirmAction => 'Créer';

  @override
  String get programsAiCreating => 'Ton coach prépare le programme…';

  @override
  String programsAiCreated(String name) {
    return 'Nouveau programme prêt : $name';
  }

  @override
  String programsActionFailed(String error) {
    return 'Ça n\'a pas marché : $error';
  }

  @override
  String get programEditorNewTitle => 'Nouveau programme';

  @override
  String get programEditorEditTitle => 'Modifier le programme';

  @override
  String get programEditorName => 'Nom du programme';

  @override
  String get programEditorDefaultName => 'Mon programme';

  @override
  String get programEditorSaved => 'Programme enregistré';

  @override
  String get programEditorNeedsTraining =>
      'Ajoute au moins un jour d\'entraînement';

  @override
  String get programEditorUnsavedTitle => 'Quitter sans enregistrer ?';

  @override
  String get programEditorLeave => 'Quitter';

  @override
  String get programEditorKeepEditing => 'Continuer';

  @override
  String programEditorExercises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercices',
      one: '1 exercice',
      zero: 'Pas encore d\'exercices',
    );
    return '$_temp0';
  }

  @override
  String get programEditorRestDay => 'Jour de repos';

  @override
  String get dayEditorName => 'Nom de la séance';

  @override
  String get dayEditorDefaultName => 'Séance';

  @override
  String get dayEditorDuration => 'Durée de la séance';

  @override
  String get dayEditorAddExercise => 'Ajouter un exercice';

  @override
  String get dayEditorReorderHint =>
      'Maintiens et fais glisser pour réordonner';

  @override
  String get exercisePickerSearch => 'Rechercher un exercice';

  @override
  String get exercisePickerAll => 'Tous';

  @override
  String exercisePickerCustom(String name) {
    return 'Ajouter « $name »';
  }

  @override
  String get exerciseEditorSets => 'Séries';

  @override
  String get exerciseEditorReps => 'Répétitions';

  @override
  String get exerciseEditorSeconds => 'Secondes';

  @override
  String get exerciseEditorWeight => 'Charge';

  @override
  String get exerciseEditorRest => 'Repos';

  @override
  String exerciseEditorRestValue(int seconds) {
    return '$seconds s';
  }

  @override
  String get exerciseEditorRemove => 'Retirer l\'exercice';

  @override
  String get paywallFeaturePhoto =>
      'Photographie ton assiette, vois calories et macros';

  @override
  String get paywallFeatureWeeklyReview => 'Un bilan hebdomadaire de ton coach';

  @override
  String paywallFeatureChat(int premium, int free) {
    return '$premium messages au coach par jour au lieu de $free';
  }

  @override
  String get paywallPlanYearly => 'Annuel';

  @override
  String get paywallPlanMonthly => 'Mensuel';

  @override
  String get paywallPlanWeekly => 'Hebdomadaire';

  @override
  String paywallPricePerYear(String price) {
    return '$price / an';
  }

  @override
  String paywallPricePerMonth(String price) {
    return '$price / mois';
  }

  @override
  String paywallPricePerWeek(String price) {
    return '$price / semaine';
  }

  @override
  String paywallMonthlyEquivalent(String price) {
    return 'Soit $price par mois';
  }

  @override
  String paywallSave(int percent) {
    return '-$percent %';
  }

  @override
  String paywallTrialButton(int days) {
    return 'Essayer $days jours gratuits';
  }

  @override
  String paywallTrialNote(int days, String price) {
    return '$days jours gratuits, puis $price.';
  }

  @override
  String get paywallWelcome => 'Tu as maintenant Premium.';

  @override
  String photoFreeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos gratuites aujourd\'hui',
      one: '1 photo gratuite aujourd\'hui',
      zero: 'Ta photo gratuite du jour est utilisée',
    );
    return '$_temp0';
  }

  @override
  String aiChatFreeLimitReached(int premium) {
    return 'Tes messages gratuits du jour sont épuisés. Avec Premium, tu en as $premium par jour.';
  }

  @override
  String get premiumSeePlans => 'Voir Premium';

  @override
  String get aiConsentTitle => 'Partager des données avec l\'IA de Google ?';

  @override
  String get aiConsentIntro =>
      'Les fonctions IA de GainStack utilisent Google Gemini. Quand tu en utilises une, ceci est envoyé à Google :';

  @override
  String get aiConsentItemMeals => 'Photos et descriptions de tes repas';

  @override
  String get aiConsentItemChat => 'Tes messages au coach';

  @override
  String get aiConsentItemProfile =>
      'Pour les programmes : âge, sexe, taille, poids, objectif, préférences d\'entraînement et matériel';

  @override
  String get aiConsentItemProgress =>
      'Pour le bilan hebdomadaire : un résumé de tes calories, de l\'évolution du poids et des séances';

  @override
  String get aiConsentUse =>
      'Ton nom et ton e-mail ne sont pas envoyés. Google peut utiliser ce contenu pour améliorer ses produits, et des relecteurs peuvent le lire. Le reste de l\'app fonctionne sans IA, et tu peux changer d\'avis dans les réglages.';

  @override
  String get aiConsentAllow => 'Autoriser';

  @override
  String get aiConsentDecline => 'Pas maintenant';

  @override
  String get settingsAiConsent => 'Partager des données avec l\'IA de Google';

  @override
  String get progressTabActivity => 'Activité';

  @override
  String historyRange(int days) {
    return '$days jours';
  }

  @override
  String get historyCaloriesEaten => 'Calories consommées';

  @override
  String get historyWater => 'Eau';

  @override
  String historyDailyAverage(String value) {
    return '$value par jour en moyenne';
  }

  @override
  String historyGoalDays(String goal, int count, int total) {
    return 'Objectif $goal · atteint $count jours sur $total';
  }

  @override
  String historyBest(String value) {
    return 'Record : $value';
  }

  @override
  String get historyNoData => 'Rien d\'enregistré sur cette période';

  @override
  String get historyHealthPrompt =>
      'Connecte Apple Santé pour suivre tes pas et calories actives dans le temps';

  @override
  String get goalsTitle => 'Objectifs du jour';

  @override
  String goalsStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série de $count jours',
      one: 'Série de 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get goalsStreakHint =>
      'Jours d\'affilée avec au moins 80 % de tes objectifs atteints';

  @override
  String get goalsAllDone => 'Tout est fait pour aujourd\'hui. Bravo.';

  @override
  String get goalsAskTitle => 'Quel est ton objectif du jour ?';

  @override
  String get goalsAskBody =>
      'Ajoute les tiens en plus de ceux que l\'app suit pour toi.';

  @override
  String get goalsAdd => 'Ajouter un objectif';

  @override
  String get goalsSkip => 'Pas aujourd\'hui';

  @override
  String get goalsAddHint => 'ex. 100 squats, zéro sucre';

  @override
  String get goalsRecent => 'Des derniers jours';

  @override
  String get goalWorkout => 'Termine la séance du jour';

  @override
  String goalSteps(String steps) {
    return 'Marche $steps pas';
  }

  @override
  String goalWater(String liters) {
    return 'Bois $liters L d\'eau';
  }

  @override
  String goalProtein(int grams) {
    return 'Mange $grams g de protéines';
  }

  @override
  String goalMeals(int count) {
    return 'Enregistre $count repas';
  }

  @override
  String historyOnTargetDays(String goal, int count, int total) {
    return 'Objectif $goal ± 10 % · dans la cible $count jours sur $total';
  }

  @override
  String get feedbackSubject => 'Avis sur GainStack';

  @override
  String feedbackBody(String version, String os, String language) {
    return 'Dis-nous ce qui marche, ce qui ne marche pas ou ce que tu aimerais voir :\n\n\n\n---\nApp $version · $os · $language';
  }

  @override
  String feedbackNoMailApp(String email) {
    return 'Aucune app de mail configurée. Écris-nous à $email';
  }

  @override
  String get feedbackCopy => 'Copier';

  @override
  String get goalsTodayOnly => 'Aujourd\'hui seulement';

  @override
  String get goalsEveryDay => 'Tous les jours';

  @override
  String get goalsEveryDayHint =>
      'Il sera sur ta liste chaque jour jusqu\'à ce que tu le retires.';

  @override
  String goalsStopTitle(String title) {
    return 'Ne plus afficher « $title » chaque jour ?';
  }

  @override
  String get goalsStopBody =>
      'Il quitte ta liste dès aujourd\'hui. Les jours passés comptent toujours pour ta série.';

  @override
  String get goalsStop => 'Retirer';

  @override
  String get goalsAskTitleExtra => 'Quelque chose en plus aujourd\'hui ?';

  @override
  String get editEntryTitle => 'Modifier l\'aliment';

  @override
  String get editEntryName => 'Nom';

  @override
  String get editEntryAmount => 'Quantité (g)';

  @override
  String get editEntryMeal => 'Repas';

  @override
  String get editEntryDelete => 'Retirer du journal';

  @override
  String activeWorkoutEndExercise(int done, int total) {
    return 'Terminer cet exercice ($done/$total séries)';
  }

  @override
  String get activeWorkoutExercisesHint =>
      'Touche un exercice pour le faire maintenant.';

  @override
  String get activeWorkoutDoNow => 'Faire';

  @override
  String get activeWorkoutSkipped => 'Passé';

  @override
  String get rewardedAdUnavailable =>
      'Aucune vidéo disponible pour le moment. Réessaie dans un instant.';

  @override
  String aiChatWatchAdForMessages(int count) {
    return 'Regarder une vidéo : +$count messages';
  }

  @override
  String get photoFreeUsedUp => 'Tu as utilisé ta photo gratuite du jour';

  @override
  String get photoWatchAdForOne => 'Vidéo : 1 analyse de plus';

  @override
  String weightChangeSince(String change, String date) {
    return '$change depuis le $date';
  }

  @override
  String weightToGoal(String amount) {
    return 'Encore $amount avant l\'objectif';
  }

  @override
  String get weightGoalReached => 'Objectif atteint';

  @override
  String get activeWorkoutSwap => 'Remplacer';

  @override
  String activeWorkoutSwapTitle(String exercise) {
    return 'À la place de $exercise';
  }

  @override
  String get activeWorkoutAddExercise => 'Ajouter un exercice';

  @override
  String get homeOtherWorkout => 'Faire une autre séance';

  @override
  String get workoutPickerTitle => 'Tu travailles quoi aujourd\'hui ?';

  @override
  String get workoutPickerMissed => 'Manquée';

  @override
  String get workoutPickerDone => 'Faite';

  @override
  String get workoutPickerFree => 'Séance libre';

  @override
  String get workoutPickerFreeHint =>
      'Choisis les exercices au fur et à mesure';

  @override
  String get workoutPickerFirstExercise => 'Choisis ton premier exercice';

  @override
  String get mealPlanTitle => 'Plan repas';

  @override
  String get mealPlansTitle => 'Mes plans repas';

  @override
  String get mealPlanManage => 'Voir la semaine';

  @override
  String get mealPlanNothingPlanned => 'Rien de prévu ce jour-là.';

  @override
  String get mealPlanStartTitle => 'Planifie tes repas';

  @override
  String get mealPlanStartBody => 'Coche chaque repas, il est noté tout seul.';

  @override
  String mealPlanEaten(int done, int total) {
    return '$done sur $total pris';
  }

  @override
  String mealPlanMealMacros(int kcal, int protein) {
    return '$kcal kcal · $protein g de protéines';
  }

  @override
  String get mealPlanSaveFailed =>
      'Impossible d\'enregistrer. Vérifie ta connexion et réessaie.';

  @override
  String get mealPlanAiTitle => 'Ta semaine, planifiée';

  @override
  String get mealPlanAiBody =>
      'Selon tes objectifs de calories et de macros, avec plus de glucides les jours d\'entraînement.';

  @override
  String get mealPlanAiMealsPerDay => 'Repas par jour';

  @override
  String get mealPlanAiAvoid => 'À éviter';

  @override
  String get mealPlanAiAvoidHint => 'Arachides, poisson, lactose…';

  @override
  String get mealPlanAiWishes => 'Autre chose ?';

  @override
  String get mealPlanAiWishesHint =>
      'Petit-déj rapide, pas cher, cuisiner pour deux jours…';

  @override
  String get mealPlanAiAllergyNote =>
      'En cas d\'allergie, vérifie chaque ingrédient toi-même. L\'IA peut se tromper.';

  @override
  String get mealPlanAiCreate => 'Créer mon plan';

  @override
  String get mealPlanAiCreating =>
      'Ta semaine se prépare. Ça peut prendre une minute.';

  @override
  String get mealPlanAiFailed =>
      'Le plan n\'a pas pu être créé. Réessaie dans une minute.';

  @override
  String get mealPlanUse => 'Utiliser ce plan';

  @override
  String mealPlanSwitched(String name) {
    return 'Tu suis maintenant $name';
  }

  @override
  String get mealPlanDeleteTitle => 'Supprimer ce plan ?';

  @override
  String get mealPlanDeleteBody =>
      'Les repas déjà cochés restent dans ton journal.';

  @override
  String mealPlanAverage(String kcal) {
    return '$kcal kcal par jour';
  }

  @override
  String get mealPlanDefaultName => 'Mon plan repas';

  @override
  String get mealPlanNewTitle => 'Nouveau plan repas';

  @override
  String get mealPlanName => 'Nom du plan';

  @override
  String get mealPlanAddMeal => 'Ajouter un repas';

  @override
  String get mealPlanCopyDay => 'Copier ce jour ailleurs';

  @override
  String mealPlanCopyTitle(String day) {
    return 'Copier $day vers';
  }

  @override
  String get mealPlanCopyBody => 'Cela remplace ce qui est prévu ces jours-là.';

  @override
  String get mealPlanCopyAction => 'Copier';

  @override
  String mealPlanCopied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copié sur $count jours',
      one: 'Copié sur 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanNeedsMeals => 'Ajoute d\'abord au moins un repas';

  @override
  String get mealPlanSaved => 'Plan enregistré';

  @override
  String get mealPlanNotFound => 'Ce plan n\'existe plus';

  @override
  String get aiConsentItemMealPlans =>
      'Pour les plans repas : objectifs de calories et macros, régime, aliments à éviter et tes demandes';

  @override
  String get consistencyLegendWorkout => 'Séance';

  @override
  String get consistencyLegendMissed => 'Manquée';

  @override
  String get consistencyLegendMeals => 'Repas';

  @override
  String get consistencyTapDay => 'Touche un jour pour voir le détail';

  @override
  String get consistencyProgram => 'Programme';

  @override
  String consistencyProgramDetail(int done, int planned) {
    return '$done séances sur $planned';
  }

  @override
  String get consistencyNoProgram => 'Rien de prévu ce mois-ci';

  @override
  String consistencyMealsDetail(int done, int planned) {
    return '$done repas sur $planned';
  }

  @override
  String get consistencyNoMealPlan => 'Pas de plan repas ce mois-ci';

  @override
  String get consistencyWorkouts => 'Séances';

  @override
  String get consistencyRecords => 'Records';

  @override
  String get consistencyVolumeTitle => 'Poids soulevé par semaine';

  @override
  String consistencyVolumeWeek(String amount) {
    return '$amount cette semaine';
  }

  @override
  String get dayDetailWorkout => 'Séance';

  @override
  String get dayDetailNutrition => 'Nutrition';

  @override
  String get dayDetailNoWorkout => 'Aucune séance enregistrée';

  @override
  String dayDetailPlanned(String name) {
    return 'Ton programme prévoyait $name ce jour-là.';
  }

  @override
  String get dayDetailRest => 'Rien de manqué ce jour-là.';

  @override
  String get dayDetailLifted => 'Soulevé';

  @override
  String get dayDetailSetsDone => 'Séries';

  @override
  String dayDetailMinutes(int count) {
    return '$count min';
  }

  @override
  String dayDetailFollowed(int percent, int done, int planned) {
    return '$percent % du programme · $done séries sur $planned';
  }

  @override
  String get dayDetailSkipped => 'Non faits';

  @override
  String dayDetailSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séries',
      one: '1 série',
    );
    return '$_temp0';
  }

  @override
  String get dayDetailNotInPlan => 'Hors programme';

  @override
  String dayDetailSetsShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séries en moins',
      one: '1 série en moins',
    );
    return '$_temp0';
  }

  @override
  String get dayDetailEaten => 'Ce que tu as mangé';

  @override
  String get dayDetailNothingLogged => 'Aucun aliment noté ce jour-là.';

  @override
  String get pastWorkoutAdd => 'Je me suis entraîné ce jour-là';

  @override
  String get pastWorkoutTitle => 'Quelle séance as-tu faite ?';

  @override
  String get pastWorkoutConfirm =>
      'Toutes les séries seront notées avec les poids et répétitions de ton programme.';

  @override
  String get dayDetailStandIn => 'En remplacement';

  @override
  String get measurementsHistory => 'Par date';

  @override
  String get measurementsNoChange => 'Inchangé';

  @override
  String measurementsLast(String value) {
    return 'Dernier : $value';
  }

  @override
  String get measurementsEditTitle => 'Modifier les mesures';

  @override
  String measurementsInvalid(String name) {
    return 'Vérifie le chiffre pour $name.';
  }

  @override
  String get measurementsNothingEntered => 'Saisis au moins une mesure.';

  @override
  String get measurementsDeleteTitle => 'Supprimer les mesures de cette date ?';

  @override
  String get measurementShoulders => 'Épaules';

  @override
  String get measurementForearm => 'Avant-bras';

  @override
  String get measurementCalf => 'Mollet';

  @override
  String get workoutDoneToday => 'Faite aujourd\'hui';

  @override
  String workoutDoneOn(String day) {
    return 'Faite $day';
  }

  @override
  String get workoutSeeResult => 'Voir le résultat';

  @override
  String get workoutDoAgain => 'Refaire';

  @override
  String setRepsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rép.',
      one: '1 rép.',
    );
    return '$_temp0';
  }

  @override
  String get settingsCredits => 'Crédits';

  @override
  String get creditsPhotosTitle => 'Photos des exercices';

  @override
  String get creditsPhotosBody =>
      'De la communauté wger.de, sous licences Creative Commons. Ouvre une photo pour voir son auteur et sa licence. Les photos sont redimensionnées et recadrées.';

  @override
  String get creditsFoodTitle => 'Données des aliments emballés';

  @override
  String get creditsFoodBody =>
      'Contient des informations d\'Open Food Facts, mises à disposition sous la licence Open Database License (ODbL).';

  @override
  String get creditsOpenSourceTitle => 'Logiciels open source';

  @override
  String get creditsOpenSourceBody =>
      'Licences des bibliothèques et polices utilisées';

  @override
  String photoCredit(String author, String license) {
    return 'Photo : $author, $license';
  }

  @override
  String get foodGroupGrains => 'Céréales';

  @override
  String get foodGroupProtein => 'Protéines';

  @override
  String get foodGroupDairy => 'Laitages';

  @override
  String get foodGroupVegetables => 'Légumes';

  @override
  String get foodGroupFruit => 'Fruits';

  @override
  String get foodGroupMeals => 'Plats';

  @override
  String get foodGroupSweets => 'Sucreries';

  @override
  String get foodGroupDrinks => 'Boissons';

  @override
  String get settingsAppSection => 'Application';
}
