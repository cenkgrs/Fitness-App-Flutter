import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/features/progress/domain/day_goals.dart';
import 'package:repwise/features/progress/domain/day_metrics.dart';
import 'package:repwise/shared/models/models.dart';
import 'package:repwise/shared/services/health_service.dart';
import 'package:repwise/features/goals/presentation/controllers/daily_goal_providers.dart';

DayMetrics _day({int? steps = 9000, int water = 2600, double protein = 170, int meals = 3, bool trained = true}) =>
    DayMetrics(
      date: DateTime(2026, 12, 14),
      steps: steps,
      activeKcal: 300,
      eatenKcal: 2400,
      proteinG: protein,
      waterMl: water,
      mealsLogged: meals,
      workedOut: trained,
    );

void main() {
  group('automatic goals', () {
    test('a full day ticks every goal', () {
      final goals = autoGoalsFor(_day(), isTrainingDay: true, proteinTarget: 160, waterGoalMl: 2500);
      expect(goals.map((g) => g.kind), AutoGoalKind.values);
      expect(goals.every((g) => g.done), isTrue);
    });

    test('rest days drop the workout, no health data drops steps, no target drops protein', () {
      final goals = autoGoalsFor(_day(steps: null), isTrainingDay: false, proteinTarget: 0, waterGoalMl: 2500);
      expect(goals.map((g) => g.kind), [AutoGoalKind.water, AutoGoalKind.meals]);
    });

    test('progress is partial and capped', () {
      final steps = autoGoalsFor(_day(steps: 4000), isTrainingDay: false, proteinTarget: 0, waterGoalMl: 2500).first;
      expect(steps.progress, 0.5);
      expect(steps.done, isFalse);
      final over = autoGoalsFor(_day(steps: 20000), isTrainingDay: false, proteinTarget: 0, waterGoalMl: 2500).first;
      expect(over.progress, 1);
    });
  });

  group('streak', () {
    test('80% of the goals keeps it', () {
      expect(keepsStreak(4, 5), isTrue);
      expect(keepsStreak(3, 5), isFalse);
      expect(keepsStreak(0, 0), isFalse);
    });

    test('counts back from today; an unfinished today does not break it', () {
      expect(goalStreak([(5, 5), (4, 5), (5, 5), (1, 5)]), 3);
      expect(goalStreak([(5, 5), (2, 5), (5, 5), (5, 5)]), 2);
      expect(goalStreak([(5, 5), (5, 5), (2, 5), (1, 5)]), 0);
    });
  });

  test('day metrics add up meals, water, workouts and health per day', () {
    final first = DateTime(2026, 12, 12);
    MealEntry entry(double kcal, double p) =>
        MealEntry(id: '$kcal', name: 'x', quantityGrams: 100, calories: kcal, proteinG: p, carbsG: 0, fatG: 0);
    final days = DayMetrics.build(
      first: first,
      days: 3,
      meals: [
        Meal(id: 'a', userId: 'u', date: DateTime(2026, 12, 12), type: MealType.breakfast, entries: [entry(500, 30)]),
        Meal(id: 'b', userId: 'u', date: DateTime(2026, 12, 12), type: MealType.dinner, entries: [entry(700, 50)]),
        Meal(id: 'c', userId: 'u', date: DateTime(2026, 12, 14), type: MealType.lunch, entries: const []),
      ],
      water: {DateTime(2026, 12, 13): 1800},
      sessions: [
        WorkoutSession(
          id: 's',
          userId: 'u',
          workoutDayId: 'd',
          workoutDayName: 'Push',
          status: WorkoutSessionStatus.completed,
          startedAt: DateTime(2026, 12, 14, 18),
          sets: const [],
        ),
      ],
      health: const [
        DailyHealthStats(steps: 1, activeCaloriesBurned: 10),
        DailyHealthStats(steps: 2, activeCaloriesBurned: 20),
        DailyHealthStats(steps: 3, activeCaloriesBurned: 30),
      ],
    );
    expect(days.map((d) => d.date.day), [12, 13, 14]);
    expect(days[0].eatenKcal, 1200);
    expect(days[0].proteinG, 80);
    expect(days[0].mealsLogged, 2);
    expect(days[1].waterMl, 1800);
    expect(days[2].mealsLogged, 0, reason: 'an empty meal is not a logged meal');
    expect(days.map((d) => d.workedOut), [false, false, true]);
    expect(days.map((d) => d.steps), [1, 2, 3]);

    final noHealth = DayMetrics.build(first: first, days: 3, meals: const [], water: const {}, sessions: const [], health: null);
    expect(noHealth.every((d) => d.steps == null), isTrue);
  });

  test('recurring goals show from the day they were added until stopped, ticks per day', () {
    final r = RecurringGoal(id: 'r', userId: 'u', title: 'Stretch', createdAt: DateTime(2026, 12, 10, 21));
    final stopped = r.archived(DateTime(2026, 12, 13, 8));
    expect(r.isActiveOn(DateTime(2026, 12, 9)), isFalse);
    expect(r.isActiveOn(DateTime(2026, 12, 10)), isTrue);
    expect(stopped.isActiveOn(DateTime(2026, 12, 12)), isTrue);
    expect(stopped.isActiveOn(DateTime(2026, 12, 13)), isFalse);

    final tick = DailyGoal(id: 't', userId: 'u', date: DateTime(2026, 12, 11), title: 'Stretch', done: true, recurringGoalId: 'r');
    final oneOff = DailyGoal(id: 'o', userId: 'u', date: DateTime(2026, 12, 11), title: 'Read');
    final day = ownGoalsOn(DateTime(2026, 12, 11), [r], [tick, oneOff]);
    expect(day.map((g) => (g.title, g.done, g.isRecurring)), [('Stretch', true, true), ('Read', false, false)]);
    final next = ownGoalsOn(DateTime(2026, 12, 12), [r], const []);
    expect(next.single.done, isFalse);
    expect(next.single.row, isNull);
  });
}
