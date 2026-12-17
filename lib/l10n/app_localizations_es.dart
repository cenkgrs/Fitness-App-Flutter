// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'GainStack';

  @override
  String get settingsScreenTitle => 'Ajustes';

  @override
  String get authSignUpTitle => 'Crear cuenta';

  @override
  String get authSignInTitle => 'Hola de nuevo';

  @override
  String get authSignUpSubtitle =>
      'Crea una cuenta y preparamos tu plan juntos.';

  @override
  String get authSignInSubtitle => 'Inicia sesión y sigue donde lo dejaste.';

  @override
  String get authContinueWithApple => 'Continuar con Apple';

  @override
  String get authContinueWithGoogle => 'Continuar con Google';

  @override
  String get authOrWithEmail => 'o con correo';

  @override
  String get authEmailHint => 'Correo electrónico';

  @override
  String get authPasswordHint => 'Contraseña';

  @override
  String get authSignUpButton => 'Registrarse';

  @override
  String get authSignInButton => 'Iniciar sesión';

  @override
  String get authSwitchToSignIn => '¿Ya tienes cuenta? Inicia sesión';

  @override
  String get authSwitchToSignUp => '¿Eres nuevo? Crea una cuenta';

  @override
  String get authForgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get authResetPasswordTitle => 'Restablecer contraseña';

  @override
  String get authResetPasswordMessage =>
      'Escribe tu correo y te enviaremos un enlace para restablecerla.';

  @override
  String get authResetPasswordSend => 'Enviar enlace';

  @override
  String get authResetPasswordSent =>
      'Si ese correo está registrado, te hemos enviado un enlace.';

  @override
  String get authResetPasswordFailed =>
      'No se pudo enviar el enlace. Inténtalo de nuevo.';

  @override
  String get authNewPasswordTitle => 'Nueva contraseña';

  @override
  String get authNewPasswordHint => 'Nueva contraseña';

  @override
  String get authNewPasswordButton => 'Actualizar contraseña';

  @override
  String get authNewPasswordSuccess => 'Contraseña actualizada.';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get onboardingWelcomeHeadline =>
      'Entrenamiento y alimentación, en un solo plan.';

  @override
  String get onboardingWelcomeSubtitle =>
      'Unas preguntas rápidas y preparamos un programa y un objetivo de calorías a tu medida.';

  @override
  String get onboardingGetStarted => 'Empezar';

  @override
  String get onboardingNameTitle => '¿Cómo te llamamos?';

  @override
  String get onboardingNameHint => 'Tu nombre';

  @override
  String get onboardingGenderTitle => '¿Cuál es tu sexo?';

  @override
  String get onboardingGenderMale => 'Hombre';

  @override
  String get onboardingGenderFemale => 'Mujer';

  @override
  String get onboardingGenderUnspecified => 'Prefiero no decirlo';

  @override
  String get onboardingAgeTitle => '¿Cuántos años tienes?';

  @override
  String get onboardingHeightTitle => 'Tu altura (cm)';

  @override
  String get onboardingWeightTitle => 'Tu peso (kg)';

  @override
  String get onboardingTargetWeightTitle => 'Peso objetivo (kg)';

  @override
  String get onboardingFitnessLevelTitle => '¿Cuál es tu nivel?';

  @override
  String get fitnessBeginnerLabel => 'Principiante';

  @override
  String get fitnessBeginnerSubtitle =>
      'Aprendiendo la técnica básica (0-1 año)';

  @override
  String get fitnessIntermediateLabel => 'Intermedio';

  @override
  String get fitnessIntermediateSubtitle =>
      'Entreno con regularidad (1-3 años)';

  @override
  String get fitnessAdvancedLabel => 'Avanzado';

  @override
  String get fitnessAdvancedSubtitle =>
      'Entreno pesado y periodización (3+ años)';

  @override
  String get onboardingPrimaryGoalTitle => '¿Cuál es tu objetivo principal?';

  @override
  String get goalLoseWeight => 'Perder peso';

  @override
  String get goalBuildMuscle => 'Ganar músculo';

  @override
  String get goalLoseFat => 'Perder grasa';

  @override
  String get goalMaintainFitness => 'Mantenerme en forma';

  @override
  String get onboardingDaysPerWeekTitle =>
      '¿Cuántos días a la semana quieres entrenar?';

  @override
  String get onboardingMostPopular => 'El más elegido';

  @override
  String get onboardingDurationTitle =>
      '¿Cuánto deben durar tus entrenamientos?';

  @override
  String onboardingDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get onboardingLocationTitle => '¿Dónde entrenas?';

  @override
  String get locationGym => 'Gimnasio';

  @override
  String get locationHome => 'Casa';

  @override
  String get locationBoth => 'Ambos';

  @override
  String get onboardingEquipmentLabel => 'Material';

  @override
  String get onboardingActivityLevelTitle =>
      '¿Cómo de activo eres en tu día a día?';

  @override
  String get activitySedentaryLabel => 'Sedentario';

  @override
  String get activitySedentarySubtitle => 'Trabajo de oficina, poco movimiento';

  @override
  String get activityModeratelyActiveLabel => 'Moderadamente activo';

  @override
  String get activityModeratelyActiveSubtitle => '~7.500 pasos/día';

  @override
  String get activityVeryActiveLabel => 'Muy activo';

  @override
  String get activityVeryActiveSubtitle =>
      'Más de 10.000 pasos/día, trabajo físico';

  @override
  String get onboardingNutritionPrefTitle =>
      '¿Qué tipo de alimentación sigues?';

  @override
  String get nutritionStandard => 'Estándar';

  @override
  String get nutritionHighProtein => 'Alta en proteína';

  @override
  String get nutritionKeto => 'Cetogénica';

  @override
  String get nutritionVegetarian => 'Vegetariana';

  @override
  String get nutritionVegan => 'Vegana';

  @override
  String get onboardingCalculatingLine1 =>
      'Calculando tus necesidades de calorías…';

  @override
  String get onboardingCalculatingLine2 => 'Preparando tu programa semanal…';

  @override
  String onboardingPlanReadyTitle(String name) {
    return '$name, tu plan está listo';
  }

  @override
  String get onboardingDefaultName => 'Atleta';

  @override
  String get onboardingDailyCalories => 'Calorías diarias';

  @override
  String get macroProtein => 'Proteína';

  @override
  String get macroCarbs => 'Carbohidratos';

  @override
  String get macroFat => 'Grasa';

  @override
  String onboardingDaysPerWeekProgram(int days) {
    return '$days días a la semana';
  }

  @override
  String get onboardingPlanTagline => 'Fuerza y composición corporal';

  @override
  String get onboardingStartMyPlan => 'Empezar mi plan';

  @override
  String get homeGreetingMorning => 'Buenos días';

  @override
  String get homeGreetingAfternoon => 'Buenas tardes';

  @override
  String get homeGreetingEvening => 'Buenas noches';

  @override
  String get homeDefaultAthleteName => 'Atleta';

  @override
  String homeCaloriesLeft(int count) {
    return 'quedan $count';
  }

  @override
  String get homeTodaysWorkoutLabel => 'ENTRENAMIENTO DE HOY';

  @override
  String get homeRestDayMessage =>
      'Día de descanso. Recuperar también es parte del plan.';

  @override
  String get homeNoWorkoutPlanned => 'Aún no hay entrenamiento planificado.';

  @override
  String homeWorkoutSummary(int minutes, int count) {
    return '$minutes min · $count ejercicios';
  }

  @override
  String get homeStartWorkout => 'Empezar entrenamiento';

  @override
  String get homeWeightGoalLabel => 'OBJETIVO DE PESO';

  @override
  String homeWeightRemaining(String weight) {
    return 'Faltan $weight';
  }

  @override
  String get homeQuickActionAddMeal => 'Comida';

  @override
  String get homeQuickActionLogWeight => 'Peso';

  @override
  String get homeQuickActionViewProgress => 'Progreso';

  @override
  String genericError(String error) {
    return 'Error: $error';
  }

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get weekdayMonday => 'Lunes';

  @override
  String get weekdayTuesday => 'Martes';

  @override
  String get weekdayWednesday => 'Miércoles';

  @override
  String get weekdayThursday => 'Jueves';

  @override
  String get weekdayFriday => 'Viernes';

  @override
  String get weekdaySaturday => 'Sábado';

  @override
  String get weekdaySunday => 'Domingo';

  @override
  String get workoutsScreenTitle => 'Esta semana';

  @override
  String get workoutsAiUpdateTooltip => 'Nuevo programa con IA';

  @override
  String workoutsAiUpdateFailedSnackbar(String error) {
    return 'La IA no pudo crear el programa: $error';
  }

  @override
  String workoutsFailedToLoad(String error) {
    return 'No se pudo cargar el programa: $error';
  }

  @override
  String get workoutsOnboardingCta =>
      'Completa la configuración para generar tu programa semanal.';

  @override
  String get workoutsCreateMyPlan => 'Crear mi plan';

  @override
  String get activeWorkoutNoExercises => 'No hay ejercicios para este día.';

  @override
  String activeWorkoutExerciseCounter(int current, int total) {
    return 'Ejercicio $current de $total';
  }

  @override
  String activeWorkoutSetCounter(int current, int total) {
    return 'Serie $current de $total';
  }

  @override
  String activeWorkoutTarget(String weight, String reps) {
    return 'Objetivo: $weight kg × $reps reps';
  }

  @override
  String get activeWorkoutWeightLabel => 'PESO (KG)';

  @override
  String get activeWorkoutRepsLabel => 'REPS';

  @override
  String get activeWorkoutSkipExercise => 'Saltar ejercicio';

  @override
  String get activeWorkoutAddSet => 'Añadir serie';

  @override
  String get activeWorkoutCompleteSet => 'Completar serie';

  @override
  String get activeWorkoutEndTitle => '¿Terminar entrenamiento?';

  @override
  String get activeWorkoutEndContent =>
      'Se perderá el progreso de esta sesión.';

  @override
  String get activeWorkoutEndConfirm => 'Terminar';

  @override
  String get workoutDetailNotFound => 'Entrenamiento no encontrado';

  @override
  String get workoutDetailStartButton => 'Empezar entrenamiento';

  @override
  String get workoutSummarySessionNotFound => 'Sesión no encontrada';

  @override
  String get workoutSummaryComplete => 'Entrenamiento completado';

  @override
  String get workoutSummaryDuration => 'Duración';

  @override
  String get workoutSummaryTotalVolume => 'Volumen total';

  @override
  String get workoutSummarySetsCompleted => 'Series';

  @override
  String get workoutSummaryEstCalories => 'kcal estimadas';

  @override
  String workoutSummaryNewPr(String weight, String reps) {
    return 'Nuevo récord: $weight × $reps';
  }

  @override
  String get workoutSummaryEncouragement =>
      'Buena sesión. Cada serie que registras hace más preciso el plan de la próxima semana.';

  @override
  String get workoutSummaryFinish => 'Listo';

  @override
  String get commonAdd => 'Añadir';

  @override
  String get nutritionToday => 'Hoy';

  @override
  String nutritionCaloriesProgress(int consumed, int goal) {
    return '$consumed / $goal kcal';
  }

  @override
  String get mealTypeBreakfast => 'Desayuno';

  @override
  String get mealTypeLunch => 'Almuerzo';

  @override
  String get mealTypeDinner => 'Cena';

  @override
  String get mealTypeSnack => 'Tentempié';

  @override
  String foodLoggerTitle(String mealType) {
    return 'Añadir a $mealType';
  }

  @override
  String get foodLoggerSearchTab => 'Buscar';

  @override
  String get foodLoggerQuickAddTab => 'Añadir rápido';

  @override
  String get foodLoggerSearchHint => 'Busca un alimento o una marca...';

  @override
  String get barcodeScannerTitle => 'Escanear código';

  @override
  String get barcodeScannerHint =>
      'Apunta la cámara al código de barras del producto';

  @override
  String get barcodeScannerNotFound =>
      'No se encontró ningún producto con ese código.';

  @override
  String get aiChatTitle => 'Coach IA';

  @override
  String get aiChatInputHint =>
      'Pregunta sobre entrenamiento, comida o recuperación';

  @override
  String get aiChatEmptyState =>
      'Pregúntame lo que quieras sobre entrenamiento, nutrición o recuperación.';

  @override
  String aiChatRemainingToday(int count) {
    return 'Te quedan $count mensajes hoy';
  }

  @override
  String get aiChatLimitReached =>
      'Has llegado al límite de mensajes de hoy. Se renueva mañana.';

  @override
  String healthConnectPrompt(String app) {
    return 'Conecta $app para ver tus pasos y calorías quemadas';
  }

  @override
  String get healthStepsLabel => 'Pasos';

  @override
  String get healthCaloriesBurnedLabel => 'kcal activas';

  @override
  String get achievementsTitle => 'Logros';

  @override
  String achievementsUnlockedCount(int unlocked, int total) {
    return '$unlocked/$total desbloqueados';
  }

  @override
  String get achievementFirstWorkoutTitle => 'Primer paso';

  @override
  String get achievementFirstWorkoutDesc => 'Completa tu primer entrenamiento';

  @override
  String get achievementWorkout5Title => 'En marcha';

  @override
  String get achievementWorkout5Desc => 'Completa 5 entrenamientos';

  @override
  String get achievementWorkout25Title => 'Constante';

  @override
  String get achievementWorkout25Desc => 'Completa 25 entrenamientos';

  @override
  String get achievementWorkout100Title => 'Club de los 100';

  @override
  String get achievementWorkout100Desc => 'Completa 100 entrenamientos';

  @override
  String get achievementFirstPrTitle => 'Nuevo récord';

  @override
  String get achievementFirstPrDesc => 'Consigue tu primer récord personal';

  @override
  String get achievementStreak3Title => 'Con ritmo';

  @override
  String get achievementStreak3Desc => 'Racha de 3 días';

  @override
  String get achievementStreak7Title => 'Una semana fuerte';

  @override
  String get achievementStreak7Desc => 'Racha de 7 días';

  @override
  String get achievementStreak30Title => 'Imparable';

  @override
  String get achievementStreak30Desc => 'Racha de 30 días';

  @override
  String get achievementWeightLogged5Title => 'Al día';

  @override
  String get achievementWeightLogged5Desc => 'Registra tu peso 5 veces';

  @override
  String get achievementWeightLogged30Title => 'Con datos';

  @override
  String get achievementWeightLogged30Desc => 'Registra tu peso 30 veces';

  @override
  String get waterCardTitle => 'Agua';

  @override
  String waterCardAmount(int consumed, int goal) {
    return '$consumed/$goal ml';
  }

  @override
  String get foodLoggerNoResultsTitle => 'Sin resultados';

  @override
  String get foodLoggerNoResultsMessage => 'Prueba con otra búsqueda.';

  @override
  String foodLoggerNutritionSummary(
      String kcal, String protein, String carbs, String fat) {
    return '$kcal kcal / 100 g • P:$protein g C:$carbs g G:$fat g';
  }

  @override
  String foodLoggerQuantitySummary(
      String kcal, String protein, String carbs, String fat) {
    return '$kcal kcal — P: $protein g, C: $carbs g, G: $fat g';
  }

  @override
  String get foodLoggerAiHint =>
      'p. ej. 3 huevos, 100 g de arroz, un puñado de almendras';

  @override
  String get foodLoggerAiFillButton => 'Rellenar con IA';

  @override
  String get foodLoggerAiParsing => 'Analizando...';

  @override
  String get foodLoggerOrManualEntry => 'o introdúcelo a mano';

  @override
  String foodLoggerAiParseFailedSnackbar(String error) {
    return 'La IA no pudo analizar la comida: $error';
  }

  @override
  String get quickAddCaloriesLabel => 'Calorías';

  @override
  String get quickAddProteinLabel => 'Proteína (g)';

  @override
  String get quickAddCarbsLabel => 'Carbohidratos (g)';

  @override
  String get quickAddFatLabel => 'Grasa (g)';

  @override
  String get quickAddEntryDefaultName => 'Añadido rápido';

  @override
  String get progressScreenTitle => 'Progreso';

  @override
  String get progressTabWeight => 'Peso';

  @override
  String get progressTabStrength => 'Fuerza';

  @override
  String get progressTabConsistency => 'Constancia';

  @override
  String get progressTabMeasurements => 'Medidas';

  @override
  String get progressWeightChartTitle => 'Peso';

  @override
  String get progressStrengthEmptyTitle => 'Aún no hay datos de fuerza';

  @override
  String get progressStrengthEmptyMessage =>
      'Termina un entrenamiento para empezar a seguir tu 1RM estimado.';

  @override
  String progressStrengthChartTitle(String exercise) {
    return '$exercise';
  }

  @override
  String get progressCurrentStreak => 'Racha actual';

  @override
  String get progressLongestStreak => 'Racha más larga';

  @override
  String get progressConsistencyLabel => 'Constancia';

  @override
  String get measurementWaist => 'Cintura';

  @override
  String get measurementNeck => 'Cuello';

  @override
  String get measurementHip => 'Cadera';

  @override
  String get measurementChest => 'Pecho';

  @override
  String get measurementBiceps => 'Bíceps';

  @override
  String get measurementThigh => 'Muslo';

  @override
  String get measurementsBodyFatHint =>
      'Añade las medidas de cintura y cuello para ver tu porcentaje de grasa corporal.';

  @override
  String measurementsBodyFatLabel(String category) {
    return 'Grasa corporal · $category';
  }

  @override
  String get bodyFatCategoryEssential => 'Grasa esencial';

  @override
  String get bodyFatCategoryAthletic => 'Atlético';

  @override
  String get bodyFatCategoryFitness => 'En forma';

  @override
  String get bodyFatCategoryAverage => 'Media';

  @override
  String get bodyFatCategoryHigh => 'Alta';

  @override
  String get measurementsAddButton => 'Añadir medida';

  @override
  String get measurementsEmptyTitle => 'Aún no hay medidas';

  @override
  String get measurementsEmptyMessage =>
      'Añade tu primera medida para empezar a hacer seguimiento.';

  @override
  String measurementsChartTitle(String measurement) {
    return '$measurement (cm)';
  }

  @override
  String get measurementsSheetTitle => 'Añadir medida';

  @override
  String measurementsFieldHint(String measurement) {
    return '$measurement (cm)';
  }

  @override
  String get commonSave => 'Guardar';

  @override
  String get profileScreenTitle => 'Perfil';

  @override
  String profileLoadError(String error) {
    return 'No se pudo cargar el perfil: $error';
  }

  @override
  String get profileEmptyTitle => 'Aún no hay perfil';

  @override
  String get profileEmptyMessage =>
      'Completa la configuración para crear tu perfil.';

  @override
  String get bioAge => 'Edad';

  @override
  String get bioHeight => 'Altura';

  @override
  String get bioWeight => 'Peso';

  @override
  String get bioLevel => 'Nivel';

  @override
  String get profileGoalsTile => 'Objetivos';

  @override
  String get profileSignOut => 'Cerrar sesión';

  @override
  String get goalsEmptyTitle => 'Sin objetivos';

  @override
  String get goalsEmptyMessage =>
      'Completa la configuración para fijar tus objetivos.';

  @override
  String get goalsCurrentLabel => 'Actual';

  @override
  String get goalsTargetLabel => 'Objetivo';

  @override
  String get goalsRemainingLabel => 'Faltan';

  @override
  String get goalsWeeklyWorkoutLabel => 'ENTRENAMIENTOS POR SEMANA';

  @override
  String get goalsDailyCalorieLabel => 'CALORÍAS DIARIAS';

  @override
  String get goalsProteinLabel => 'PROTEÍNA DIARIA';

  @override
  String get settingsWorkoutSection => 'Entrenamiento';

  @override
  String get settingsDefaultRestTime => 'Descanso predeterminado';

  @override
  String get settingsAutoStartNextSet =>
      'Iniciar la siguiente serie automáticamente';

  @override
  String get settingsWeightUnit => 'Unidad de peso';

  @override
  String get settingsDistanceUnit => 'Unidad de distancia';

  @override
  String get settingsSound => 'Sonido';

  @override
  String get settingsHaptics => 'Vibración';

  @override
  String get settingsCountdownBeep => 'Pitido de cuenta atrás (3-2-1)';

  @override
  String get settingsNutritionSection => 'Nutrición';

  @override
  String get settingsAutoCalculateTargets =>
      'Calcular objetivos automáticamente (TDEE)';

  @override
  String get settingsFoodDatabase => 'Base de datos de alimentos';

  @override
  String get settingsFoodDbGlobal => 'Global (todas)';

  @override
  String get settingsFoodDbTurkey => 'Turquía';

  @override
  String get settingsFoodDbGermany => 'Alemania';

  @override
  String get settingsFoodDbUK => 'Reino Unido';

  @override
  String get settingsFoodDbUS => 'Estados Unidos';

  @override
  String get settingsFoodDbFrance => 'Francia';

  @override
  String settingsManualMacroEditing(
      String calories, String protein, String carbs, String fat) {
    return 'Macros manuales: Calorías $calories · Proteína $protein g · Carbohidratos $carbs g · Grasa $fat g';
  }

  @override
  String get settingsNotificationsSection => 'Notificaciones';

  @override
  String get settingsEnableNotifications => 'Recordatorios';

  @override
  String get settingsAppearanceSection => 'Idioma';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Sistema';

  @override
  String get settingsAccountSection => 'Cuenta y soporte';

  @override
  String get muscleGroupChest => 'Pecho';

  @override
  String get muscleGroupBack => 'Espalda';

  @override
  String get muscleGroupShoulders => 'Hombros';

  @override
  String get muscleGroupBiceps => 'Bíceps';

  @override
  String get muscleGroupTriceps => 'Tríceps';

  @override
  String get muscleGroupLegs => 'Piernas';

  @override
  String get muscleGroupGlutes => 'Glúteos';

  @override
  String get muscleGroupCore => 'Core';

  @override
  String get muscleGroupCardio => 'Cardio';

  @override
  String get muscleGroupFullBody => 'Cuerpo completo';

  @override
  String get settingsSubscription => 'Suscripción';

  @override
  String get paywallTitle => 'GainStack Premium';

  @override
  String get paywallSubtitle =>
      'Registra comidas con una foto y deja que la IA planifique tu entrenamiento y tus comidas.';

  @override
  String get paywallFeatureNoAds => 'Sin anuncios';

  @override
  String get paywallFeatureAiWorkouts =>
      'Planes de entrenamiento y comidas con IA';

  @override
  String get paywallFeatureAiMeals => 'Registra comidas escribiéndolas';

  @override
  String get paywallSubscribeButton => 'Suscribirse';

  @override
  String get paywallRestoreButton => 'Restaurar compras';

  @override
  String get paywallUnavailable =>
      'Las suscripciones aún no están disponibles.';

  @override
  String get paywallAlreadySubscribed =>
      'Ya tienes Premium. Gracias por tu apoyo.';

  @override
  String get paywallPurchaseFailed =>
      'No se pudo completar la compra. Inténtalo de nuevo.';

  @override
  String get paywallRestoreSuccess => 'Compras restauradas.';

  @override
  String get paywallRestoreNone => 'No hay compras anteriores en esta cuenta.';

  @override
  String get settingsSendFeedback => 'Enviar comentarios';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidad';

  @override
  String get settingsDeleteAccount => 'Eliminar cuenta';

  @override
  String get settingsDeleteAccountConfirmTitle => '¿Eliminar tu cuenta?';

  @override
  String get settingsDeleteAccountConfirmMessage =>
      'Se eliminarán para siempre tu cuenta y todos tus datos: entrenamientos, registros de comidas, progreso, todo. No se puede deshacer.';

  @override
  String get settingsDeleteAccountConfirmButton => 'Eliminar para siempre';

  @override
  String get settingsDeleteAccountFailed =>
      'No se pudo eliminar la cuenta. Inténtalo de nuevo.';

  @override
  String settingsSecondsFormat(int seconds) {
    return '$seconds s';
  }

  @override
  String get mealCardNoItems => 'Aún no has registrado nada';

  @override
  String get mealCardAddFood => 'Añadir alimento';

  @override
  String workoutCardSummary(int minutes, int count) {
    return '$minutes min · $count ejercicios';
  }

  @override
  String exerciseCardSetsReps(int sets, int reps) {
    return '$sets × $reps';
  }

  @override
  String exerciseCardLastBest(String value) {
    return 'Última: $value';
  }

  @override
  String get restTimerLabel => 'Descanso';

  @override
  String get restTimerSubtract => '-15 s';

  @override
  String get restTimerSkip => 'Saltar descanso';

  @override
  String get restTimerAdd => '+30 s';

  @override
  String get splashTagline =>
      'Entrenamiento, comida y progreso en un solo lugar.';

  @override
  String get lineChartNoData => 'Aún no hay datos';

  @override
  String get weightLogButton => 'Registrar peso';

  @override
  String get weightFieldHint => 'Peso';

  @override
  String get navHome => 'Inicio';

  @override
  String get navWorkouts => 'Entrenar';

  @override
  String get navNutrition => 'Nutrición';

  @override
  String get navProgress => 'Progreso';

  @override
  String get navProfile => 'Perfil';

  @override
  String get weekdayInitials => 'L,M,X,J,V,S,D';

  @override
  String get streakLabel => 'días seguidos';

  @override
  String get authErrorInvalidCredentials =>
      'El correo o la contraseña no son correctos.';

  @override
  String get authErrorEmailNotConfirmed =>
      'Primero confirma tu correo. Revisa tu bandeja de entrada.';

  @override
  String get authErrorUserExists =>
      'Ya existe una cuenta con este correo. Prueba a iniciar sesión.';

  @override
  String get authErrorWeakPassword =>
      'La contraseña es demasiado débil. Usa al menos 6 caracteres.';

  @override
  String get authErrorInvalidEmail => 'Ese correo no parece válido.';

  @override
  String get authErrorRateLimited =>
      'Demasiados intentos. Espera un minuto y vuelve a intentarlo.';

  @override
  String get authErrorNetwork =>
      'Sin conexión. Revisa tu internet y vuelve a intentarlo.';

  @override
  String get authErrorGeneric =>
      'No se pudo iniciar sesión. Inténtalo de nuevo.';

  @override
  String get authErrorMissingFields => 'Introduce tu correo y tu contraseña.';

  @override
  String get authConfirmEmailSent =>
      'Te hemos enviado un enlace de confirmación. Ábrelo para terminar el registro.';

  @override
  String get notifWorkoutTitle => 'Tu entrenamiento te espera';

  @override
  String get notifWorkoutBody =>
      'Hoy aún no has registrado ningún entrenamiento. ¿Tienes 20 minutos?';

  @override
  String get notifMealTitle => 'Registra tu comida';

  @override
  String get notifLunchBody =>
      'Hora del almuerzo. Apunta lo que has comido mientras lo recuerdas.';

  @override
  String get notifDinnerBody =>
      'Hora de cenar. Apunta lo que has comido mientras lo recuerdas.';

  @override
  String get dayFullBodyA => 'Cuerpo completo A';

  @override
  String get dayFullBodyB => 'Cuerpo completo B';

  @override
  String get dayFullBodyC => 'Cuerpo completo C';

  @override
  String get dayFullBody => 'Cuerpo completo';

  @override
  String get dayUpperBodyPower => 'Tren superior · Fuerza';

  @override
  String get dayUpperBodyHypertrophy => 'Tren superior · Volumen';

  @override
  String get dayUpperBody => 'Tren superior';

  @override
  String get dayLowerBodyFocus => 'Tren inferior · Fuerza';

  @override
  String get dayLowerBody => 'Tren inferior';

  @override
  String get dayPush => 'Empuje';

  @override
  String get dayPull => 'Tirón';

  @override
  String get dayLegsCore => 'Piernas y core';

  @override
  String get dayActiveRecovery => 'Recuperación activa';

  @override
  String get dayRest => 'Descanso';

  @override
  String get programFullBody => 'Programa de cuerpo completo';

  @override
  String get programUpperLower => 'Rutina torso/pierna';

  @override
  String get exBenchPress => 'Press de banca';

  @override
  String get exInclineDumbbellPress => 'Press inclinado con mancuernas';

  @override
  String get exOverheadPress => 'Press militar';

  @override
  String get exTricepsPushdown => 'Extensión de tríceps en polea';

  @override
  String get exLateralRaise => 'Elevaciones laterales';

  @override
  String get exDeadlift => 'Peso muerto';

  @override
  String get exPullUp => 'Dominadas';

  @override
  String get exBarbellRow => 'Remo con barra';

  @override
  String get exFacePull => 'Face pull';

  @override
  String get exBicepCurl => 'Curl de bíceps';

  @override
  String get exBackSquat => 'Sentadilla';

  @override
  String get exRomanianDeadlift => 'Peso muerto rumano';

  @override
  String get exLegPress => 'Prensa de piernas';

  @override
  String get exWalkingLunge => 'Zancadas caminando';

  @override
  String get exPlank => 'Plancha';

  @override
  String get exGobletSquat => 'Sentadilla goblet';

  @override
  String get exPushUp => 'Flexiones';

  @override
  String get exDumbbellRow => 'Remo con mancuerna';

  @override
  String activeWorkoutLastTime(String value) {
    return 'La última vez: $value';
  }

  @override
  String get activeWorkoutSetHeader => 'SERIE';

  @override
  String get activeWorkoutPreviousHeader => 'ANTERIOR';

  @override
  String get activeWorkoutExercisesHeader => 'EJERCICIOS';

  @override
  String activeWorkoutCurrentSet(int number) {
    return 'Serie $number';
  }

  @override
  String activeWorkoutRestNext(String label) {
    return 'A continuación: $label';
  }

  @override
  String activeWorkoutFinishContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se guardarán las $count series que completaste.',
      one: 'Se guardará la serie que completaste.',
    );
    return '$_temp0';
  }

  @override
  String get activeWorkoutFinishSave => 'Terminar y guardar';

  @override
  String get activeWorkoutDiscard => 'Descartar entrenamiento';

  @override
  String get activeWorkoutKeepGoing => 'Seguir';

  @override
  String get activeWorkoutFinishNow => 'Terminar';

  @override
  String activeWorkoutSetsDone(int done, int total) {
    return '$done/$total series';
  }

  @override
  String workoutSummaryExerciseLine(int sets, String best) {
    String _temp0 = intl.Intl.pluralLogic(
      sets,
      locale: localeName,
      other: '$sets series',
      one: '1 serie',
    );
    return '$_temp0 · mejor $best';
  }

  @override
  String get workoutDetailMuscles => 'Músculos';

  @override
  String workoutDetailRest(int seconds) {
    return '$seconds s de descanso';
  }

  @override
  String get equipmentBarbell => 'Barra';

  @override
  String get equipmentDumbbell => 'Mancuernas';

  @override
  String get equipmentBench => 'Banco';

  @override
  String get equipmentCable => 'Polea';

  @override
  String get equipmentMachine => 'Máquinas';

  @override
  String get equipmentResistanceBand => 'Banda elástica';

  @override
  String get equipmentBodyweight => 'Peso corporal';

  @override
  String get equipmentKettlebell => 'Kettlebell';

  @override
  String get aiChatSuggestion1 => '¿Cuánta proteína necesito al día?';

  @override
  String get aiChatSuggestion2 => '¿Qué debería comer antes de entrenar?';

  @override
  String get aiChatSuggestion3 =>
      'Mi press de banca se ha estancado. ¿Qué cambio?';

  @override
  String paywallAutoRenewNote(String store) {
    return 'Se renueva automáticamente hasta que la canceles. Puedes cancelarla cuando quieras en los ajustes de $store.';
  }

  @override
  String get paywallTerms => 'Términos de uso';

  @override
  String progressionIncreaseWeight(String weight) {
    return 'Hoy +$weight. La última vez completaste todas las repeticiones';
  }

  @override
  String progressionIncreaseReps(int reps) {
    return 'Hoy +$reps reps. La última vez completaste todas las series';
  }

  @override
  String get progressionRepeat =>
      'Mismo peso. Completa todas las repeticiones para subir';

  @override
  String progressionDeload(String weight) {
    return 'Día ligero: $weight. Sin progreso en 3 sesiones, vuelve a subir';
  }

  @override
  String fuelHeavyDay(String workout, int carbs, int kcal) {
    return '$workout: +$carbs g de carbohidratos (+$kcal kcal)';
  }

  @override
  String fuelTrainingDay(int carbs, int kcal) {
    return 'Día de entreno: +$carbs g de carbohidratos (+$kcal kcal)';
  }

  @override
  String fuelRestDay(int carbs, int kcal) {
    return 'Día de descanso: −$carbs g de carbohidratos (−$kcal kcal)';
  }

  @override
  String get fuelExplainer =>
      'Los objetivos de hoy siguen tu entrenamiento. El total semanal no cambia.';

  @override
  String get fuelPostWorkoutTitle => 'Después del entreno';

  @override
  String fuelPostWorkoutProtein(int grams) {
    return 'Te faltan $grams g de proteína hoy. Una buena comida de recuperación lo resuelve.';
  }

  @override
  String get fuelPostWorkoutDone =>
      'Objetivo de proteína cumplido. La recuperación va bien.';

  @override
  String get fuelAddMeal => 'Añadir comida';

  @override
  String get portionServing => 'Ración';

  @override
  String get portionBowl => 'Bol';

  @override
  String get portionLadle => 'Cucharón';

  @override
  String get portionSlice => 'Rebanada';

  @override
  String get portionPiece => 'Unidad';

  @override
  String get portionGlass => 'Vaso';

  @override
  String get portionTbsp => 'Cucharada';

  @override
  String get portionHandful => 'Puñado';

  @override
  String get portionSkewer => 'Brocheta';

  @override
  String get portionWrap => 'Wrap';

  @override
  String get photoLogButton => 'Foto de tu plato';

  @override
  String get photoLogHint =>
      'La IA reconoce los platos y estima las porciones.';

  @override
  String get photoSourceCamera => 'Cámara';

  @override
  String get photoSourceGallery => 'Galería';

  @override
  String get photoAnalyzing => 'Analizando tu plato…';

  @override
  String get photoNoFood => 'No se encontró comida en la foto.';

  @override
  String get mealReviewTitle => 'Revisa antes de añadir';

  @override
  String get mealReviewSubtitle =>
      'Son estimaciones de la IA. Quita lo que no sea correcto.';

  @override
  String mealReviewAdd(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Añadir $count elementos',
      one: 'Añadir 1 elemento',
    );
    return '$_temp0';
  }

  @override
  String get checkinTitle => 'Revisión semanal';

  @override
  String get checkinTraining => 'Entrenamiento';

  @override
  String checkinSessions(int done, int target) {
    return '$done de $target entrenos';
  }

  @override
  String checkinVolumeChange(String change) {
    return 'Volumen $change frente a la semana pasada';
  }

  @override
  String checkinVolumeTotal(String volume) {
    return 'Volumen total $volume';
  }

  @override
  String checkinPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuevos récords',
      one: '1 nuevo récord',
      zero: 'Sin nuevos récords',
    );
    return '$_temp0';
  }

  @override
  String get checkinEnergy => 'Energía';

  @override
  String get checkinAvgIntake => 'Ingesta media';

  @override
  String get checkinWeightTrend => 'Tendencia de peso';

  @override
  String checkinPerWeek(String value) {
    return '$value / semana';
  }

  @override
  String get checkinMaintenance => 'Mantenimiento estimado';

  @override
  String checkinNeedMoreData(int days) {
    return 'Para estimar tus necesidades reales, registra comidas al menos 7 días y pésate dos veces con una semana de diferencia. Días registrados: $days.';
  }

  @override
  String get checkinTarget => 'Tu objetivo';

  @override
  String checkinSuggest(int from, int to) {
    return '$from → $to kcal al día';
  }

  @override
  String checkinSuggestCarbs(int from, int to) {
    return 'Carbohidratos $from → $to g. Proteína y grasa no cambian.';
  }

  @override
  String get checkinOnTrack =>
      'Vas al ritmo de tu objetivo. Mantén los objetivos actuales.';

  @override
  String get checkinApply => 'Actualizar objetivos';

  @override
  String get checkinKeep => 'Mantener objetivos';

  @override
  String get checkinApplied => 'Objetivos actualizados.';

  @override
  String get checkinCoachButton => 'Ver la opinión del coach';

  @override
  String get checkinCoachTitle => 'Coach';

  @override
  String get checkinDueTitle => 'Tu revisión semanal está lista';

  @override
  String get checkinDueBody =>
      'Mira cómo fue la semana y ajusta tus objetivos.';

  @override
  String get checkinDone => 'Listo';

  @override
  String get liveRestTitle => 'Descanso';

  @override
  String liveNext(String what) {
    return 'Siguiente: $what';
  }

  @override
  String get livePaused => 'En pausa';

  @override
  String liveSetTarget(int set, String weight, int reps) {
    return 'Serie $set · $weight × $reps';
  }

  @override
  String liveSetReps(int set, int reps) {
    return 'Serie $set · $reps reps';
  }

  @override
  String get restOverTitle => 'Se acabó el descanso';

  @override
  String get widgetKcalLeft => 'kcal restantes';

  @override
  String get widgetProtein => 'Proteína';

  @override
  String get widgetStreak => 'días seguidos';

  @override
  String get widgetRestDay => 'Día de descanso';

  @override
  String get portionCup => 'Taza';

  @override
  String get portionScoop => 'Bola';

  @override
  String get programsTitle => 'Mis programas';

  @override
  String get programsActive => 'Activo';

  @override
  String get programSourceStarter => 'Inicial';

  @override
  String get programSourceAi => 'Coach IA';

  @override
  String get programSourceCustom => 'Propio';

  @override
  String programsTrainingDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días de entreno',
      one: '1 día de entreno',
    );
    return '$_temp0';
  }

  @override
  String get programsUse => 'Usar este programa';

  @override
  String get programsEdit => 'Editar';

  @override
  String get programsDuplicate => 'Duplicar';

  @override
  String get programsDelete => 'Eliminar';

  @override
  String get programsDeleteTitle => '¿Eliminar este programa?';

  @override
  String get programsDeleteBody =>
      'Solo se elimina el plan. Tus entrenos registrados y récords se quedan.';

  @override
  String programsCopyName(String name) {
    return '$name (copia)';
  }

  @override
  String get programsCreateAi => 'Crear con IA';

  @override
  String get programsCreateOwn => 'Crear el tuyo';

  @override
  String programsSwitched(String name) {
    return 'Programa activo: $name';
  }

  @override
  String get programsAiConfirmTitle => '¿Crear un programa nuevo con IA?';

  @override
  String get programsAiConfirmBody =>
      'Tu coach IA crea una semana nueva a partir de tu perfil y la convierte en tu programa activo. Tu programa actual se queda en Mis programas, así que puedes volver cuando quieras.';

  @override
  String get programsAiConfirmAction => 'Crear';

  @override
  String get programsAiCreating => 'Tu coach está creando el programa…';

  @override
  String programsAiCreated(String name) {
    return 'Nuevo programa listo: $name';
  }

  @override
  String programsActionFailed(String error) {
    return 'No funcionó: $error';
  }

  @override
  String get programEditorNewTitle => 'Nuevo programa';

  @override
  String get programEditorEditTitle => 'Editar programa';

  @override
  String get programEditorName => 'Nombre del programa';

  @override
  String get programEditorDefaultName => 'Mi programa';

  @override
  String get programEditorSaved => 'Programa guardado';

  @override
  String get programEditorNeedsTraining => 'Añade al menos un día de entreno';

  @override
  String get programEditorUnsavedTitle => '¿Salir sin guardar?';

  @override
  String get programEditorLeave => 'Salir';

  @override
  String get programEditorKeepEditing => 'Seguir editando';

  @override
  String programEditorExercises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ejercicios',
      one: '1 ejercicio',
      zero: 'Aún sin ejercicios',
    );
    return '$_temp0';
  }

  @override
  String get programEditorRestDay => 'Día de descanso';

  @override
  String get dayEditorName => 'Nombre del entreno';

  @override
  String get dayEditorDefaultName => 'Entreno';

  @override
  String get dayEditorDuration => 'Duración';

  @override
  String get dayEditorAddExercise => 'Añadir ejercicio';

  @override
  String get dayEditorReorderHint => 'Mantén pulsado y arrastra para ordenar';

  @override
  String get exercisePickerSearch => 'Buscar ejercicios';

  @override
  String get exercisePickerAll => 'Todos';

  @override
  String exercisePickerCustom(String name) {
    return 'Añadir «$name»';
  }

  @override
  String get exerciseEditorSets => 'Series';

  @override
  String get exerciseEditorReps => 'Reps';

  @override
  String get exerciseEditorSeconds => 'Segundos';

  @override
  String get exerciseEditorWeight => 'Peso';

  @override
  String get exerciseEditorRest => 'Descanso';

  @override
  String exerciseEditorRestValue(int seconds) {
    return '$seconds s';
  }

  @override
  String get exerciseEditorRemove => 'Quitar ejercicio';

  @override
  String get paywallFeaturePhoto =>
      'Haz una foto del plato y ve calorías y macros';

  @override
  String get paywallFeatureWeeklyReview => 'Revisión semanal de tu coach';

  @override
  String paywallFeatureChat(int premium, int free) {
    return '$premium mensajes al coach al día en vez de $free';
  }

  @override
  String get paywallPlanYearly => 'Anual';

  @override
  String get paywallPlanMonthly => 'Mensual';

  @override
  String get paywallPlanWeekly => 'Semanal';

  @override
  String paywallPricePerYear(String price) {
    return '$price / año';
  }

  @override
  String paywallPricePerMonth(String price) {
    return '$price / mes';
  }

  @override
  String paywallPricePerWeek(String price) {
    return '$price / semana';
  }

  @override
  String paywallMonthlyEquivalent(String price) {
    return 'Equivale a $price al mes';
  }

  @override
  String paywallSave(int percent) {
    return 'Ahorra $percent %';
  }

  @override
  String paywallTrialButton(int days) {
    return 'Prueba $days días gratis';
  }

  @override
  String paywallTrialNote(int days, String price) {
    return '$days días gratis, después $price.';
  }

  @override
  String get paywallWelcome => 'Ya tienes Premium.';

  @override
  String photoFreeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos gratis hoy',
      one: '1 foto gratis hoy',
      zero: 'Ya has usado tu foto gratis de hoy',
    );
    return '$_temp0';
  }

  @override
  String aiChatFreeLimitReached(int premium) {
    return 'Has gastado tus mensajes gratis de hoy. Con Premium tienes $premium al día.';
  }

  @override
  String get premiumSeePlans => 'Ver Premium';

  @override
  String get aiConsentTitle => '¿Compartir datos con la IA de Google?';

  @override
  String get aiConsentIntro =>
      'Las funciones de IA de GainStack usan Google Gemini. Cuando usas una, se envía esto a Google:';

  @override
  String get aiConsentItemMeals => 'Fotos y descripciones de tus comidas';

  @override
  String get aiConsentItemChat => 'Tus mensajes al coach';

  @override
  String get aiConsentItemProfile =>
      'Para programas: edad, sexo, altura, peso, objetivo, preferencias de entreno y equipo';

  @override
  String get aiConsentItemProgress =>
      'Para la revisión semanal: un resumen de calorías, evolución del peso y entrenos';

  @override
  String get aiConsentUse =>
      'No se incluyen tu nombre ni tu correo. Google puede usar este contenido para mejorar sus productos y puede leerlo personal revisor. El resto de la app funciona sin IA, y puedes cambiar de opinión en Ajustes.';

  @override
  String get aiConsentAllow => 'Permitir';

  @override
  String get aiConsentDecline => 'Ahora no';

  @override
  String get settingsAiConsent => 'Compartir datos con la IA de Google';

  @override
  String get progressTabActivity => 'Actividad';

  @override
  String historyRange(int days) {
    return '$days días';
  }

  @override
  String get historyCaloriesEaten => 'Calorías ingeridas';

  @override
  String get historyWater => 'Agua';

  @override
  String historyDailyAverage(String value) {
    return '$value al día de media';
  }

  @override
  String historyGoalDays(String goal, int count, int total) {
    return 'Objetivo $goal · cumplido $count de $total días';
  }

  @override
  String historyBest(String value) {
    return 'Mejor: $value';
  }

  @override
  String get historyNoData => 'Aún no hay registros en este periodo';

  @override
  String get historyHealthPrompt =>
      'Conecta Apple Salud para ver tus pasos y calorías activas a lo largo del tiempo';

  @override
  String get goalsTitle => 'Objetivos de hoy';

  @override
  String goalsStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Racha de $count días',
      one: 'Racha de 1 día',
    );
    return '$_temp0';
  }

  @override
  String get goalsStreakHint =>
      'Días seguidos cumpliendo al menos el 80 % de tus objetivos';

  @override
  String get goalsAllDone => 'Todo hecho por hoy. Buen trabajo.';

  @override
  String get goalsAskTitle => '¿Cuál es tu objetivo de hoy?';

  @override
  String get goalsAskBody =>
      'Añade los tuyos además de los que la app sigue por ti.';

  @override
  String get goalsAdd => 'Añadir objetivo';

  @override
  String get goalsSkip => 'Hoy no';

  @override
  String get goalsAddHint => 'p. ej. 100 sentadillas, sin azúcar';

  @override
  String get goalsRecent => 'De los últimos días';

  @override
  String get goalWorkout => 'Termina el entreno de hoy';

  @override
  String goalSteps(String steps) {
    return 'Camina $steps pasos';
  }

  @override
  String goalWater(String liters) {
    return 'Bebe $liters L de agua';
  }

  @override
  String goalProtein(int grams) {
    return 'Toma $grams g de proteína';
  }

  @override
  String goalMeals(int count) {
    return 'Registra $count comidas';
  }

  @override
  String historyOnTargetDays(String goal, int count, int total) {
    return 'Objetivo $goal ± 10 % · en objetivo $count de $total días';
  }

  @override
  String get feedbackSubject => 'Comentarios sobre GainStack';

  @override
  String feedbackBody(String version, String os, String language) {
    return 'Cuéntanos qué funciona, qué no o qué te gustaría ver:\n\n\n\n---\nApp $version · $os · $language';
  }

  @override
  String feedbackNoMailApp(String email) {
    return 'No hay ninguna app de correo configurada. Escríbenos a $email';
  }

  @override
  String get feedbackCopy => 'Copiar';

  @override
  String get goalsTodayOnly => 'Solo hoy';

  @override
  String get goalsEveryDay => 'Cada día';

  @override
  String get goalsEveryDayHint =>
      'Estará en tu lista cada día hasta que lo quites.';

  @override
  String goalsStopTitle(String title) {
    return '¿Dejar de mostrar «$title» cada día?';
  }

  @override
  String get goalsStopBody =>
      'Sale de tu lista desde hoy. Los días pasados siguen contando para tu racha.';

  @override
  String get goalsStop => 'Quitar';

  @override
  String get goalsAskTitleExtra => '¿Algo extra para hoy?';

  @override
  String get editEntryTitle => 'Editar alimento';

  @override
  String get editEntryName => 'Nombre';

  @override
  String get editEntryAmount => 'Cantidad (g)';

  @override
  String get editEntryMeal => 'Comida';

  @override
  String get editEntryDelete => 'Quitar del registro';

  @override
  String activeWorkoutEndExercise(int done, int total) {
    return 'Terminar este ejercicio ($done/$total series)';
  }

  @override
  String get activeWorkoutExercisesHint =>
      'Toca cualquier ejercicio para hacerlo ahora.';

  @override
  String get activeWorkoutDoNow => 'Hacer ya';

  @override
  String get activeWorkoutSkipped => 'Omitido';

  @override
  String get rewardedAdUnavailable =>
      'Ahora no hay ningún vídeo disponible. Inténtalo de nuevo en un rato.';

  @override
  String aiChatWatchAdForMessages(int count) {
    return 'Ver un vídeo: +$count mensajes';
  }

  @override
  String get photoFreeUsedUp => 'Ya has usado tu foto gratis de hoy';

  @override
  String get photoWatchAdForOne => 'Vídeo: 1 escaneo más';

  @override
  String weightChangeSince(String change, String date) {
    return '$change desde el $date';
  }

  @override
  String weightToGoal(String amount) {
    return '$amount para tu meta';
  }

  @override
  String get weightGoalReached => 'Meta alcanzada';

  @override
  String get activeWorkoutSwap => 'Cambiar';

  @override
  String activeWorkoutSwapTitle(String exercise) {
    return 'En lugar de $exercise';
  }

  @override
  String get activeWorkoutAddExercise => 'Añadir ejercicio';

  @override
  String get homeOtherWorkout => 'Hacer otro entrenamiento';

  @override
  String get workoutPickerTitle => '¿Qué entrenas hoy?';

  @override
  String get workoutPickerMissed => 'Pendiente';

  @override
  String get workoutPickerDone => 'Hecho';

  @override
  String get workoutPickerFree => 'Entrenamiento libre';

  @override
  String get workoutPickerFreeHint => 'Elige los ejercicios sobre la marcha';

  @override
  String get workoutPickerFirstExercise => 'Elige tu primer ejercicio';

  @override
  String get mealPlanTitle => 'Plan de comidas';

  @override
  String get mealPlansTitle => 'Mis planes de comidas';

  @override
  String get mealPlanManage => 'Ver semana';

  @override
  String get mealPlanNothingPlanned => 'No hay nada planeado para este día.';

  @override
  String get mealPlanStartTitle => 'Planifica tus comidas';

  @override
  String get mealPlanStartBody => 'Marca cada comida y quedará registrada.';

  @override
  String mealPlanEaten(int done, int total) {
    return '$done de $total hechas';
  }

  @override
  String mealPlanMealMacros(int kcal, int protein) {
    return '$kcal kcal · $protein g de proteína';
  }

  @override
  String get mealPlanSaveFailed =>
      'No se pudo guardar. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get mealPlanAiTitle => 'Tu semana, planificada';

  @override
  String get mealPlanAiBody =>
      'Según tus objetivos de calorías y macros, con más carbohidratos los días de entrenamiento.';

  @override
  String get mealPlanAiMealsPerDay => 'Comidas al día';

  @override
  String get mealPlanAiAvoid => 'Evitar';

  @override
  String get mealPlanAiAvoidHint => 'Cacahuetes, pescado, lactosa…';

  @override
  String get mealPlanAiWishes => '¿Algo más?';

  @override
  String get mealPlanAiWishesHint =>
      'Desayunos rápidos, barato, cocinar una vez para dos días…';

  @override
  String get mealPlanAiAllergyNote =>
      'Si tienes alergias, revisa tú cada ingrediente. La IA puede equivocarse.';

  @override
  String get mealPlanAiCreate => 'Crear mi plan';

  @override
  String get mealPlanAiCreating =>
      'Preparando tu semana. Puede tardar hasta un minuto.';

  @override
  String get mealPlanAiFailed =>
      'No se pudo crear el plan. Inténtalo de nuevo en un minuto.';

  @override
  String get mealPlanUse => 'Usar este plan';

  @override
  String mealPlanSwitched(String name) {
    return 'Ahora sigues $name';
  }

  @override
  String get mealPlanDeleteTitle => '¿Eliminar este plan?';

  @override
  String get mealPlanDeleteBody =>
      'Las comidas que ya marcaste siguen en tu diario.';

  @override
  String mealPlanAverage(String kcal) {
    return '$kcal kcal al día';
  }

  @override
  String get mealPlanDefaultName => 'Mi plan de comidas';

  @override
  String get mealPlanNewTitle => 'Nuevo plan de comidas';

  @override
  String get mealPlanName => 'Nombre del plan';

  @override
  String get mealPlanAddMeal => 'Añadir comida';

  @override
  String get mealPlanCopyDay => 'Copiar este día a otros';

  @override
  String mealPlanCopyTitle(String day) {
    return 'Copiar $day a';
  }

  @override
  String get mealPlanCopyBody => 'Reemplaza lo planeado para esos días.';

  @override
  String get mealPlanCopyAction => 'Copiar';

  @override
  String mealPlanCopied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copiado a $count días',
      one: 'Copiado a 1 día',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanNeedsMeals => 'Añade primero al menos una comida';

  @override
  String get mealPlanSaved => 'Plan guardado';

  @override
  String get mealPlanNotFound => 'Este plan ya no existe';

  @override
  String get aiConsentItemMealPlans =>
      'Para planes de comidas: objetivos de calorías y macros, dieta, alimentos a evitar y tus peticiones';

  @override
  String get consistencyLegendWorkout => 'Entrenamiento';

  @override
  String get consistencyLegendMissed => 'Perdido';

  @override
  String get consistencyLegendMeals => 'Comidas';

  @override
  String get consistencyTapDay => 'Toca un día para ver qué hiciste';

  @override
  String get consistencyProgram => 'Programa';

  @override
  String consistencyProgramDetail(int done, int planned) {
    return '$done de $planned entrenamientos';
  }

  @override
  String get consistencyNoProgram => 'Nada planeado aún este mes';

  @override
  String consistencyMealsDetail(int done, int planned) {
    return '$done de $planned comidas';
  }

  @override
  String get consistencyNoMealPlan => 'Sin plan de comidas este mes';

  @override
  String get consistencyWorkouts => 'Entrenamientos';

  @override
  String get consistencyRecords => 'Récords';

  @override
  String get consistencyVolumeTitle => 'Peso levantado por semana';

  @override
  String consistencyVolumeWeek(String amount) {
    return '$amount esta semana';
  }

  @override
  String get dayDetailWorkout => 'Entrenamiento';

  @override
  String get dayDetailNutrition => 'Nutrición';

  @override
  String get dayDetailNoWorkout => 'Sin entrenamiento registrado';

  @override
  String dayDetailPlanned(String name) {
    return 'Tu programa tenía $name este día.';
  }

  @override
  String get dayDetailRest => 'No te faltó nada este día.';

  @override
  String get dayDetailLifted => 'Levantado';

  @override
  String get dayDetailSetsDone => 'Series';

  @override
  String dayDetailMinutes(int count) {
    return '$count min';
  }

  @override
  String dayDetailFollowed(int percent, int done, int planned) {
    return '$percent% del programa · $done de $planned series';
  }

  @override
  String get dayDetailSkipped => 'Sin hacer';

  @override
  String dayDetailSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series',
      one: '1 serie',
    );
    return '$_temp0';
  }

  @override
  String get dayDetailNotInPlan => 'Fuera del programa';

  @override
  String dayDetailSetsShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltaron $count series',
      one: 'Faltó 1 serie',
    );
    return '$_temp0';
  }

  @override
  String get dayDetailEaten => 'Lo que comiste';

  @override
  String get dayDetailNothingLogged => 'No se registró comida este día.';

  @override
  String get pastWorkoutAdd => 'Sí entrené este día';

  @override
  String get pastWorkoutTitle => '¿Qué entrenamiento hiciste?';

  @override
  String get pastWorkoutConfirm =>
      'Se registrarán todas las series con los pesos y repeticiones de tu programa.';

  @override
  String get dayDetailStandIn => 'En sustitución';

  @override
  String get measurementsHistory => 'Por fecha';

  @override
  String get measurementsNoChange => 'Sin cambios';

  @override
  String measurementsLast(String value) {
    return 'Última: $value';
  }

  @override
  String get measurementsEditTitle => 'Editar medidas';

  @override
  String measurementsInvalid(String name) {
    return 'Revisa el número de $name.';
  }

  @override
  String get measurementsNothingEntered => 'Introduce al menos una medida.';

  @override
  String get measurementsDeleteTitle => '¿Eliminar las medidas de esta fecha?';

  @override
  String get measurementShoulders => 'Hombros';

  @override
  String get measurementForearm => 'Antebrazo';

  @override
  String get measurementCalf => 'Pantorrilla';

  @override
  String get workoutDoneToday => 'Hecho hoy';

  @override
  String workoutDoneOn(String day) {
    return 'Hecho el $day';
  }

  @override
  String get workoutSeeResult => 'Ver resultado';

  @override
  String get workoutDoAgain => 'Repetir';

  @override
  String setRepsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reps.',
      one: '1 rep.',
    );
    return '$_temp0';
  }

  @override
  String get settingsCredits => 'Créditos';

  @override
  String get creditsPhotosTitle => 'Fotos de ejercicios';

  @override
  String get creditsPhotosBody =>
      'De la comunidad de wger.de, con licencias Creative Commons. Abre una foto para ver su autor y su licencia. Las fotos se escalan y recortan.';

  @override
  String get creditsFoodTitle => 'Datos de alimentos envasados';

  @override
  String get creditsFoodBody =>
      'Contiene información de Open Food Facts, disponible bajo la Open Database License (ODbL).';

  @override
  String get creditsOpenSourceTitle => 'Software de código abierto';

  @override
  String get creditsOpenSourceBody =>
      'Licencias de las bibliotecas y fuentes utilizadas';

  @override
  String photoCredit(String author, String license) {
    return 'Foto: $author, $license';
  }

  @override
  String get foodGroupGrains => 'Cereales';

  @override
  String get foodGroupProtein => 'Proteína';

  @override
  String get foodGroupDairy => 'Lácteos';

  @override
  String get foodGroupVegetables => 'Verduras';

  @override
  String get foodGroupFruit => 'Fruta';

  @override
  String get foodGroupMeals => 'Platos';

  @override
  String get foodGroupSweets => 'Dulces';

  @override
  String get foodGroupDrinks => 'Bebidas';

  @override
  String get settingsAppSection => 'Aplicación';
}
