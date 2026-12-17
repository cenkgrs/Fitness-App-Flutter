import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/health_providers.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/services/health_service.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../domain/day_metrics.dart';
import '../../../../core/widgets/line_chart_card.dart';
import '../../../nutrition/presentation/controllers/nutrition_providers.dart';
import '../../../workouts/data/exercise_library.dart';
import '../../../workouts/presentation/controllers/workout_providers.dart';

final weightChartPointsProvider = FutureProvider<List<ChartPoint>>((ref) async {
  final entries = await ref.watch(weightEntriesProvider.future);
  return entries.map((e) => ChartPoint(e.date, e.weightKg)).toList();
});

/// exerciseName -> chart points, using max weight lifted per completed session.
final strengthProgressionProvider = FutureProvider<Map<String, List<ChartPoint>>>((ref) async {
  final sessions = await ref.watch(workoutSessionsProvider.future);
  final byExercise = <String, Map<DateTime, double>>{};

  for (final session in sessions.where((s) => s.isCompleted)) {
    final date = session.completedAt ?? session.startedAt;
    final dayKey = DateTime(date.year, date.month, date.day);
    for (final set in session.sets.where((s) => s.isCompleted)) {
      final exerciseMap = byExercise.putIfAbsent(set.exerciseId, () => {});
      final current = exerciseMap[dayKey] ?? 0;
      if (set.actualWeightKg > current) exerciseMap[dayKey] = set.actualWeightKg;
    }
  }

  return byExercise.map((exerciseId, dateMap) {
    final sortedDates = dateMap.keys.toList()..sort();
    return MapEntry(exerciseId, sortedDates.map((d) => ChartPoint(d, dateMap[d]!)).toList());
  });
});

/// Names for every exercise id history can hold: the library, then what
/// was recorded with the sets, then the active program.
final exerciseNameByIdProvider = FutureProvider<Map<String, String>>((ref) async {
  final program = await ref.watch(activeProgramProvider.future);
  final sessions = await ref.watch(workoutSessionsProvider.future);
  final map = <String, String>{for (final e in exerciseLibrary) exerciseIdFor(e.name): e.name};
  for (final session in sessions) {
    for (final set in session.sets) {
      if (set.exerciseName case final name?) map[set.exerciseId] = name;
    }
  }
  for (final day in program?.days ?? const <WorkoutDay>[]) {
    for (final ex in day.exercises) {
      map[ex.id] = ex.name;
    }
  }
  return map;
});

final selectedStrengthExerciseProvider = StateProvider<String?>((ref) => null);

/// Steps and active calories per day for the last [days] days (oldest
/// first); null without health access.
final healthHistoryProvider = FutureProvider.family<List<DailyHealthStats>?, int>((ref, days) {
  // Re-read when today's numbers are refreshed (pull to refresh on home).
  ref.watch(dailyHealthStatsProvider);
  return HealthService.getDailyHistory(days);
});

/// The last [days] days of steps, food, water and training, oldest first
/// and ending today.
final dailyHistoryProvider = FutureProvider.family<List<DayMetrics>, int>((ref, days) async {
  final userId = (await ref.watch(authStateProvider.future))?.id ?? 'local';
  final now = DateTime.now();
  final first = DateTime(now.year, now.month, now.day - (days - 1));
  final today = DateTime(now.year, now.month, now.day);
  // Logging a meal or water elsewhere refreshes these.
  ref.watch(dailyNutritionProvider);
  ref.watch(dailyWaterProvider);
  final repo = ref.watch(nutritionRepositoryProvider);
  final results = await Future.wait([
    repo.getMealsBetween(userId, first, today),
    repo.getWaterBetween(userId, first, today),
    ref.watch(workoutSessionsProvider.future),
    ref.watch(healthHistoryProvider(days).future),
  ]);
  return DayMetrics.build(
    first: first,
    days: days,
    meals: results[0] as List<Meal>,
    water: results[1] as Map<DateTime, int>,
    sessions: results[2] as List<WorkoutSession>,
    health: results[3] as List<DailyHealthStats>?,
  );
});
