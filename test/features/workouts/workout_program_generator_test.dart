import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/features/workouts/data/exercise_library.dart';
import 'package:repwise/features/workouts/domain/workout_program_generator.dart';
import 'package:repwise/shared/models/models.dart';

void main() {
  const generator = WorkoutProgramGenerator();

  UserProfile buildProfile({required int daysPerWeek, int minutes = 45}) {
    return UserProfile(
      userId: 'u1',
      name: 'Test',
      age: 25,
      heightCm: 175,
      weightKg: 75,
      gender: Gender.male,
      fitnessLevel: FitnessLevel.intermediate,
      primaryGoal: PrimaryGoal.buildMuscle,
      targetWeightKg: 75,
      workoutDaysPerWeek: daysPerWeek,
      workoutDurationMinutes: minutes,
      workoutLocation: WorkoutLocation.gym,
      availableEquipment: const [],
      activityLevel: ActivityLevel.moderatelyActive,
      nutritionPreference: NutritionPreference.standard,
    );
  }

  test('program always has exactly 7 days', () {
    final program = generator.generate(buildProfile(daysPerWeek: 4));
    expect(program.days.length, 7);
  });

  test('training day count matches workoutDaysPerWeek', () {
    for (final days in [2, 3, 4, 5, 6]) {
      final program = generator.generate(buildProfile(daysPerWeek: days));
      final trainingDays = program.days.where((d) => !d.isRestDay).length;
      expect(trainingDays, days, reason: 'expected $days training days');
    }
  });

  test('every training day has at least one exercise with sets', () {
    final program = generator.generate(buildProfile(daysPerWeek: 4));
    for (final day in program.days.where((d) => !d.isRestDay)) {
      expect(day.exercises, isNotEmpty);
      for (final exercise in day.exercises) {
        expect(exercise.sets, isNotEmpty);
      }
    }
  });

  test('rest days carry no exercises', () {
    final program = generator.generate(buildProfile(daysPerWeek: 3));
    for (final day in program.days.where((d) => d.isRestDay)) {
      expect(day.exercises, isEmpty);
    }
  });

  test('session length sets the number of exercises', () {
    for (final (minutes, expected) in [(30, 5), (45, 6), (60, 7), (90, 8)]) {
      final program = generator.generate(buildProfile(daysPerWeek: 4, minutes: minutes));
      for (final day in program.days.where((d) => !d.isRestDay)) {
        expect(day.exercises.length, expected, reason: '$minutes min ${day.name}');
      }
    }
  });

  test('training days are spread across the week, Monday first', () {
    List<int> weekdays(int days) => generator
        .generate(buildProfile(daysPerWeek: days))
        .days
        .where((d) => !d.isRestDay)
        .map((d) => d.dayOfWeek)
        .toList();
    expect(weekdays(3), [1, 3, 5]);
    expect(weekdays(4), [1, 2, 4, 5]);
    final program = generator.generate(buildProfile(daysPerWeek: 4));
    expect(program.days.map((d) => d.dayOfWeek), [1, 2, 3, 4, 5, 6, 7]);
    expect(program.source, ProgramSource.starter);
  });

  test('every starter exercise comes from the library with a name-based id', () {
    for (final days in [2, 3, 4, 5, 6]) {
      final program = generator.generate(buildProfile(daysPerWeek: days, minutes: 90));
      for (final e in program.days.expand((d) => d.exercises)) {
        expect(libraryExercise(e.name), isNotNull, reason: e.name);
        expect(e.id, exerciseIdFor(e.name));
      }
      for (final day in program.days) {
        final ids = day.exercises.map((e) => e.id).toList();
        expect(ids.toSet().length, ids.length, reason: 'duplicate exercise on ${day.name}');
      }
    }
  });
}
