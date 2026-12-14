import 'day_metrics.dart';

/// Daily step target for the automatic goal and the steps chart.
const dailyStepGoal = 8000;

/// Main meals expected to be logged for the "log your meals" goal.
const dailyMealsGoal = 3;

/// Share of a day's goals that keeps the streak going: hitting almost all
/// of them counts, so one missed glass of water doesn't reset weeks.
const streakThreshold = 0.8;

enum AutoGoalKind { workout, steps, water, protein, meals }

/// A goal the app tracks by itself from what's logged.
class AutoGoal {
  final AutoGoalKind kind;
  final double current;
  final double target;
  const AutoGoal(this.kind, this.current, this.target);

  bool get done => current >= target;
  double get progress => target <= 0 ? 1 : (current / target).clamp(0, 1).toDouble();
}

/// The automatic goals for a day. Workout only on training days, steps only
/// with health data, protein only with a target.
List<AutoGoal> autoGoalsFor(
  DayMetrics day, {
  required bool isTrainingDay,
  required int proteinTarget,
  required int waterGoalMl,
}) =>
    [
      if (isTrainingDay) AutoGoal(AutoGoalKind.workout, day.workedOut ? 1 : 0, 1),
      if (day.steps != null) AutoGoal(AutoGoalKind.steps, day.steps!.toDouble(), dailyStepGoal.toDouble()),
      AutoGoal(AutoGoalKind.water, day.waterMl.toDouble(), waterGoalMl.toDouble()),
      if (proteinTarget > 0) AutoGoal(AutoGoalKind.protein, day.proteinG, proteinTarget.toDouble()),
      AutoGoal(AutoGoalKind.meals, day.mealsLogged.toDouble(), dailyMealsGoal.toDouble()),
    ];

/// Whether a day with [done] of [total] goals finished keeps the streak.
bool keepsStreak(int done, int total) => total > 0 && done >= (total * streakThreshold).ceil();

/// Days in a row that kept the streak, counting back from today. Today only
/// counts once it's reached (it can't break the streak while it's still
/// going). [daysOldestFirst] is (done, total) per day, ending today.
int goalStreak(List<(int, int)> daysOldestFirst) {
  var streak = 0;
  for (var i = daysOldestFirst.length - 1; i >= 0; i--) {
    final (done, total) = daysOldestFirst[i];
    final isToday = i == daysOldestFirst.length - 1;
    if (keepsStreak(done, total)) {
      streak++;
    } else if (!isToday) {
      break;
    }
  }
  return streak;
}
