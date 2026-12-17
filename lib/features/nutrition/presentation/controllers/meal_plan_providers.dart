import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/config/supabase_config.dart';
import '../../../../core/utils/locale_resolver.dart';
import '../../../../shared/ai/ai_meal_planner.dart';
import '../../../../shared/ai/ai_providers.dart';
import '../../../../shared/models/models.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../goals/presentation/controllers/goal_providers.dart';
import '../../../profile/presentation/controllers/profile_providers.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../../../workouts/presentation/controllers/workout_providers.dart';
import '../../data/meal_plan_repositories.dart';
import '../../domain/meal_plan_logic.dart';
import '../../domain/meal_plan_repository.dart';
import '../../domain/training_fuel.dart';
import 'nutrition_providers.dart';

final mealPlanRepositoryProvider = Provider<MealPlanRepository>((ref) {
  if (SupabaseConfig.isConfigured) return SupabaseMealPlanRepository(Supabase.instance.client);
  return LocalMealPlanRepository();
});

Future<String> _userId(Ref ref) async => (await ref.watch(authStateProvider.future))?.id ?? 'local';

/// Every plan the user keeps, newest first.
final mealPlansProvider = FutureProvider<List<MealPlan>>((ref) async {
  return ref.watch(mealPlanRepositoryProvider).getPlans(await _userId(ref));
});

final activeMealPlanProvider = FutureProvider<MealPlan?>((ref) async {
  final plans = await ref.watch(mealPlansProvider.future);
  return plans.where((p) => p.isActive).firstOrNull;
});

/// Nutrition targets for each weekday, Monday first: the user's goals with
/// carbs shifted toward training days.
final weekFuelProvider = FutureProvider<List<DayFuel>>((ref) async {
  final goal = await ref.watch(activeGoalProvider.future);
  final program = await ref.watch(activeProgramProvider.future).catchError((_) => null);
  final now = DateTime.now();
  return [
    for (var weekday = 1; weekday <= 7; weekday++)
      TrainingFuel.forDate(
        date: DateTime(now.year, now.month, now.day - now.weekday + weekday),
        calorieGoal: goal?.dailyCalorieTarget ?? 2000,
        proteinGoal: goal?.dailyProteinTarget ?? 120,
        carbsGoal: goal?.dailyCarbsTarget ?? 220,
        fatGoal: goal?.dailyFatTarget ?? 65,
        program: program,
      ),
  ];
});

DateTime _dayOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// Plan records of one calendar month by day, keyed on its first day. Days
/// no plan covered are left out, and so are days still to come.
final mealPlanMonthProvider = FutureProvider.family<Map<DateTime, MealPlanLog>, DateTime>((ref, month) async {
  final active = await ref.watch(activeMealPlanProvider.future);
  final first = DateTime(month.year, month.month);
  final last = DateTime(month.year, month.month + 1, 0);
  final saved = {
    for (final log in await ref.watch(mealPlanRepositoryProvider).getLogs(await _userId(ref), first, last))
      _dayOnly(log.date): log,
  };
  final today = _dayOnly(DateTime.now());
  return {
    for (var d = first; !d.isAfter(last) && !d.isAfter(today); d = DateTime(d.year, d.month, d.day + 1))
      if (planLogFor(d, active, saved[d], today: today) case final log?) d: log,
  };
});

/// The plan record of a single day, or null when no plan covered it.
final mealPlanDayProvider = FutureProvider.family<MealPlanLog?, DateTime>((ref, date) async {
  final month = await ref.watch(mealPlanMonthProvider(DateTime(date.year, date.month)).future);
  return month[_dayOnly(date)];
});

/// Meal plan actions. The state is loading while one runs and carries its
/// error if it fails.
class MealPlanController extends AsyncNotifier<void> {
  static const _uuid = Uuid();

  @override
  Future<void> build() async {}

  MealPlanRepository get _repo => ref.read(mealPlanRepositoryProvider);
  Future<String> _currentUser() async => (await ref.read(authStateProvider.future))?.id ?? 'local';

