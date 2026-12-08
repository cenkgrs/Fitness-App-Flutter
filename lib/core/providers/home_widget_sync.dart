import 'dart:io';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_widget/home_widget.dart';
import '../../features/nutrition/presentation/controllers/nutrition_providers.dart';
import '../../features/settings/presentation/controllers/settings_controller.dart';
import '../../features/workouts/presentation/controllers/workout_providers.dart';
import '../../features/workouts/presentation/workout_names.dart';
import '../../l10n/app_localizations.dart';
import '../utils/locale_resolver.dart';

/// Shared with the iOS widget extension (ios/RestTimerWidget/TodayWidget.swift).
const homeWidgetAppGroup = 'group.com.silveroaktech.thrive';
const _iOSWidgetKind = 'TodayWidget';

/// Watched once from GainStackApp.build(): keeps the Home Screen widget's
/// numbers (today's calories, protein, workout, streak) in step with the app.
final homeWidgetSyncProvider = Provider<void>((ref) {
  if (!Platform.isIOS) return;
  // Same guard as notificationSchedulerProvider: no real backend in tests.
  if (WidgetsBinding.instance is! WidgetsFlutterBinding) return;

  HomeWidget.setAppGroupId(homeWidgetAppGroup);

  Future<void> push() async {
    final now = DateTime.now();
    final nutrition = ref.read(dailyNutritionProvider).valueOrNull;
    // The Nutrition tab can be showing another day; the widget is about today.
    final isToday = nutrition != null &&
        nutrition.date.year == now.year &&
        nutrition.date.month == now.month &&
        nutrition.date.day == now.day;
    final day = ref.read(todaysWorkoutDayProvider).valueOrNull;
    final consistency = ref.read(consistencyProvider).valueOrNull;
    final l10n =
        lookupAppLocalizations(Locale(resolveLanguageCode(ref.read(settingsControllerProvider).languageCode)));

    final workout = day == null || day.isRestDay ? l10n.widgetRestDay : workoutDayName(l10n, day.name);
    final data = <String, Object?>{
      if (isToday) ...{
        'kcal_consumed': nutrition.consumedCalories.round(),
        'kcal_goal': nutrition.calorieGoal,
        'protein_consumed': nutrition.consumedProteinG.round(),
        'protein_goal': nutrition.proteinGoal,
      },
      'workout_title': workout,
      'streak': consistency?.currentStreak ?? 0,
      'label_kcal_left': l10n.widgetKcalLeft,
      'label_protein': l10n.widgetProtein,
      'label_streak': l10n.widgetStreak,
      'updated_at': now.millisecondsSinceEpoch,
    };
    try {
      for (final e in data.entries) {
        await HomeWidget.saveWidgetData(e.key, e.value);
      }
      await HomeWidget.updateWidget(iOSName: _iOSWidgetKind);
    } catch (_) {
      // Widget not installed or app group unavailable: nothing to update.
    }
  }

  ref.listen(dailyNutritionProvider, (_, __) => push());
  ref.listen(todaysWorkoutDayProvider, (_, __) => push());
  ref.listen(consistencyProvider, (_, __) => push());
  ref.listen(settingsControllerProvider, (_, __) => push());
  push();
});
