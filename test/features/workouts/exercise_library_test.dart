import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/features/workouts/data/exercise_library.dart';
import 'package:repwise/shared/models/models.dart';

void main() {
  test('library names and ids are unique and every language is covered', () {
    final ids = <String>{};
    for (final e in exerciseLibrary) {
      expect(ids.add(exerciseIdFor(e.name)), isTrue, reason: 'duplicate id for ${e.name}');
      expect(e.localNames.keys, containsAll(['tr', 'de', 'es', 'fr']), reason: e.name);
    }
    expect(exerciseLibrary.length, greaterThanOrEqualTo(60));
  });

  test('exercise ids are stable slugs, with a hash for non-Latin names', () {
    expect(exerciseIdFor('Bench Press (Barbell)'), 'bench-press-barbell');
    expect(exerciseIdFor(' Lat Pulldown '), 'lat-pulldown');
    final cyrillic = exerciseIdFor('Жим лёжа');
    expect(cyrillic, startsWith('ex-'));
    expect(exerciseIdFor('Жим лёжа'), cyrillic);
    expect(exerciseIdFor('Становая тяга'), isNot(cyrillic));
  });

  test('library exercises become plannable exercises', () {
    final plank = libraryExercise('Plank')!.toExercise(sets: 3, reps: 10, weightKg: 20);
    expect(plank.sets.length, 3);
    expect(plank.sets.first.targetReps, 45, reason: 'timed holds use seconds');
    expect(plank.sets.first.targetWeightKg, 0, reason: 'bodyweight');
    final bench = libraryExercise('Bench Press (Barbell)')!.toExercise(weightKg: 60);
    expect(bench.sets.first.targetWeightKg, 60);
    expect(bench.id, 'bench-press-barbell');
  });

  test('a week is always seven days, Monday first, gaps filled with rest', () {
    const tuesday = WorkoutDay(
      id: 't',
      name: 'Push Day',
      dayOfWeek: 2,
      exercises: [],
      estimatedDuration: Duration(minutes: 45),
    );
    const duplicateTuesday = WorkoutDay(
      id: 't2',
      name: 'Other',
      dayOfWeek: 2,
      exercises: [],
      estimatedDuration: Duration(minutes: 45),
    );
    final week = completeWeek([duplicateTuesday.copyWithId('x'), tuesday], restDayId: (w) => 'rest-$w');
    expect(week.map((d) => d.dayOfWeek), [1, 2, 3, 4, 5, 6, 7]);
    expect(week[1].id, 'x');
    expect(week.where((d) => d.isRestDay).length, 6);
    expect(week.first.id, 'rest-1');
  });

  test('exercisesForDuration grows with session length', () {
    expect([30, 45, 60, 75, 120].map(exercisesForDuration), [5, 6, 7, 8, 8]);
  });
}
