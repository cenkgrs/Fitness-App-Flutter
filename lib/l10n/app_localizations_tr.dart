// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'GainStack';

  @override
  String get settingsScreenTitle => 'Ayarlar';

  @override
  String get authSignUpTitle => 'Hesap oluştur';

  @override
  String get authSignInTitle => 'Tekrar hoş geldin';

  @override
  String get authSignUpSubtitle =>
      'Hesabını oluştur, planını birlikte kuralım.';

  @override
  String get authSignInSubtitle => 'Giriş yap ve kaldığın yerden devam et.';

  @override
  String get authContinueWithApple => 'Apple ile devam et';

  @override
  String get authContinueWithGoogle => 'Google ile devam et';

  @override
  String get authOrWithEmail => 'veya e-posta ile';

  @override
  String get authEmailHint => 'E-posta';

  @override
  String get authPasswordHint => 'Şifre';

  @override
  String get authSignUpButton => 'Kayıt ol';

  @override
  String get authSignInButton => 'Giriş yap';

  @override
  String get authSwitchToSignIn => 'Zaten hesabın var mı? Giriş yap';

  @override
  String get authSwitchToSignUp => 'Hesabın yok mu? Kayıt ol';

  @override
  String get authForgotPassword => 'Şifremi unuttum';

  @override
  String get authResetPasswordTitle => 'Şifreyi sıfırla';

  @override
  String get authResetPasswordMessage =>
      'E-postanı gir, sana bir sıfırlama linki gönderelim.';

  @override
  String get authResetPasswordSend => 'Sıfırlama linki gönder';

  @override
  String get authResetPasswordSent =>
      'Bu e-posta kayıtlıysa bir sıfırlama linki gönderildi.';

  @override
  String get authResetPasswordFailed =>
      'Sıfırlama linki gönderilemedi. Tekrar dene.';

  @override
  String get authNewPasswordTitle => 'Yeni şifre belirle';

  @override
  String get authNewPasswordHint => 'Yeni şifre';

  @override
  String get authNewPasswordButton => 'Şifreyi güncelle';

  @override
  String get authNewPasswordSuccess => 'Şifre güncellendi.';

  @override
  String get onboardingContinue => 'Devam et';

  @override
  String get onboardingWelcomeHeadline => 'Antrenman ve beslenme, tek planda.';

  @override
  String get onboardingWelcomeSubtitle =>
      'Birkaç kısa soru soralım, sonra sana uygun bir program ve kalori hedefi çıkaralım.';

  @override
  String get onboardingGetStarted => 'Başlayalım';

  @override
  String get onboardingNameTitle => 'Sana nasıl hitap edelim?';

  @override
  String get onboardingNameHint => 'Adın';

  @override
  String get onboardingGenderTitle => 'Cinsiyetin nedir?';

  @override
  String get onboardingGenderMale => 'Erkek';

  @override
  String get onboardingGenderFemale => 'Kadın';

  @override
  String get onboardingGenderUnspecified => 'Belirtmek istemiyorum';

  @override
  String get onboardingAgeTitle => 'Yaşın kaç?';

  @override
  String get onboardingHeightTitle => 'Boyun (cm)';

  @override
  String get onboardingWeightTitle => 'Kilon (kg)';

  @override
  String get onboardingTargetWeightTitle => 'Hedef kilon (kg)';

  @override
  String get onboardingFitnessLevelTitle => 'Fitness seviyen nedir?';

  @override
  String get fitnessBeginnerLabel => 'Başlangıç';

  @override
  String get fitnessBeginnerSubtitle => 'Temel formları öğreniyorum (0-1 yıl)';

  @override
  String get fitnessIntermediateLabel => 'Orta seviye';

  @override
  String get fitnessIntermediateSubtitle => 'Düzenli kaldırıyorum (1-3 yıl)';

  @override
  String get fitnessAdvancedLabel => 'İleri seviye';

  @override
  String get fitnessAdvancedSubtitle =>
      'Ağır antrenman ve periyodizasyon (3+ yıl)';

  @override
  String get onboardingPrimaryGoalTitle => 'Ana hedefin nedir?';

  @override
  String get goalLoseWeight => 'Kilo vermek';

  @override
  String get goalBuildMuscle => 'Kas kazanmak';

  @override
  String get goalLoseFat => 'Yağ oranını azaltmak';

  @override
  String get goalMaintainFitness => 'Formda kalmak';

  @override
  String get onboardingDaysPerWeekTitle =>
      'Haftada kaç gün antrenman yapmak istersin?';

  @override
  String get onboardingMostPopular => 'En çok seçilen';

  @override
  String get onboardingDurationTitle => 'Antrenman süren ne kadar olsun?';

  @override
  String onboardingDurationMinutes(int minutes) {
    return '$minutes dk';
  }

  @override
  String get onboardingLocationTitle => 'Nerede antrenman yapıyorsun?';

  @override
  String get locationGym => 'Spor Salonu';

  @override
  String get locationHome => 'Ev';

  @override
  String get locationBoth => 'Her ikisi';

  @override
  String get onboardingEquipmentLabel => 'Ekipman';

  @override
  String get onboardingActivityLevelTitle => 'Günlük aktivite seviyen nedir?';

  @override
  String get activitySedentaryLabel => 'Hareketsiz';

  @override
  String get activitySedentarySubtitle => 'Masa başı iş, az hareket';

  @override
  String get activityModeratelyActiveLabel => 'Orta aktif';

  @override
  String get activityModeratelyActiveSubtitle => 'Günde ~7.500 adım';

  @override
  String get activityVeryActiveLabel => 'Çok aktif';

  @override
  String get activityVeryActiveSubtitle => 'Günde 10.000+ adım, fiziksel iş';

  @override
  String get onboardingNutritionPrefTitle => 'Beslenme tercihin nedir?';

  @override
  String get nutritionStandard => 'Standart';

  @override
  String get nutritionHighProtein => 'Yüksek protein';

  @override
  String get nutritionKeto => 'Ketojenik';

  @override
  String get nutritionVegetarian => 'Vejetaryen';

  @override
  String get nutritionVegan => 'Vegan';

  @override
  String get onboardingCalculatingLine1 => 'Kalori ihtiyacın hesaplanıyor…';

  @override
  String get onboardingCalculatingLine2 => 'Haftalık programın hazırlanıyor…';

  @override
  String onboardingPlanReadyTitle(String name) {
    return '$name, planın hazır';
  }

  @override
  String get onboardingDefaultName => 'Sporcu';

  @override
  String get onboardingDailyCalories => 'Günlük kalori';

  @override
  String get macroProtein => 'Protein';

  @override
  String get macroCarbs => 'Karbonhidrat';

  @override
  String get macroFat => 'Yağ';

  @override
  String onboardingDaysPerWeekProgram(int days) {
    return 'Haftada $days gün';
  }

  @override
  String get onboardingPlanTagline => 'Kuvvet ve vücut kompozisyonu';

  @override
  String get onboardingStartMyPlan => 'Planıma başla';

  @override
  String get homeGreetingMorning => 'Günaydın';

  @override
  String get homeGreetingAfternoon => 'İyi günler';

  @override
  String get homeGreetingEvening => 'İyi akşamlar';

  @override
  String get homeDefaultAthleteName => 'Sporcu';

  @override
  String homeCaloriesLeft(int count) {
    return '$count kaldı';
  }

  @override
  String get homeTodaysWorkoutLabel => 'BUGÜNÜN ANTRENMANI';

  @override
  String get homeRestDayMessage =>
      'Bugün dinlenme günü. Toparlanma da programın parçası.';

  @override
  String get homeNoWorkoutPlanned => 'Henüz planlanmış antrenman yok.';

  @override
  String homeWorkoutSummary(int minutes, int count) {
    return '$minutes dk · $count egzersiz';
  }

  @override
  String get homeStartWorkout => 'Antrenmana başla';

  @override
  String get homeWeightGoalLabel => 'KİLO HEDEFİ';

  @override
  String homeWeightRemaining(String weight) {
    return 'Hedefe $weight kaldı';
  }

  @override
  String get homeQuickActionAddMeal => 'Öğün ekle';

  @override
  String get homeQuickActionLogWeight => 'Kilo gir';

  @override
  String get homeQuickActionViewProgress => 'İlerleme';

  @override
  String genericError(String error) {
    return 'Hata: $error';
  }

  @override
  String get commonCancel => 'İptal';

  @override
  String get weekdayMonday => 'Pazartesi';

  @override
  String get weekdayTuesday => 'Salı';

  @override
  String get weekdayWednesday => 'Çarşamba';

  @override
  String get weekdayThursday => 'Perşembe';

  @override
  String get weekdayFriday => 'Cuma';

  @override
  String get weekdaySaturday => 'Cumartesi';

  @override
  String get weekdaySunday => 'Pazar';

  @override
  String get workoutsScreenTitle => 'Bu hafta';

  @override
  String get workoutsAiUpdateTooltip => 'Yapay zekâyla yeni program';

  @override
  String workoutsAiUpdateFailedSnackbar(String error) {
    return 'Yapay zekâ programı oluşturamadı: $error';
  }

  @override
  String workoutsFailedToLoad(String error) {
    return 'Program yüklenemedi: $error';
  }

  @override
  String get workoutsOnboardingCta =>
      'Haftalık programını oluşturmak için kurulumu tamamla.';

  @override
  String get workoutsCreateMyPlan => 'Planımı oluştur';

  @override
  String get activeWorkoutNoExercises => 'Bu gün için egzersiz yok.';

  @override
  String activeWorkoutExerciseCounter(int current, int total) {
    return '$total egzersizden $current.';
  }

  @override
  String activeWorkoutSetCounter(int current, int total) {
    return 'Set $current / $total';
  }

  @override
  String activeWorkoutTarget(String weight, String reps) {
    return 'Hedef: $weight kg × $reps tekrar';
  }

  @override
  String get activeWorkoutWeightLabel => 'AĞIRLIK (KG)';

  @override
  String get activeWorkoutRepsLabel => 'TEKRAR';

  @override
  String get activeWorkoutSkipExercise => 'Egzersizi atla';

  @override
  String get activeWorkoutAddSet => 'Set ekle';

  @override
  String get activeWorkoutCompleteSet => 'Seti tamamla';

  @override
  String get activeWorkoutEndTitle => 'Antrenmanı bitir?';

  @override
  String get activeWorkoutEndContent => 'Bu seanstaki ilerlemen kaybolacak.';

  @override
  String get activeWorkoutEndConfirm => 'Antrenmanı bitir';

  @override
  String get workoutDetailNotFound => 'Antrenman bulunamadı';

  @override
  String get workoutDetailStartButton => 'Antrenmana başla';

  @override
  String get workoutSummarySessionNotFound => 'Seans bulunamadı';

  @override
  String get workoutSummaryComplete => 'Antrenman tamamlandı';

  @override
  String get workoutSummaryDuration => 'Süre';

  @override
  String get workoutSummaryTotalVolume => 'Toplam hacim';

  @override
  String get workoutSummarySetsCompleted => 'Tamamlanan set';

  @override
  String get workoutSummaryEstCalories => 'Tahmini kalori';

  @override
  String workoutSummaryNewPr(String weight, String reps) {
    return 'Yeni rekor: $weight × $reps';
  }

  @override
  String get workoutSummaryEncouragement =>
      'İyi seanstı. Kaydettiğin her set, gelecek haftanın planını daha isabetli yapıyor.';

  @override
  String get workoutSummaryFinish => 'Bitir';

  @override
  String get commonAdd => 'Ekle';

  @override
  String get nutritionToday => 'Bugün';

  @override
  String nutritionCaloriesProgress(int consumed, int goal) {
    return '$consumed / $goal kcal';
  }

  @override
  String get mealTypeBreakfast => 'Kahvaltı';

  @override
  String get mealTypeLunch => 'Öğle yemeği';

  @override
  String get mealTypeDinner => 'Akşam yemeği';

  @override
  String get mealTypeSnack => 'Atıştırmalık';

  @override
  String foodLoggerTitle(String mealType) {
    return '$mealType Ekle';
  }

  @override
  String get foodLoggerSearchTab => 'Ara';

  @override
  String get foodLoggerQuickAddTab => 'Hızlı ekle';

  @override
  String get foodLoggerSearchHint => 'Yemek veya marka ara...';

  @override
  String get barcodeScannerTitle => 'Barkod tara';

  @override
  String get barcodeScannerHint => 'Kamerayı ürün barkoduna doğrult';

  @override
  String get barcodeScannerNotFound => 'Bu barkoda ait ürün bulunamadı.';

  @override
  String get aiChatTitle => 'AI Koç';

  @override
  String get aiChatInputHint =>
      'Antrenman, beslenme veya toparlanma hakkında sor';

  @override
  String get aiChatEmptyState =>
      'Antrenman, beslenme veya toparlanma hakkında istediğini sor.';

  @override
  String aiChatRemainingToday(int count) {
    return 'Bugün $count mesaj hakkın kaldı';
  }

  @override
  String get aiChatLimitReached =>
      'Bugünkü mesaj hakkın doldu. Yarın yenilenir.';

  @override
  String healthConnectPrompt(String app) {
    return 'Adım ve yakılan kaloriyi görmek için $app bağlantısını aç';
  }

  @override
  String get healthStepsLabel => 'Adım';

  @override
  String get healthCaloriesBurnedLabel => 'Aktif kcal';

  @override
  String get achievementsTitle => 'Başarılar';

  @override
  String achievementsUnlockedCount(int unlocked, int total) {
    return '$unlocked/$total açıldı';
  }

  @override
  String get achievementFirstWorkoutTitle => 'İlk Adım';

  @override
  String get achievementFirstWorkoutDesc => 'İlk antrenmanını tamamla';

  @override
  String get achievementWorkout5Title => 'Başlangıç';

  @override
  String get achievementWorkout5Desc => '5 antrenman tamamla';

  @override
  String get achievementWorkout25Title => 'Kararlı';

  @override
  String get achievementWorkout25Desc => '25 antrenman tamamla';

  @override
  String get achievementWorkout100Title => 'Yüzler Kulübü';

  @override
  String get achievementWorkout100Desc => '100 antrenman tamamla';

  @override
  String get achievementFirstPrTitle => 'Yeni Rekor';

  @override
  String get achievementFirstPrDesc => 'İlk kişisel rekorunu kır';

  @override
  String get achievementStreak3Title => 'Tempoda';

  @override
  String get achievementStreak3Desc => '3 günlük antrenman serisi';

  @override
  String get achievementStreak7Title => 'Bir Hafta Güçlü';

  @override
  String get achievementStreak7Desc => '7 günlük antrenman serisi';

  @override
  String get achievementStreak30Title => 'Durdurulamaz';

  @override
  String get achievementStreak30Desc => '30 günlük antrenman serisi';

  @override
  String get achievementWeightLogged5Title => 'Takipte';

  @override
  String get achievementWeightLogged5Desc => 'Kilonu 5 kez kaydet';

  @override
  String get achievementWeightLogged30Title => 'Veri Odaklı';

  @override
  String get achievementWeightLogged30Desc => 'Kilonu 30 kez kaydet';

  @override
  String get waterCardTitle => 'Su';

  @override
  String waterCardAmount(int consumed, int goal) {
    return '$consumed/$goal ml';
  }

  @override
  String get foodLoggerNoResultsTitle => 'Sonuç yok';

  @override
  String get foodLoggerNoResultsMessage => 'Farklı bir arama terimi dene.';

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
  String get foodLoggerAiHint => 'Örn: 3 yumurta, 100g pirinç, bir avuç badem';

  @override
  String get foodLoggerAiFillButton => 'AI ile doldur';

  @override
  String get foodLoggerAiParsing => 'Ayrıştırılıyor...';

  @override
  String get foodLoggerOrManualEntry => 'veya elle gir';

  @override
  String foodLoggerAiParseFailedSnackbar(String error) {
    return 'AI yemekleri ayrıştıramadı: $error';
  }

  @override
  String get quickAddCaloriesLabel => 'Kalori';

  @override
  String get quickAddProteinLabel => 'Protein (g)';

  @override
  String get quickAddCarbsLabel => 'Karbonhidrat (g)';

  @override
  String get quickAddFatLabel => 'Yağ (g)';

  @override
  String get quickAddEntryDefaultName => 'Hızlı ekle';

  @override
  String get progressScreenTitle => 'İlerleme';

  @override
  String get progressTabWeight => 'Kilo';

  @override
  String get progressTabStrength => 'Kuvvet';

  @override
  String get progressTabConsistency => 'Süreklilik';

  @override
  String get progressTabMeasurements => 'Ölçüler';

  @override
  String get progressWeightChartTitle => 'Kilo';

  @override
  String get progressStrengthEmptyTitle => 'Henüz kuvvet verisi yok';

  @override
  String get progressStrengthEmptyMessage =>
      'Tahmini 1RM\'ini takip etmeye başlamak için bir antrenman bitir.';

  @override
  String progressStrengthChartTitle(String exercise) {
    return '$exercise';
  }

  @override
  String get progressCurrentStreak => 'Güncel seri';

  @override
  String get progressLongestStreak => 'En uzun seri';

  @override
  String get progressConsistencyLabel => 'Süreklilik';

  @override
  String get measurementWaist => 'Bel';

  @override
  String get measurementNeck => 'Boyun';

  @override
  String get measurementHip => 'Kalça';

  @override
  String get measurementChest => 'Göğüs';

  @override
  String get measurementBiceps => 'Kol';

  @override
  String get measurementThigh => 'Bacak';

  @override
  String get measurementsBodyFatHint =>
      'Vücut yağı yüzdesini görmek için bel ve boyun ölçünü ekle.';

  @override
  String measurementsBodyFatLabel(String category) {
    return 'Vücut yağı · $category';
  }

  @override
  String get bodyFatCategoryEssential => 'Temel yağ';

  @override
  String get bodyFatCategoryAthletic => 'Atletik';

  @override
  String get bodyFatCategoryFitness => 'Fit';

  @override
  String get bodyFatCategoryAverage => 'Ortalama';

  @override
  String get bodyFatCategoryHigh => 'Yüksek';

  @override
  String get measurementsAddButton => 'Ölçü ekle';

  @override
  String get measurementsEmptyTitle => 'Henüz ölçü yok';

  @override
  String get measurementsEmptyMessage => 'İlk ölçünü ekleyerek takibe başla.';

  @override
  String measurementsChartTitle(String measurement) {
    return '$measurement (cm)';
  }

  @override
  String get measurementsSheetTitle => 'Ölçü ekle';

  @override
  String measurementsFieldHint(String measurement) {
    return '$measurement (cm)';
  }

  @override
  String get commonSave => 'Kaydet';

  @override
  String get profileScreenTitle => 'Profil';

  @override
  String profileLoadError(String error) {
    return 'Profil yüklenemedi: $error';
  }

  @override
  String get profileEmptyTitle => 'Henüz profil yok';

  @override
  String get profileEmptyMessage =>
      'Profilini oluşturmak için kurulumu tamamla.';

  @override
  String get bioAge => 'Yaş';

  @override
  String get bioHeight => 'Boy';

  @override
  String get bioWeight => 'Kilo';

  @override
  String get bioLevel => 'Seviye';

  @override
  String get profileGoalsTile => 'Hedefler';

  @override
  String get profileSignOut => 'Çıkış yap';

  @override
  String get goalsEmptyTitle => 'Hedef belirlenmemiş';

  @override
  String get goalsEmptyMessage =>
      'Hedeflerini belirlemek için kurulumu tamamla.';

  @override
  String get goalsCurrentLabel => 'Şu an';

  @override
  String get goalsTargetLabel => 'Hedef';

  @override
  String get goalsRemainingLabel => 'Kalan';

  @override
  String get goalsWeeklyWorkoutLabel => 'HAFTALIK ANTRENMAN';

  @override
  String get goalsDailyCalorieLabel => 'GÜNLÜK KALORİ';

  @override
  String get goalsProteinLabel => 'GÜNLÜK PROTEİN';

  @override
  String get settingsWorkoutSection => 'Antrenman';

  @override
  String get settingsDefaultRestTime => 'Varsayılan dinlenme süresi';

  @override
  String get settingsAutoStartNextSet => 'Sonraki seti otomatik başlat';

  @override
  String get settingsWeightUnit => 'Ağırlık birimi';

  @override
  String get settingsDistanceUnit => 'Mesafe birimi';

  @override
  String get settingsSound => 'Ses';

  @override
  String get settingsHaptics => 'Titreşim';

  @override
  String get settingsCountdownBeep => 'Geri sayım sesi (3-2-1)';

  @override
  String get settingsNutritionSection => 'Beslenme';

  @override
  String get settingsAutoCalculateTargets =>
      'Hedefleri otomatik hesapla (TDEE)';

  @override
  String get settingsFoodDatabase => 'Yemek veritabanı';

  @override
  String get settingsFoodDbGlobal => 'Global (Tümü)';

  @override
  String get settingsFoodDbTurkey => 'Türkiye';

  @override
  String get settingsFoodDbGermany => 'Almanya';

  @override
  String get settingsFoodDbUK => 'Birleşik Krallık';

  @override
  String get settingsFoodDbUS => 'Amerika Birleşik Devletleri';

  @override
  String get settingsFoodDbFrance => 'Fransa';

  @override
  String settingsManualMacroEditing(
      String calories, String protein, String carbs, String fat) {
    return 'Manuel makro düzenleme: Kalori $calories · Protein ${protein}g · Karbonhidrat ${carbs}g · Yağ ${fat}g';
  }

  @override
  String get settingsNotificationsSection => 'Bildirimler';

  @override
  String get settingsEnableNotifications => 'Hatırlatmalar';

  @override
  String get settingsAppearanceSection => 'Dil';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsLanguageSystem => 'Sistem';

  @override
  String get settingsAccountSection => 'Hesap ve destek';

  @override
  String get muscleGroupChest => 'Göğüs';

  @override
  String get muscleGroupBack => 'Sırt';

  @override
  String get muscleGroupShoulders => 'Omuz';

  @override
  String get muscleGroupBiceps => 'Biceps';

  @override
  String get muscleGroupTriceps => 'Triceps';

  @override
  String get muscleGroupLegs => 'Bacak';

  @override
  String get muscleGroupGlutes => 'Kalça';

  @override
  String get muscleGroupCore => 'Karın';

  @override
  String get muscleGroupCardio => 'Kardiyo';

  @override
  String get muscleGroupFullBody => 'Tüm vücut';

  @override
  String get settingsSubscription => 'Abonelik';

  @override
  String get paywallTitle => 'GainStack Premium';

  @override
  String get paywallSubtitle =>
      'Yemeğini fotoğrafla kaydet, antrenmanını ve beslenmeni yapay zeka planlasın.';

  @override
  String get paywallFeatureNoAds => 'Reklamsız';

  @override
  String get paywallFeatureAiWorkouts =>
      'Yapay zekanın hazırladığı antrenman ve beslenme planları';

  @override
  String get paywallFeatureAiMeals => 'Öğünleri yazarak kaydetme';

  @override
  String get paywallSubscribeButton => 'Abone Ol';

  @override
  String get paywallRestoreButton => 'Satın alımları geri yükle';

  @override
  String get paywallUnavailable => 'Abonelikler henüz aktif değil.';

  @override
  String get paywallAlreadySubscribed =>
      'Premium kullanıyorsun. Desteğin için teşekkürler.';

  @override
  String get paywallPurchaseFailed => 'Satın alma tamamlanamadı. Tekrar dene.';

  @override
  String get paywallRestoreSuccess => 'Satın alımlar geri yüklendi.';

  @override
  String get paywallRestoreNone =>
      'Bu hesap için önceki bir satın alma bulunamadı.';

  @override
  String get settingsSendFeedback => 'Geri bildirim gönder';

  @override
  String get settingsPrivacyPolicy => 'Gizlilik politikası';

  @override
  String get settingsDeleteAccount => 'Hesabı sil';

  @override
  String get settingsDeleteAccountConfirmTitle =>
      'Hesabını silmek istiyor musun?';

  @override
  String get settingsDeleteAccountConfirmMessage =>
      'Bu işlem hesabını ve tüm verilerini (antrenmanlar, beslenme kayıtları, ilerleme, her şey) kalıcı olarak siler. Geri alınamaz.';

  @override
  String get settingsDeleteAccountConfirmButton => 'Kalıcı olarak sil';

  @override
  String get settingsDeleteAccountFailed => 'Hesap silinemedi. Tekrar dene.';

  @override
  String settingsSecondsFormat(int seconds) {
    return '$seconds sn';
  }

  @override
  String get mealCardNoItems => 'Henüz bir şey eklenmedi';

  @override
  String get mealCardAddFood => 'Yemek ekle';

  @override
  String workoutCardSummary(int minutes, int count) {
    return '$minutes dk · $count egzersiz';
  }

  @override
  String exerciseCardSetsReps(int sets, int reps) {
    return '$sets × $reps';
  }

  @override
  String exerciseCardLastBest(String value) {
    return 'Son: $value';
  }

  @override
  String get restTimerLabel => 'Dinlenme';

  @override
  String get restTimerSubtract => '-15sn';

  @override
  String get restTimerSkip => 'Dinlenmeyi atla';

  @override
  String get restTimerAdd => '+30sn';

  @override
  String get splashTagline => 'Antrenman, beslenme ve ilerleme tek yerde.';

  @override
  String get lineChartNoData => 'Henüz veri yok';

  @override
  String get weightLogButton => 'Kilo gir';

  @override
  String get weightFieldHint => 'Kilo';

  @override
  String get navHome => 'Ana Sayfa';

  @override
  String get navWorkouts => 'Antrenmanlar';

  @override
  String get navNutrition => 'Beslenme';

  @override
  String get navProgress => 'İlerleme';

  @override
  String get navProfile => 'Profil';

  @override
  String get weekdayInitials => 'Pt,Sa,Ça,Pe,Cu,Ct,Pz';

  @override
  String get streakLabel => 'gün seri';

  @override
  String get authErrorInvalidCredentials => 'E-posta veya şifre hatalı.';

  @override
  String get authErrorEmailNotConfirmed =>
      'Önce e-postanı onayla. Gelen kutuna bak.';

  @override
  String get authErrorUserExists =>
      'Bu e-postayla zaten bir hesap var. Giriş yapmayı dene.';

  @override
  String get authErrorWeakPassword =>
      'Şifre çok zayıf. En az 6 karakter kullan.';

  @override
  String get authErrorInvalidEmail => 'Bu e-posta adresi geçerli görünmüyor.';

  @override
  String get authErrorRateLimited =>
      'Çok fazla deneme yapıldı. Bir dakika bekleyip tekrar dene.';

  @override
  String get authErrorNetwork =>
      'Bağlantı yok. İnternetini kontrol edip tekrar dene.';

  @override
  String get authErrorGeneric => 'Giriş yapılamadı. Lütfen tekrar dene.';

  @override
  String get authErrorMissingFields => 'E-posta ve şifreni gir.';

  @override
  String get authConfirmEmailSent =>
      'E-postana bir onay linki gönderdik. Kaydı tamamlamak için linke dokun.';

  @override
  String get notifWorkoutTitle => 'Bugünkü antrenmanın seni bekliyor';

  @override
  String get notifWorkoutBody =>
      'Bugün henüz antrenman kaydın yok. 20 dakikan var mı?';

  @override
  String get notifMealTitle => 'Öğününü kaydet';

  @override
  String get notifLunchBody => 'Öğle yemeği vakti. Unutmadan ne yediğini ekle.';

  @override
  String get notifDinnerBody =>
      'Akşam yemeği vakti. Unutmadan ne yediğini ekle.';

  @override
  String get dayFullBodyA => 'Tüm Vücut A';

  @override
  String get dayFullBodyB => 'Tüm Vücut B';

  @override
  String get dayFullBodyC => 'Tüm Vücut C';

  @override
  String get dayFullBody => 'Tüm Vücut';

  @override
  String get dayUpperBodyPower => 'Üst Vücut · Kuvvet';

  @override
  String get dayUpperBodyHypertrophy => 'Üst Vücut · Hacim';

  @override
  String get dayUpperBody => 'Üst Vücut';

  @override
  String get dayLowerBodyFocus => 'Alt Vücut · Kuvvet';

  @override
  String get dayLowerBody => 'Alt Vücut';

  @override
  String get dayPush => 'İtiş';

  @override
  String get dayPull => 'Çekiş';

  @override
  String get dayLegsCore => 'Bacak ve Karın';

  @override
  String get dayActiveRecovery => 'Aktif toparlanma';

  @override
  String get dayRest => 'Dinlenme';

  @override
  String get programFullBody => 'Tüm Vücut Programı';

  @override
  String get programUpperLower => 'Üst/Alt Bölünmüş Program';

  @override
  String get exBenchPress => 'Bench Press';

  @override
  String get exInclineDumbbellPress => 'Eğimli Dambıl Press';

  @override
  String get exOverheadPress => 'Omuz Press';

  @override
  String get exTricepsPushdown => 'Triceps Pushdown';

  @override
  String get exLateralRaise => 'Yana Açış';

  @override
  String get exDeadlift => 'Deadlift';

  @override
  String get exPullUp => 'Barfiks';

  @override
  String get exBarbellRow => 'Barbell Row';

  @override
  String get exFacePull => 'Face Pull';

  @override
  String get exBicepCurl => 'Biceps Curl';

  @override
  String get exBackSquat => 'Squat';

  @override
  String get exRomanianDeadlift => 'Romanian Deadlift';

  @override
  String get exLegPress => 'Leg Press';

  @override
  String get exWalkingLunge => 'Yürüyerek Lunge';

  @override
  String get exPlank => 'Plank';

  @override
  String get exGobletSquat => 'Goblet Squat';

  @override
  String get exPushUp => 'Şınav';

  @override
  String get exDumbbellRow => 'Dambıl Row';

  @override
  String activeWorkoutLastTime(String value) {
    return 'Geçen sefer: $value';
  }

  @override
  String get activeWorkoutSetHeader => 'SET';

  @override
  String get activeWorkoutPreviousHeader => 'ÖNCEKİ';

  @override
  String get activeWorkoutExercisesHeader => 'EGZERSİZLER';

  @override
  String activeWorkoutCurrentSet(int number) {
    return 'Set $number';
  }

  @override
  String activeWorkoutRestNext(String label) {
    return 'Sıradaki: $label';
  }

  @override
  String activeWorkoutFinishContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tamamladığın $count set kaydedilecek.',
    );
    return '$_temp0';
  }

  @override
  String get activeWorkoutFinishSave => 'Bitir ve kaydet';

  @override
  String get activeWorkoutDiscard => 'Kaydetmeden çık';

  @override
  String get activeWorkoutKeepGoing => 'Devam et';

  @override
  String get activeWorkoutFinishNow => 'Bitir';

  @override
  String activeWorkoutSetsDone(int done, int total) {
    return '$done/$total set';
  }

  @override
  String workoutSummaryExerciseLine(int sets, String best) {
    return '$sets set · en iyi $best';
  }

  @override
  String get workoutDetailMuscles => 'Kaslar';

  @override
  String workoutDetailRest(int seconds) {
    return '$seconds sn dinlenme';
  }

  @override
  String get equipmentBarbell => 'Halter';

  @override
  String get equipmentDumbbell => 'Dambıl';

  @override
  String get equipmentBench => 'Bench';

  @override
  String get equipmentCable => 'Kablo';

  @override
  String get equipmentMachine => 'Makineler';

  @override
  String get equipmentResistanceBand => 'Direnç bandı';

  @override
  String get equipmentBodyweight => 'Vücut ağırlığı';

  @override
  String get equipmentKettlebell => 'Kettlebell';

  @override
  String get aiChatSuggestion1 => 'Günde ne kadar protein almalıyım?';

  @override
  String get aiChatSuggestion2 => 'Antrenmandan önce ne yemeliyim?';

  @override
  String get aiChatSuggestion3 =>
      'Bench press\'te ilerleyemiyorum. Neyi değiştirmeliyim?';

  @override
  String paywallAutoRenewNote(String store) {
    return 'İptal edilene kadar otomatik yenilenir. $store ayarlarından istediğin zaman iptal edebilirsin.';
  }

  @override
  String get paywallTerms => 'Kullanım Koşulları';

  @override
  String progressionIncreaseWeight(String weight) {
    return 'Bugün +$weight. Geçen sefer tüm tekrarları tamamladın';
  }

  @override
  String progressionIncreaseReps(int reps) {
    return 'Bugün +$reps tekrar. Geçen sefer tüm setler tamamdı';
  }

  @override
  String get progressionRepeat =>
      'Aynı ağırlık. Tüm hedef tekrarları yaparsan artacak';

  @override
  String progressionDeload(String weight) {
    return 'Hafif gün: $weight. 3 seanstır ilerleme yok, yeniden yükselt';
  }

  @override
  String fuelHeavyDay(String workout, int carbs, int kcal) {
    return '$workout: +$carbs g karbonhidrat (+$kcal kcal)';
  }

  @override
  String fuelTrainingDay(int carbs, int kcal) {
    return 'Antrenman günü: +$carbs g karbonhidrat (+$kcal kcal)';
  }

  @override
  String fuelRestDay(int carbs, int kcal) {
    return 'Dinlenme günü: −$carbs g karbonhidrat (−$kcal kcal)';
  }

  @override
  String get fuelExplainer =>
      'Bugünkü hedeflerin antrenmanına göre ayarlandı. Haftalık toplam değişmez.';

  @override
  String get fuelPostWorkoutTitle => 'Antrenman sonrası';

  @override
  String fuelPostWorkoutProtein(int grams) {
    return 'Bugün $grams g protein daha lazım. İyi bir toparlanma öğünüyle tamamla.';
  }

  @override
  String get fuelPostWorkoutDone =>
      'Protein hedefin tamam. Toparlanma yolunda.';

  @override
  String get fuelAddMeal => 'Öğün ekle';

  @override
  String get portionServing => 'Porsiyon';

  @override
  String get portionBowl => 'Kase';

  @override
  String get portionLadle => 'Kepçe';

  @override
  String get portionSlice => 'Dilim';

  @override
  String get portionPiece => 'Adet';

  @override
  String get portionGlass => 'Bardak';

  @override
  String get portionTbsp => 'Yemek kaşığı';

  @override
  String get portionHandful => 'Avuç';

  @override
  String get portionSkewer => 'Şiş';

  @override
  String get portionWrap => 'Dürüm';

  @override
  String get photoLogButton => 'Tabağın fotoğrafını çek';

  @override
  String get photoLogHint =>
      'Yapay zekâ yemekleri tanır, porsiyonları tahmin eder.';

  @override
  String get photoSourceCamera => 'Kamera';

  @override
  String get photoSourceGallery => 'Galeri';

  @override
  String get photoAnalyzing => 'Tabağın inceleniyor…';

  @override
  String get photoNoFood => 'Fotoğrafta yemek bulunamadı.';

  @override
  String get mealReviewTitle => 'Eklemeden önce kontrol et';

  @override
  String get mealReviewSubtitle =>
      'Bunlar yapay zekâ tahmini. Yanlış olanı kaldır.';

  @override
  String mealReviewAdd(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğeyi ekle',
      one: '1 öğeyi ekle',
    );
    return '$_temp0';
  }

  @override
  String get checkinTitle => 'Haftalık değerlendirme';

  @override
  String get checkinTraining => 'Antrenman';

  @override
  String checkinSessions(int done, int target) {
    return '$target antrenmandan $done tanesi';
  }

  @override
  String checkinVolumeChange(String change) {
    return 'Hacim geçen haftaya göre $change';
  }

  @override
  String checkinVolumeTotal(String volume) {
    return 'Toplam hacim $volume';
  }

  @override
  String checkinPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yeni rekor',
      one: '1 yeni rekor',
      zero: 'Yeni rekor yok',
    );
    return '$_temp0';
  }

  @override
  String get checkinEnergy => 'Enerji';

  @override
  String get checkinAvgIntake => 'Ortalama alım';

  @override
  String get checkinWeightTrend => 'Kilo trendi';

  @override
  String checkinPerWeek(String value) {
    return 'haftada $value';
  }

  @override
  String get checkinMaintenance => 'Tahmini koruma kalorisi';

  @override
  String checkinNeedMoreData(int days) {
    return 'Gerçek kalori ihtiyacını hesaplamak için en az 7 gün yemek kaydı ve bir hafta arayla iki tartı gerekiyor. Şu ana kadar kayıtlı gün: $days.';
  }

  @override
  String get checkinTarget => 'Hedefin';

  @override
  String checkinSuggest(int from, int to) {
    return 'Günlük $from → $to kcal';
  }

  @override
  String checkinSuggestCarbs(int from, int to) {
    return 'Karbonhidrat $from → $to g. Protein ve yağ aynı kalıyor.';
  }

  @override
  String get checkinOnTrack =>
      'Hedefine uygun ilerliyorsun. Mevcut hedeflerle devam.';

  @override
  String get checkinApply => 'Hedeflerimi güncelle';

  @override
  String get checkinKeep => 'Mevcut hedeflerde kal';

  @override
  String get checkinApplied => 'Hedeflerin güncellendi.';

  @override
  String get checkinCoachButton => 'Koçun yorumunu al';

  @override
  String get checkinCoachTitle => 'Koç';

  @override
  String get checkinDueTitle => 'Haftalık değerlendirmen hazır';

  @override
  String get checkinDueBody =>
      'Haftanın nasıl geçtiğini gör, hedeflerine ince ayar yap.';

  @override
  String get checkinDone => 'Tamam';

  @override
  String get liveRestTitle => 'Dinlenme';

  @override
  String liveNext(String what) {
    return 'Sıradaki: $what';
  }

  @override
  String get livePaused => 'Duraklatıldı';

  @override
  String liveSetTarget(int set, String weight, int reps) {
    return 'Set $set · $weight × $reps';
  }

  @override
  String liveSetReps(int set, int reps) {
    return 'Set $set · $reps tekrar';
  }

  @override
  String get restOverTitle => 'Dinlenme bitti';

  @override
  String get widgetKcalLeft => 'kcal kaldı';

  @override
  String get widgetProtein => 'Protein';

  @override
  String get widgetStreak => 'gün seri';

  @override
  String get widgetRestDay => 'Dinlenme günü';

  @override
  String get portionCup => 'Fincan';

  @override
  String get portionScoop => 'Top';

  @override
  String get programsTitle => 'Programlarım';

  @override
  String get programsActive => 'Aktif';

  @override
  String get programSourceStarter => 'Başlangıç';

  @override
  String get programSourceAi => 'Yapay zekâ koçu';

  @override
  String get programSourceCustom => 'Kendi programın';

  @override
  String programsTrainingDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Haftada $count gün',
    );
    return '$_temp0';
  }

  @override
  String get programsUse => 'Bu programa geç';

  @override
  String get programsEdit => 'Düzenle';

  @override
  String get programsDuplicate => 'Kopyasını oluştur';

  @override
  String get programsDelete => 'Sil';

  @override
  String get programsDeleteTitle => 'Bu program silinsin mi?';

  @override
  String get programsDeleteBody =>
      'Yalnızca plan silinir. Kaydettiğin antrenmanlar ve rekorların kalır.';

  @override
  String programsCopyName(String name) {
    return '$name (kopya)';
  }

  @override
  String get programsCreateAi => 'Yapay zekâyla oluştur';

  @override
  String get programsCreateOwn => 'Kendin oluştur';

  @override
  String programsSwitched(String name) {
    return 'Aktif program: $name';
  }

  @override
  String get programsAiConfirmTitle =>
      'Yapay zekâyla yeni program oluşturulsun mu?';

  @override
  String get programsAiConfirmBody =>
      'Yapay zekâ koçun profiline göre yeni bir hafta hazırlar ve onu aktif programın yapar. Şu anki programın Programlarım\'da kalır, istediğin zaman geri dönebilirsin.';

  @override
  String get programsAiConfirmAction => 'Oluştur';

  @override
  String get programsAiCreating => 'Koçun programı hazırlıyor…';

  @override
  String programsAiCreated(String name) {
    return 'Yeni program hazır: $name';
  }

  @override
  String programsActionFailed(String error) {
    return 'İşlem başarısız oldu: $error';
  }

  @override
  String get programEditorNewTitle => 'Yeni program';

  @override
  String get programEditorEditTitle => 'Programı düzenle';

  @override
  String get programEditorName => 'Program adı';

  @override
  String get programEditorDefaultName => 'Programım';

  @override
  String get programEditorSaved => 'Program kaydedildi';

  @override
  String get programEditorNeedsTraining => 'En az bir antrenman günü ekle';

  @override
  String get programEditorUnsavedTitle => 'Kaydetmeden çıkılsın mı?';

  @override
  String get programEditorLeave => 'Çık';

  @override
  String get programEditorKeepEditing => 'Düzenlemeye devam et';

  @override
  String programEditorExercises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hareket',
      zero: 'Henüz hareket yok',
    );
    return '$_temp0';
  }

  @override
  String get programEditorRestDay => 'Dinlenme günü';

  @override
  String get dayEditorName => 'Antrenman adı';

  @override
  String get dayEditorDefaultName => 'Antrenman';

  @override
  String get dayEditorDuration => 'Antrenman süresi';

  @override
  String get dayEditorAddExercise => 'Hareket ekle';

  @override
  String get dayEditorReorderHint =>
      'Sırayı değiştirmek için basılı tutup sürükle';

  @override
  String get exercisePickerSearch => 'Hareket ara';

  @override
  String get exercisePickerAll => 'Tümü';

  @override
  String exercisePickerCustom(String name) {
    return '“$name” ekle';
  }

  @override
  String get exerciseEditorSets => 'Set';

  @override
  String get exerciseEditorReps => 'Tekrar';

  @override
  String get exerciseEditorSeconds => 'Saniye';

  @override
  String get exerciseEditorWeight => 'Ağırlık';

  @override
  String get exerciseEditorRest => 'Dinlenme';

  @override
  String exerciseEditorRestValue(int seconds) {
    return '$seconds sn';
  }

  @override
  String get exerciseEditorRemove => 'Hareketi çıkar';

  @override
  String get paywallFeaturePhoto => 'Tabağını çek, kalori ve makroları gör';

  @override
  String get paywallFeatureWeeklyReview => 'Koçundan haftalık değerlendirme';

  @override
  String paywallFeatureChat(int premium, int free) {
    return 'Koça günde $free yerine $premium mesaj';
  }

  @override
  String get paywallPlanYearly => 'Yıllık';

  @override
  String get paywallPlanMonthly => 'Aylık';

  @override
  String get paywallPlanWeekly => 'Haftalık';

  @override
  String paywallPricePerYear(String price) {
    return '$price / yıl';
  }

  @override
  String paywallPricePerMonth(String price) {
    return '$price / ay';
  }

  @override
  String paywallPricePerWeek(String price) {
    return '$price / hafta';
  }

  @override
  String paywallMonthlyEquivalent(String price) {
    return 'Ayda $price tutarında';
  }

  @override
  String paywallSave(int percent) {
    return '%$percent tasarruf';
  }

  @override
  String paywallTrialButton(int days) {
    return '$days gün ücretsiz dene';
  }

  @override
  String paywallTrialNote(int days, String price) {
    return '$days gün ücretsiz, sonra $price.';
  }

  @override
  String get paywallWelcome => 'Artık Premium kullanıyorsun.';

  @override
  String photoFreeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bugün $count ücretsiz fotoğraf hakkın var',
      zero: 'Bugünkü ücretsiz fotoğraf hakkın doldu',
    );
    return '$_temp0';
  }

  @override
  String aiChatFreeLimitReached(int premium) {
    return 'Bugünkü ücretsiz mesajların bitti. Premium ile günde $premium mesaj gönderebilirsin.';
  }

  @override
  String get premiumSeePlans => 'Premium\'a bak';

  @override
  String get aiConsentTitle =>
      'Verilerin Google\'ın yapay zekâsıyla paylaşılsın mı?';

  @override
  String get aiConsentIntro =>
      'GainStack\'in yapay zekâ özellikleri Google Gemini ile çalışır. Birini kullandığında Google\'a şunlar gönderilir:';

  @override
  String get aiConsentItemMeals => 'Öğün fotoğrafların ve yazdıkların';

  @override
  String get aiConsentItemChat => 'Koça yazdığın mesajlar';

  @override
  String get aiConsentItemProfile =>
      'Program için: yaş, cinsiyet, boy, kilo, hedef, antrenman tercihlerin ve ekipmanın';

  @override
  String get aiConsentItemProgress =>
      'Haftalık değerlendirme için: kalori, kilo değişimi ve antrenman özetin';

  @override
  String get aiConsentUse =>
      'Adın ve e-postan gönderilmez. Google bu içeriği ürünlerini geliştirmek için kullanabilir, insan denetçiler okuyabilir. Uygulamanın geri kalanı yapay zekâ olmadan da çalışır; kararını Ayarlar\'dan değiştirebilirsin.';

  @override
  String get aiConsentAllow => 'İzin ver';

  @override
  String get aiConsentDecline => 'Şimdi değil';

  @override
  String get settingsAiConsent => 'Google yapay zekâsıyla veri paylaş';

  @override
  String get progressTabActivity => 'Aktivite';

  @override
  String historyRange(int days) {
    return '$days gün';
  }

  @override
  String get historyCaloriesEaten => 'Alınan kalori';

  @override
  String get historyWater => 'Su';

  @override
  String historyDailyAverage(String value) {
    return 'Günde ortalama $value';
  }

  @override
  String historyGoalDays(String goal, int count, int total) {
    return 'Hedef $goal · $total günün $count\'inde tuttu';
  }

  @override
  String historyBest(String value) {
    return 'En iyi: $value';
  }

  @override
  String get historyNoData => 'Bu dönemde henüz kayıt yok';

  @override
  String get historyHealthPrompt =>
      'Adım ve aktif kalori geçmişini görmek için Apple Sağlık\'ı bağla';

  @override
  String get goalsTitle => 'Bugünün hedefleri';

  @override
  String goalsStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün seri',
    );
    return '$_temp0';
  }

  @override
  String get goalsStreakHint =>
      'Hedeflerinin en az %80\'ini tutturduğun ardışık günler';

  @override
  String get goalsAllDone => 'Bugünlük hepsi tamam. Harika iş.';

  @override
  String get goalsAskTitle => 'Bugün kendine ne hedef koyuyorsun?';

  @override
  String get goalsAskBody =>
      'Uygulamanın senin için takip ettiklerine kendi hedeflerini ekle.';

  @override
  String get goalsAdd => 'Hedef ekle';

  @override
  String get goalsSkip => 'Bugün değil';

  @override
  String get goalsAddHint => 'örn. 100 squat, şekersiz gün';

  @override
  String get goalsRecent => 'Son günlerden';

  @override
  String get goalWorkout => 'Bugünkü antrenmanı bitir';

  @override
  String goalSteps(String steps) {
    return '$steps adım at';
  }

  @override
  String goalWater(String liters) {
    return '$liters L su iç';
  }

  @override
  String goalProtein(int grams) {
    return '$grams g protein al';
  }

  @override
  String goalMeals(int count) {
    return '$count öğün kaydet';
  }

  @override
  String historyOnTargetDays(String goal, int count, int total) {
    return 'Hedef $goal ± %10 · $total günün $count\'inde hedefte';
  }

  @override
  String get feedbackSubject => 'GainStack geri bildirimi';

  @override
  String feedbackBody(String version, String os, String language) {
    return 'Neyin iyi çalıştığını, neyin çalışmadığını ya da ne görmek istediğini yaz:\n\n\n\n---\nUygulama $version · $os · $language';
  }

  @override
  String feedbackNoMailApp(String email) {
    return 'Kurulu bir e-posta uygulaması yok. Bize $email adresinden yazabilirsin';
  }

  @override
  String get feedbackCopy => 'Kopyala';

  @override
  String get goalsTodayOnly => 'Sadece bugün';

  @override
  String get goalsEveryDay => 'Her gün';

  @override
  String get goalsEveryDayHint => 'Sen kaldırana kadar her gün listende olur.';

  @override
  String goalsStopTitle(String title) {
    return '“$title” artık her gün gelmesin mi?';
  }

  @override
  String get goalsStopBody =>
      'Bugünden itibaren listenden kalkar. Geçmiş günler serinde sayılmaya devam eder.';

  @override
  String get goalsStop => 'Kaldır';

  @override
  String get goalsAskTitleExtra => 'Bugüne özel ekstra bir hedefin var mı?';

  @override
  String get editEntryTitle => 'Yemeği düzenle';

  @override
  String get editEntryName => 'Ad';

  @override
  String get editEntryAmount => 'Miktar (g)';

  @override
  String get editEntryMeal => 'Öğün';

  @override
  String get editEntryDelete => 'Kayıttan çıkar';

  @override
  String activeWorkoutEndExercise(int done, int total) {
    return 'Bu hareketi bitir ($done/$total set)';
  }

  @override
  String get activeWorkoutExercisesHint =>
      'Şimdi yapmak istediğin harekete dokun.';

  @override
  String get activeWorkoutDoNow => 'Şimdi yap';

  @override
  String get activeWorkoutSkipped => 'Atlandı';

  @override
  String get rewardedAdUnavailable =>
      'Şu an video yok. Biraz sonra tekrar dene.';

  @override
  String aiChatWatchAdForMessages(int count) {
    return 'Video izle: +$count mesaj';
  }

  @override
  String get photoFreeUsedUp => 'Bugünkü ücretsiz fotoğraf hakkını kullandın';

  @override
  String get photoWatchAdForOne => 'Video izle, 1 fotoğraf daha';

  @override
  String weightChangeSince(String change, String date) {
    return '$date tarihinden beri $change';
  }

  @override
  String weightToGoal(String amount) {
    return 'Hedefe $amount';
  }

  @override
  String get weightGoalReached => 'Hedefe ulaştın';

  @override
  String get activeWorkoutSwap => 'Değiştir';

  @override
  String activeWorkoutSwapTitle(String exercise) {
    return '$exercise yerine ne yapacaksın?';
  }

  @override
  String get activeWorkoutAddExercise => 'Hareket ekle';

  @override
  String get homeOtherWorkout => 'Başka antrenman yap';

  @override
  String get workoutPickerTitle => 'Bugün ne çalışıyorsun?';

  @override
  String get workoutPickerMissed => 'Kaçırdın';

  @override
  String get workoutPickerDone => 'Yapıldı';

  @override
  String get workoutPickerFree => 'Serbest antrenman';

  @override
  String get workoutPickerFreeHint => 'Hareketleri yaparken seç';

  @override
  String get workoutPickerFirstExercise => 'İlk hareketini seç';

  @override
  String get mealPlanTitle => 'Beslenme planı';

  @override
  String get mealPlansTitle => 'Beslenme planlarım';

  @override
  String get mealPlanManage => 'Haftayı gör';

  @override
  String get mealPlanNothingPlanned => 'Bu gün için plan yok.';

  @override
  String get mealPlanStartTitle => 'Haftalık yemeklerini planla';

  @override
  String get mealPlanStartBody =>
      'Yedikçe öğünü işaretle, günlüğüne kendisi eklensin.';

  @override
  String mealPlanEaten(int done, int total) {
    return '$done/$total yendi';
  }

  @override
  String mealPlanMealMacros(int kcal, int protein) {
    return '$kcal kcal · $protein g protein';
  }

  @override
  String get mealPlanSaveFailed =>
      'Kaydedilemedi. Bağlantını kontrol edip tekrar dene.';

  @override
  String get mealPlanAiTitle => 'Haftanı planlayalım';

  @override
  String get mealPlanAiBody =>
      'Kalori ve makro hedeflerine göre, antrenman günlerinde daha fazla karbonhidratla.';

  @override
  String get mealPlanAiMealsPerDay => 'Günde kaç öğün';

  @override
  String get mealPlanAiAvoid => 'İstemediklerin';

  @override
  String get mealPlanAiAvoidHint => 'Fıstık, balık, laktoz…';

  @override
  String get mealPlanAiWishes => 'Başka isteğin var mı?';

  @override
  String get mealPlanAiWishesHint =>
      'Hızlı kahvaltı, ucuz, bir pişirip iki gün yemek…';

  @override
  String get mealPlanAiAllergyNote =>
      'Alerjin varsa her malzemeyi kendin kontrol et. Yapay zeka hata yapabilir.';

  @override
  String get mealPlanAiCreate => 'Planımı oluştur';

  @override
  String get mealPlanAiCreating =>
      'Haftalık yemeklerin yazılıyor. Bir dakikayı bulabilir.';

  @override
  String get mealPlanAiFailed =>
      'Plan oluşturulamadı. Bir dakika sonra tekrar dene.';

  @override
  String get mealPlanUse => 'Bu planı kullan';

  @override
  String mealPlanSwitched(String name) {
    return 'Artık $name planını uyguluyorsun';
  }

  @override
  String get mealPlanDeleteTitle => 'Bu beslenme planı silinsin mi?';

  @override
  String get mealPlanDeleteBody => 'İşaretlediğin öğünler günlüğünde kalır.';

  @override
  String mealPlanAverage(String kcal) {
    return 'Günde $kcal kcal';
  }

  @override
  String get mealPlanDefaultName => 'Beslenme planım';

  @override
  String get mealPlanNewTitle => 'Yeni beslenme planı';

  @override
  String get mealPlanName => 'Plan adı';

  @override
  String get mealPlanAddMeal => 'Öğün ekle';

  @override
  String get mealPlanCopyDay => 'Bu günü diğer günlere kopyala';

  @override
  String mealPlanCopyTitle(String day) {
    return '$day gününü kopyala';
  }

  @override
  String get mealPlanCopyBody => 'O günlerdeki planın yerine geçer.';

  @override
  String get mealPlanCopyAction => 'Kopyala';

  @override
  String mealPlanCopied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count güne kopyalandı',
    );
    return '$_temp0';
  }

  @override
  String get mealPlanNeedsMeals => 'Önce en az bir öğün ekle';

  @override
  String get mealPlanSaved => 'Beslenme planı kaydedildi';

  @override
  String get mealPlanNotFound => 'Bu plan artık yok';

  @override
  String get aiConsentItemMealPlans =>
      'Beslenme planı için: kalori ve makro hedeflerin, beslenme tercihin, istemediğin yiyecekler ve isteklerin';

  @override
  String get consistencyLegendWorkout => 'Antrenman';

  @override
  String get consistencyLegendMissed => 'Kaçırılan';

  @override
  String get consistencyLegendMeals => 'Beslenme';

  @override
  String get consistencyTapDay => 'Ne yaptığını görmek için güne dokun';

  @override
  String get consistencyProgram => 'Program';

  @override
  String consistencyProgramDetail(int done, int planned) {
    return '$planned antrenmandan $done tanesi';
  }

  @override
  String get consistencyNoProgram => 'Bu ay henüz planlanan yok';

  @override
  String consistencyMealsDetail(int done, int planned) {
    return '$planned öğünden $done tanesi';
  }

  @override
  String get consistencyNoMealPlan => 'Bu ay beslenme planı yok';

  @override
  String get consistencyWorkouts => 'Antrenman';

  @override
  String get consistencyRecords => 'Rekor';

  @override
  String get consistencyVolumeTitle => 'Hafta hafta kaldırdığın ağırlık';

  @override
  String consistencyVolumeWeek(String amount) {
    return 'Bu hafta $amount';
  }

  @override
  String get dayDetailWorkout => 'Antrenman';

  @override
  String get dayDetailNutrition => 'Beslenme';

  @override
  String get dayDetailNoWorkout => 'Kayıtlı antrenman yok';

  @override
  String dayDetailPlanned(String name) {
    return 'Programında bu gün $name vardı.';
  }

  @override
  String get dayDetailRest => 'Bu günde eksik bir şey yok.';

  @override
  String get dayDetailLifted => 'Kaldırılan';

  @override
  String get dayDetailSetsDone => 'Set';

  @override
  String dayDetailMinutes(int count) {
    return '$count dk';
  }

  @override
  String dayDetailFollowed(int percent, int done, int planned) {
    return 'Programın %$percent kadarı · $planned setten $done';
  }

  @override
  String get dayDetailSkipped => 'Yapılmayanlar';

  @override
  String dayDetailSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count set',
    );
    return '$_temp0';
  }

  @override
  String get dayDetailNotInPlan => 'Programda yoktu';

  @override
  String dayDetailSetsShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count set eksik',
    );
    return '$_temp0';
  }

  @override
  String get dayDetailEaten => 'Yediklerin';

  @override
  String get dayDetailNothingLogged => 'Bu gün hiç yemek girilmemiş.';

  @override
  String get pastWorkoutAdd => 'Bu gün antrenman yaptım';

  @override
  String get pastWorkoutTitle => 'Hangi antrenmanı yaptın?';

  @override
  String get pastWorkoutConfirm =>
      'Tüm setler programındaki ağırlık ve tekrarlarla kaydedilecek.';

  @override
  String get dayDetailStandIn => 'Yerine yapıldı';

  @override
  String get measurementsHistory => 'Tarihlere göre';

  @override
  String get measurementsNoChange => 'Değişmedi';

  @override
  String measurementsLast(String value) {
    return 'Son: $value';
  }

  @override
  String get measurementsEditTitle => 'Ölçüleri düzenle';

  @override
  String measurementsInvalid(String name) {
    return '$name için girdiğin sayıyı kontrol et.';
  }

  @override
  String get measurementsNothingEntered => 'En az bir ölçü gir.';

  @override
  String get measurementsDeleteTitle => 'Bu tarihteki ölçüler silinsin mi?';

  @override
  String get measurementShoulders => 'Omuz';

  @override
  String get measurementForearm => 'Ön kol';

  @override
  String get measurementCalf => 'Baldır';

  @override
  String get workoutDoneToday => 'Bugün yapıldı';

  @override
  String workoutDoneOn(String day) {
    return '$day günü yapıldı';
  }

  @override
  String get workoutSeeResult => 'Sonucu gör';

  @override
  String get workoutDoAgain => 'Tekrar yap';

  @override
  String setRepsOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tekrar',
    );
    return '$_temp0';
  }

  @override
  String get settingsCredits => 'Kaynaklar';

  @override
  String get creditsPhotosTitle => 'Hareket fotoğrafları';

  @override
  String get creditsPhotosBody =>
      'wger.de topluluğundan, Creative Commons lisanslarıyla. Kimin çektiğini ve lisansını görmek için fotoğrafı aç. Fotoğraflar ekrana sığacak şekilde boyutlandırılır ve kırpılır.';

  @override
  String get creditsFoodTitle => 'Paketli gıda verileri';

  @override
  String get creditsFoodBody =>
      'Open Database License (ODbL) ile sunulan Open Food Facts verilerini içerir.';

  @override
  String get creditsOpenSourceTitle => 'Açık kaynak yazılımlar';

  @override
  String get creditsOpenSourceBody =>
      'Uygulamada kullanılan kütüphane ve yazı tiplerinin lisansları';

  @override
  String photoCredit(String author, String license) {
    return 'Fotoğraf: $author, $license';
  }

  @override
  String get foodGroupGrains => 'Tahıl';

  @override
  String get foodGroupProtein => 'Protein';

  @override
  String get foodGroupDairy => 'Süt ürünleri';

  @override
  String get foodGroupVegetables => 'Sebze';

  @override
  String get foodGroupFruit => 'Meyve';

  @override
  String get foodGroupMeals => 'Yemekler';

  @override
  String get foodGroupSweets => 'Tatlı';

  @override
  String get foodGroupDrinks => 'İçecek';

  @override
  String get settingsAppSection => 'Uygulama';
}
