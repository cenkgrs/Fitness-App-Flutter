import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/features/nutrition/domain/training_fuel.dart';
import 'package:repwise/shared/models/models.dart';

void main() {
  const exercise = Exercise(
    id: 'ex',
    name: 'Squat',
    muscleGroup: MuscleGroup.legs,
    equipment: [Equipment.barbell],
    instructions: '',
    restDuration: Duration(seconds: 90),
    sets: [ExerciseSet(setNumber: 1, targetReps: 8, targetWeightKg: 60)],
  );

  WorkoutDay day(int weekday, String name, {bool rest = false}) => WorkoutDay(
        id: 'd$weekday',
        name: name,
        dayOfWeek: weekday,
        exercises: rest ? const [] : const [exercise],
        isRestDay: rest,
        estimatedDuration: const Duration(minutes: 45),
      );

  // Mon push, Wed legs, Fri pull; the rest are rest days.
  final program = WorkoutProgram(
    id: 'p',
    userId: 'u',
    name: 'PPL',
    createdAt: DateTime(2026),
    days: [
      day(1, 'Push Day'),
      day(2, 'Rest', rest: true),
      day(3, 'Leg Day'),
      day(4, 'Rest', rest: true),
      day(5, 'Pull Day'),
      day(6, 'Rest', rest: true),
      day(7, 'Rest', rest: true),
    ],
  );

  DayFuel fuelOn(DateTime date, {WorkoutProgram? p, bool trained = false}) => TrainingFuel.forDate(
        date: date,
        calorieGoal: 2400,
        proteinGoal: 160,
        carbsGoal: 250,
        fatGoal: 70,
        program: p,
        trainedThatDay: trained,
      );

  // 2026-01-05 is a Monday.
  DateTime weekday(int n) => DateTime(2026, 1, 4 + n);

  test('leg day gets the larger carb boost, protein and fat unchanged', () {
    final legs = fuelOn(weekday(3), p: program);
    expect(legs.type, FuelDayType.heavy);
    expect(legs.carbsDeltaG, 50);
    expect(legs.calories, 2600);
    expect(legs.proteinG, 160);
    expect(legs.fatG, 70);
    expect(fuelOn(weekday(1), p: program).carbsDeltaG, 25);
  });

  test('rest days give back what training days add over the week', () {
    final week = [for (var d = 1; d <= 7; d++) fuelOn(weekday(d), p: program)];
    final total = week.fold<int>(0, (s, f) => s + f.carbsDeltaG);
    expect(total.abs(), lessThanOrEqualTo(4)); // rounding only
    expect(week[1].type, FuelDayType.rest);
    expect(week[1].carbsDeltaG, isNegative);
  });

  test('an unplanned session still counts as a training day', () {
    final fuel = fuelOn(weekday(2), p: program, trained: true);
    expect(fuel.type, FuelDayType.training);
    expect(fuel.carbsDeltaG, 25);
  });

  test('no program means flat targets', () {
    final fuel = fuelOn(weekday(2));
    expect(fuel.carbsDeltaG, 0);
    expect(fuel.calories, 2400);
  });
}
