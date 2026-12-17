import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/models/models.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../goals/presentation/controllers/goal_providers.dart';
import '../../../nutrition/domain/training_fuel.dart';
import '../../../nutrition/presentation/controllers/nutrition_providers.dart';
import '../../../workouts/presentation/controllers/workout_providers.dart';
import '../../domain/training_adherence.dart';

/// The month shown on the Consistency tab (its first day).
final consistencyMonthProvider = StateProvider<DateTime>((ref) {
  final now = DateTime.now();
  return DateTime(now.year, now.month);
});

final monthAdherenceProvider = FutureProvider.family<MonthAdherence, DateTime>((ref, month) async {
  final sessions = await ref.watch(workoutSessionsProvider.future);
  final program = await ref.watch(activeProgramProvider.future).catchError((_) => null);
  final programs = await ref.watch(programLibraryProvider.future).catchError((_) => const <WorkoutProgram>[]);
  DateTime? since = program?.createdAt;
  for (final p in programs) {
    if (since == null || p.createdAt.isBefore(since)) since = p.createdAt;
  }
  return monthAdherence(
    month: month,
    trainingWeekdays: {
      for (final d in program?.days ?? const <WorkoutDay>[])
        if (!d.isRestDay) d.dayOfWeek,
    },
    workoutDays: sessions.where((s) => s.isCompleted).map(sessionDay),
    since: since?.toLocal(),
    today: DateTime.now(),
  );
});

/// Days of [month] with any food logged.
final loggedFoodDaysProvider = FutureProvider.family<Set<DateTime>, DateTime>((ref, month) async {
  ref.watch(dailyNutritionProvider); // Re-read when something is logged.
  final userId = (await ref.watch(authStateProvider.future))?.id ?? 'local';
  final meals = await ref
      .watch(nutritionRepositoryProvider)
      .getMealsBetween(userId, DateTime(month.year, month.month), DateTime(month.year, month.month + 1, 0));
  return {
    for (final m in meals)
      if (m.entries.isNotEmpty) dayOnly(m.date),
  };
});

/// Finished workouts of one day next to their plans, earliest first.
final dayWorkoutsProvider = FutureProvider.family<List<WorkoutReport>, DateTime>((ref, date) async {
  final sessions = await ref.watch(workoutSessionsProvider.future);
  final programs = await ref.watch(programLibraryProvider.future).catchError((_) => const <WorkoutProgram>[]);
  final days = {
    for (final p in programs)
      for (final d in p.days) d.id: d,
  };
  final ofDay = sessions.where((s) => s.isCompleted && sessionDay(s) == dayOnly(date)).toList()
    ..sort((a, b) => a.startedAt.compareTo(b.startedAt));
  return [for (final s in ofDay) reportFor(s, programDay: days[s.workoutDayId])];
});

/// Food and targets of any one day (the nutrition tab's own provider only
/// covers the day selected there).
final dayNutritionProvider = FutureProvider.family<DailyNutrition, DateTime>((ref, date) async {
  ref.watch(dailyNutritionProvider); // Re-read when something is logged.
  final userId = (await ref.watch(authStateProvider.future))?.id ?? 'local';
  final goal = await ref.watch(activeGoalProvider.future);
  final program = await ref.watch(activeProgramProvider.future).catchError((_) => null);
  final sessions = await ref.watch(workoutSessionsProvider.future);
  final fuel = TrainingFuel.forDate(
    date: date,
    calorieGoal: goal?.dailyCalorieTarget ?? 2000,
    proteinGoal: goal?.dailyProteinTarget ?? 120,
    carbsGoal: goal?.dailyCarbsTarget ?? 220,
    fatGoal: goal?.dailyFatTarget ?? 65,
    program: program,
    trainedThatDay: sessions.any((s) => s.isCompleted && sessionDay(s) == dayOnly(date)),
  );
  return DailyNutrition(
    date: date,
    meals: await ref.watch(nutritionRepositoryProvider).getMealsForDate(userId, date),
    calorieGoal: fuel.calories,
    proteinGoal: fuel.proteinG,
    carbsGoal: fuel.carbsG,
    fatGoal: fuel.fatG,
  );
});

final dayWaterProvider = FutureProvider.family<int, DateTime>((ref, date) async {
  ref.watch(dailyWaterProvider);
  final userId = (await ref.watch(authStateProvider.future))?.id ?? 'local';
  return ref.watch(nutritionRepositoryProvider).getWaterIntake(userId, date);
});