  Future<bool> _run(Future<void> Function() action) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(action);
    ref.invalidate(mealPlansProvider);
    return !state.hasError;
  }

  /// Asks the AI for a week that fits the user's targets, including the
  /// extra carbs on training days, and makes it the active plan. Null if it
  /// failed (the error is in [state]).
  Future<MealPlan?> createWithAi(MealPlanRequest request) async {
    final planner = ref.read(aiMealPlannerProvider);
    if (planner == null) {
      state = AsyncError(StateError('AI is not configured'), StackTrace.current);
      return null;
    }
    MealPlan? created;
    await _run(() async {
      final profile = await ref.read(userProfileProvider.future);
      final targets = await ref.read(weekFuelProvider.future);
      final draft = await planner.generate(
        request: request,
        targets: targets,
        preference: profile?.nutritionPreference ?? NutritionPreference.standard,
        locale: resolveLanguageCode(ref.read(settingsControllerProvider).languageCode),
        country: ref.read(settingsControllerProvider).foodSearchCountry,
      );
      final plan = MealPlan(
        id: _uuid.v4(),
        userId: await _currentUser(),
        name: draft.name,
        days: [
          for (final day in fullMealWeek(draft.days)) fitDayToCalories(day, targets[day.dayOfWeek - 1].calories),
        ],
        source: ProgramSource.ai,
        createdAt: DateTime.now(),
      );
      if (plan.isEmpty) throw StateError('The AI returned an empty plan');
      await _repo.addPlan(plan);
      created = plan;
    });
    return created;
  }

  Future<bool> save(MealPlan plan, {required bool isNew}) =>
      _run(() => isNew ? _repo.addPlan(plan) : _repo.updatePlan(plan));

  Future<bool> activate(String planId) => _run(() async => _repo.activatePlan(await _currentUser(), planId));

  Future<bool> delete(String planId) => _run(() async => _repo.deletePlan(await _currentUser(), planId));

  Future<bool> duplicate(MealPlan plan, String name) => _run(() => _repo.addPlan(
        plan.copyWith(
          id: _uuid.v4(),
          name: name,
          source: ProgramSource.custom,
          createdAt: DateTime.now(),
          days: [for (final d in plan.days) d.copyWith(meals: copyMeals(d.meals))],
        ),
        activate: false,
      ));

  /// Ticks [meal] on [log]'s day, which also logs its foods in the diary, or
  /// unticks it and takes them back out. Returns false if saving failed.
  Future<bool> setEaten(MealPlanLog log, PlannedMeal meal, bool eaten) async {
    try {
      final userId = await _currentUser();
      final diary = ref.read(nutritionRepositoryProvider);
      final prefix = planEntryPrefix(meal.id);
      final meals = await diary.getMealsForDate(userId, log.date);

      // Clear this meal's entries first either way, so ticking again after
      // a half-failed save never logs it twice.
      var target = meals.where((m) => m.type == meal.type).firstOrNull;
      for (final m in meals) {
        if (!m.entries.any((e) => e.id.startsWith(prefix))) continue;
        final cleaned = m.copyWith(entries: [
          for (final e in m.entries)
            if (!e.id.startsWith(prefix)) e,
        ]);
        if (m.type == meal.type) {
          target = cleaned;
          if (eaten) continue; // Saved once below, with the new entries.
        }
        await diary.saveMeal(cleaned);
      }
      if (eaten) {
        final base = target ?? Meal(id: _uuid.v4(), userId: userId, date: log.date, type: meal.type, entries: const []);
        await diary.saveMeal(base.copyWith(entries: [...base.entries, ...diaryEntriesFor(meal)]));
      }
      await _repo.saveLog(
        userId,
        log.copyWith(eaten: eaten ? {...log.eaten, meal.id} : ({...log.eaten}..remove(meal.id))),
      );
      return true;
    } catch (_) {
      return false;
    } finally {
      ref.invalidate(dailyNutritionProvider);
      ref.invalidate(mealPlanMonthProvider(DateTime(log.date.year, log.date.month)));
    }
  }
}

final mealPlanControllerProvider = AsyncNotifierProvider<MealPlanController, void>(MealPlanController.new);
