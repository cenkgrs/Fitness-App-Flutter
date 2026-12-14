import '../../../shared/models/models.dart';
import '../../../shared/services/health_service.dart';

/// Everything tracked for one day, for history charts and daily goals.
class DayMetrics {
  final DateTime date;

  /// Null when health data isn't connected.
  final int? steps;
  final double? activeKcal;

  final double eatenKcal;
  final double proteinG;
  final int waterMl;

  /// Meal slots (breakfast, lunch...) with anything logged.
  final int mealsLogged;

  final bool workedOut;

  const DayMetrics({
    required this.date,
    required this.steps,
    required this.activeKcal,
    required this.eatenKcal,
    required this.proteinG,
    required this.waterMl,
    required this.mealsLogged,
    required this.workedOut,
  });

  /// Days [first]..[first + days - 1] from raw records. [health] is one
  /// entry per day in the same order, or null without health access.
  static List<DayMetrics> build({
    required DateTime first,
    required int days,
    required List<Meal> meals,
    required Map<DateTime, int> water,
    required List<WorkoutSession> sessions,
    required List<DailyHealthStats>? health,
  }) {
    DateTime dayOf(DateTime d) => DateTime(d.year, d.month, d.day);
    final mealsByDay = <DateTime, List<Meal>>{};
    for (final m in meals) {
      mealsByDay.putIfAbsent(dayOf(m.date), () => []).add(m);
    }
    final waterByDay = {for (final e in water.entries) dayOf(e.key): e.value};
    final trainedDays = {
      for (final s in sessions)
        if (s.isCompleted) dayOf(s.startedAt)
    };

    return [
      for (var i = 0; i < days; i++)
        () {
          final day = DateTime(first.year, first.month, first.day + i);
          final dayMeals = mealsByDay[day] ?? const <Meal>[];
          final stats = health != null && i < health.length ? health[i] : null;
          return DayMetrics(
            date: day,
            steps: stats?.steps,
            activeKcal: stats?.activeCaloriesBurned,
            eatenKcal: dayMeals.fold(0.0, (s, m) => s + m.totalCalories),
            proteinG: dayMeals.fold(0.0, (s, m) => s + m.totalProteinG),
            waterMl: waterByDay[day] ?? 0,
            mealsLogged: dayMeals.where((m) => m.entries.isNotEmpty).map((m) => m.type).toSet().length,
            workedOut: trainedDays.contains(day),
          );
        }(),
    ];
  }
}
