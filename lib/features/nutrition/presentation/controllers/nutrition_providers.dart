import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/config/supabase_config.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../../shared/models/models.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../goals/presentation/controllers/goal_providers.dart';
import '../../../workouts/presentation/controllers/workout_providers.dart';
import '../../data/local_nutrition_repository.dart';
import '../../data/supabase_nutrition_repository.dart';
import '../../domain/nutrition_repository.dart';
import '../../domain/training_fuel.dart';

final nutritionRepositoryProvider = Provider<NutritionRepository>((ref) {
  if (SupabaseConfig.isConfigured) {
    return SupabaseNutritionRepository(Supabase.instance.client);
  }
  return LocalNutritionRepository(ref.watch(localStorageServiceProvider));
});

/// The date currently viewed on the Nutrition screen (defaults to today).
final selectedNutritionDateProvider = StateProvider<DateTime>((ref) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
});

/// Targets for the selected date, shifted by what's planned in the program
/// that day (see [TrainingFuel]).
final dayFuelProvider = FutureProvider<DayFuel>((ref) async {
  final date = ref.watch(selectedNutritionDateProvider);
  final goal = await ref.watch(activeGoalProvider.future);
  final program = await ref.watch(activeProgramProvider.future).catchError((_) => null);
  final sessions = ref.watch(workoutSessionsProvider).valueOrNull ?? const <WorkoutSession>[];
  final trained = sessions
      .any((s) => s.startedAt.year == date.year && s.startedAt.month == date.month && s.startedAt.day == date.day);
  return TrainingFuel.forDate(
    date: date,
    calorieGoal: goal?.dailyCalorieTarget ?? 2000,
    proteinGoal: goal?.dailyProteinTarget ?? 120,
    carbsGoal: goal?.dailyCarbsTarget ?? 220,
    fatGoal: goal?.dailyFatTarget ?? 65,
    program: program,
    trainedThatDay: trained,
  );
});

final dailyNutritionProvider = FutureProvider<DailyNutrition>((ref) async {
  final user = ref.watch(authStateProvider).valueOrNull;
  final date = ref.watch(selectedNutritionDateProvider);
  final fuel = await ref.watch(dayFuelProvider.future);
  final meals = await ref.watch(nutritionRepositoryProvider).getMealsForDate(user?.id ?? 'local', date);

  return DailyNutrition(
    date: date,
    meals: meals,
    calorieGoal: fuel.calories,
    proteinGoal: fuel.proteinG,
    carbsGoal: fuel.carbsG,
    fatGoal: fuel.fatG,
  );
});

final weightEntriesProvider = FutureProvider<List<WeightEntry>>((ref) async {
  final user = ref.watch(authStateProvider).valueOrNull;
  return ref.watch(nutritionRepositoryProvider).getWeightEntries(user?.id ?? 'local');
});

/// Simple fixed default — a bodyweight-based target (~35ml/kg) would be
/// more precise, but a flat daily goal is what most water-tracking apps
/// actually use and needs no extra profile plumbing to get right.
const waterGoalMl = 2500;

final dailyWaterProvider = FutureProvider<int>((ref) async {
  final user = ref.watch(authStateProvider).valueOrNull;
  final date = ref.watch(selectedNutritionDateProvider);
  return ref.watch(nutritionRepositoryProvider).getWaterIntake(user?.id ?? 'local', date);
});
