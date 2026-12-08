import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/features/checkin/domain/weekly_checkin.dart';
import 'package:repwise/shared/models/models.dart';

void main() {
  final now = DateTime(2026, 3, 22, 9);
  final today = DateTime(2026, 3, 22);

  Goal goal(PrimaryGoal type, {int calories = 2200, int carbs = 220}) => Goal(
        id: 'g',
        userId: 'u',
        type: type,
        weeklyWorkoutTarget: 4,
        dailyCalorieTarget: calories,
        dailyProteinTarget: 150,
        dailyCarbsTarget: carbs,
        dailyFatTarget: 70,
        createdAt: DateTime(2026),
      );

  List<WeightEntry> weights(double start, double perWeek, {int days = 20}) => [
        for (var d = days; d >= 0; d -= 2)
          WeightEntry(
            id: 'w$d',
            userId: 'u',
            date: today.subtract(Duration(days: d)),
            weightKg: start + perWeek * (days - d) / 7,
          ),
      ];

  Map<DateTime, double> intake(double kcal, {int days = 14}) => {
        for (var d = 0; d < days; d++) today.subtract(Duration(days: d)): kcal,
      };

  test('estimates maintenance from intake and weight trend', () {
    // Eating 2200 and losing 0.5 kg/week → ~2750 maintenance.
    final r = WeeklyCheckIn.compute(
      now: now,
      goal: goal(PrimaryGoal.maintainFitness),
      gender: Gender.male,
      weights: weights(80, -0.5),
      dailyIntake: intake(2200),
      sessions: const [],
    );
    expect(r.weightTrendPerWeek, closeTo(-0.5, 0.01));
    expect(r.estimatedTdee, closeTo(2750, 5));
    // Maintaining: move toward 2750, but at most 300 a week.
    expect(r.suggestedCalories, 2500);
    expect(r.suggestedCarbs, 220 + 75);
    expect(r.suggestsChange, isTrue);
  });

  test('a cut that is already on pace keeps the target', () {
    // Losing 0.4 kg/week at 80 kg is exactly the 0.5% goal.
    final r = WeeklyCheckIn.compute(
      now: now,
      goal: goal(PrimaryGoal.loseFat),
      gender: Gender.male,
      weights: weights(80, -0.4),
      dailyIntake: intake(2200),
      sessions: const [],
    );
    expect(r.suggestsChange, isFalse);
  });

  test('needs a week of food logs and a week of weigh-ins', () {
    final fewLogs = WeeklyCheckIn.compute(
      now: now,
      goal: goal(PrimaryGoal.loseFat),
      gender: Gender.female,
      weights: weights(70, -0.3),
      dailyIntake: intake(1900, days: 5),
      sessions: const [],
    );
    expect(fewLogs.hasEnergyEstimate, isFalse);
    expect(fewLogs.loggedDays, 5);

    final shortWeights = WeeklyCheckIn.compute(
      now: now,
      goal: goal(PrimaryGoal.loseFat),
      gender: Gender.female,
      weights: weights(70, -0.3, days: 4),
      dailyIntake: intake(1900),
      sessions: const [],
    );
    expect(shortWeights.hasEnergyEstimate, isFalse);
  });

  test('ignores half-logged days and never goes under the floor', () {
    final log = intake(1300)..[today] = 400;
    final r = WeeklyCheckIn.compute(
      now: now,
      goal: goal(PrimaryGoal.loseWeight, calories: 1300, carbs: 120),
      gender: Gender.female,
      weights: weights(60, 0.2),
      dailyIntake: log,
      sessions: const [],
    );
    expect(r.loggedDays, 13);
    expect(r.suggestedCalories, 1200);
  });

  test('summarises training against the week before', () {
    WorkoutSession s(int daysAgo, double kg, {List<String> prs = const []}) => WorkoutSession(
          id: 's$daysAgo',
          userId: 'u',
          workoutDayId: 'd',
          workoutDayName: 'Push Day',
          status: WorkoutSessionStatus.completed,
          startedAt: today.subtract(Duration(days: daysAgo)).add(const Duration(hours: 18)),
          personalRecordSetIds: prs,
          sets: [
            WorkoutSet(
              id: 'x$daysAgo',
              exerciseId: 'e',
              setNumber: 1,
              targetWeightKg: kg,
              targetReps: 10,
              actualWeightKg: kg,
              actualReps: 10,
              isCompleted: true,
            ),
          ],
        );
    final r = WeeklyCheckIn.compute(
      now: now,
      goal: goal(PrimaryGoal.buildMuscle),
      gender: Gender.male,
      weights: const [],
      dailyIntake: const {},
      sessions: [s(0, 100, prs: ['x0']), s(3, 100), s(8, 80), s(15, 500)],
    );
    expect(r.sessionsThisWeek, 2);
    expect(r.volumeThisWeek, 2000);
    expect(r.volumeLastWeek, 800);
    expect(r.personalRecords, 1);
  });
}
