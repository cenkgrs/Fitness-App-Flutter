import '../../../shared/models/models.dart';

/// One week in review: what the scale and the food log say about real
/// energy needs, how training went, and what the targets should become.
class CheckInResult {
  final int loggedDays;
  final double? avgIntake;

  /// Body-weight trend from a least-squares fit, kg per week.
  final double? weightTrendPerWeek;

  /// Maintenance calories implied by intake versus weight change.
  final int? estimatedTdee;

  final int currentCalories;
  final int? suggestedCalories;
  final int? suggestedCarbs;

  final int sessionsThisWeek;
  final int weeklyWorkoutTarget;
  final double volumeThisWeek;
  final double volumeLastWeek;
  final int personalRecords;

  const CheckInResult({
    required this.loggedDays,
    required this.avgIntake,
    required this.weightTrendPerWeek,
    required this.estimatedTdee,
    required this.currentCalories,
    required this.suggestedCalories,
    required this.suggestedCarbs,
    required this.sessionsThisWeek,
    required this.weeklyWorkoutTarget,
    required this.volumeThisWeek,
    required this.volumeLastWeek,
    required this.personalRecords,
  });

  bool get hasEnergyEstimate => estimatedTdee != null;
  int get calorieChange => (suggestedCalories ?? currentCalories) - currentCalories;
  bool get suggestsChange => suggestedCalories != null && calorieChange.abs() >= 50;

  Map<String, dynamic> toJson() => {
        'loggedDays': loggedDays,
        'avgIntake': avgIntake?.round(),
        'weightTrendKgPerWeek': weightTrendPerWeek == null ? null : double.parse(weightTrendPerWeek!.toStringAsFixed(2)),
        'estimatedTdee': estimatedTdee,
        'currentCalorieTarget': currentCalories,
        'suggestedCalorieTarget': suggestedCalories,
        'sessionsThisWeek': sessionsThisWeek,
        'weeklyWorkoutTarget': weeklyWorkoutTarget,
        'volumeThisWeekKg': volumeThisWeek.round(),
        'volumeLastWeekKg': volumeLastWeek.round(),
        'personalRecords': personalRecords,
      };
}

class WeeklyCheckIn {
  const WeeklyCheckIn._();

  static const kcalPerKg = 7700.0;
  static const _minLoggedDays = 7;
  static const _maxWeeklyChange = 300;

  /// Days with less than this logged are treated as incomplete logs and
  /// left out, so a forgotten dinner doesn't read as a deficit.
  static const _minDayKcal = 800.0;

  /// Target body-weight change per week, as a fraction of body weight.
  static double weeklyRate(PrimaryGoal goal) => switch (goal) {
        PrimaryGoal.loseWeight || PrimaryGoal.loseFat => -0.005,
        PrimaryGoal.gainWeight => 0.004,
        PrimaryGoal.buildMuscle => 0.0025,
        PrimaryGoal.maintainFitness => 0,
      };

  static int calorieFloor(Gender gender) => switch (gender) {
        Gender.male => 1500,
        Gender.female => 1200,
        Gender.unspecified => 1350,
      };

  static CheckInResult compute({
    required DateTime now,
    required Goal goal,
    required Gender gender,
    required List<WeightEntry> weights,
    required Map<DateTime, double> dailyIntake,
    required List<WorkoutSession> sessions,
  }) {
    final today = DateTime(now.year, now.month, now.day);

    // Energy: two weeks of food log against three weeks of weigh-ins.
    final intakeDays = dailyIntake.entries
        .where((e) => !e.key.isAfter(today) && today.difference(e.key).inDays < 14 && e.value >= _minDayKcal)
        .map((e) => e.value)
        .toList();
    final avgIntake = intakeDays.isEmpty ? null : intakeDays.reduce((a, b) => a + b) / intakeDays.length;

    final recentWeights = weights.where((w) => today.difference(w.date).inDays < 21).toList()
      ..sort((a, b) => a.date.compareTo(b.date));
    final slopePerDay = _slopePerDay(recentWeights);

    int? tdee;
    int? suggested;
    int? suggestedCarbs;
    if (avgIntake != null && intakeDays.length >= _minLoggedDays && slopePerDay != null) {
      tdee = (avgIntake - slopePerDay * kcalPerKg).round();
      final bodyWeight = recentWeights.last.weightKg;
      final dailyAdjust = weeklyRate(goal.type) * bodyWeight * kcalPerKg / 7;
      final ideal = tdee + dailyAdjust;
      final current = goal.dailyCalorieTarget;
      final step = (ideal - current).clamp(-_maxWeeklyChange, _maxWeeklyChange);
      final next = ((current + step) / 10).round() * 10;
      suggested = next < calorieFloor(gender) ? calorieFloor(gender) : next;
      // Protein and fat hold; carbs absorb the change.
      suggestedCarbs = (goal.dailyCarbsTarget + (suggested - current) / 4).round().clamp(50, 1000);
    }

    // Training: this week versus the one before.
    bool within(DateTime d, int fromDaysAgo, int toDaysAgo) {
      final age = today.difference(DateTime(d.year, d.month, d.day)).inDays;
      return age >= fromDaysAgo && age < toDaysAgo;
    }

    final done = sessions.where((s) => s.isCompleted).toList();
    final thisWeek = done.where((s) => within(s.startedAt, 0, 7)).toList();
    final lastWeek = done.where((s) => within(s.startedAt, 7, 14)).toList();

    return CheckInResult(
      loggedDays: intakeDays.length,
      avgIntake: avgIntake,
      weightTrendPerWeek: slopePerDay == null ? null : slopePerDay * 7,
      estimatedTdee: tdee,
      currentCalories: goal.dailyCalorieTarget,
      suggestedCalories: suggested,
      suggestedCarbs: suggestedCarbs,
      sessionsThisWeek: thisWeek.length,
      weeklyWorkoutTarget: goal.weeklyWorkoutTarget,
      volumeThisWeek: thisWeek.fold(0.0, (s, w) => s + w.totalVolumeKg),
      volumeLastWeek: lastWeek.fold(0.0, (s, w) => s + w.totalVolumeKg),
      personalRecords: thisWeek.fold(0, (s, w) => s + w.personalRecordSetIds.length),
    );
  }

  /// Least-squares slope in kg/day; null without two weigh-ins at least a
  /// week apart (anything shorter is mostly water noise).
  static double? _slopePerDay(List<WeightEntry> sorted) {
    if (sorted.length < 2) return null;
    final first = sorted.first.date;
    if (sorted.last.date.difference(first).inDays < 7) return null;
    final xs = [for (final w in sorted) w.date.difference(first).inHours / 24];
    final ys = [for (final w in sorted) w.weightKg];
    final n = xs.length;
    final mx = xs.reduce((a, b) => a + b) / n;
    final my = ys.reduce((a, b) => a + b) / n;
    var num = 0.0, den = 0.0;
    for (var i = 0; i < n; i++) {
      num += (xs[i] - mx) * (ys[i] - my);
      den += (xs[i] - mx) * (xs[i] - mx);
    }
    return den == 0 ? null : num / den;
  }
}
