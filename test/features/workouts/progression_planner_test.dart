import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/features/workouts/domain/progression_planner.dart';
import 'package:repwise/shared/models/models.dart';

void main() {
  WorkoutDay buildDay({double weight = 60, int reps = 8}) {
    return WorkoutDay(
      id: 'day1',
      name: 'Push Day',
      dayOfWeek: 1,
      estimatedDuration: const Duration(minutes: 45),
      exercises: [
        Exercise(
          id: 'ex1',
          name: 'Bench Press',
          muscleGroup: MuscleGroup.chest,
          equipment: const [Equipment.barbell],
          instructions: '',
          restDuration: const Duration(seconds: 90),
          sets: [
            const ExerciseSet(setNumber: 0, targetReps: 10, targetWeightKg: 20, isWarmup: true),
            ExerciseSet(setNumber: 1, targetReps: reps, targetWeightKg: weight),
            ExerciseSet(setNumber: 2, targetReps: reps, targetWeightKg: weight),
          ],
        ),
      ],
    );
  }

  var counter = 0;
  WorkoutSession session(int daysAgo, List<(double, int, int)> sets, {String exerciseId = 'ex1'}) {
    final started = DateTime(2026, 1, 30).subtract(Duration(days: daysAgo));
    return WorkoutSession(
      id: 's${counter++}',
      userId: 'u',
      workoutDayId: 'day1',
      workoutDayName: 'Push Day',
      status: WorkoutSessionStatus.completed,
      startedAt: started,
      completedAt: started,
      sets: [
        for (final (i, (w, target, actual)) in sets.indexed)
          WorkoutSet(
            id: 'set${counter++}',
            exerciseId: exerciseId,
            setNumber: i + 1,
            targetWeightKg: w,
            targetReps: target,
            actualWeightKg: w,
            actualReps: actual,
            isCompleted: true,
          ),
      ],
    );
  }

  List<ExerciseSet> working(ProgressionPlan plan) =>
      plan.day.exercises.first.sets.where((s) => !s.isWarmup).toList();

  test('keeps program targets when there is no history', () {
    final plan = ProgressionPlanner.plan(buildDay(), const [], incrementKg: 2.5);
    expect(plan.hints['ex1']!.kind, ProgressionKind.firstTime);
    expect(working(plan).map((s) => s.targetWeightKg), [60, 60]);
  });

  test('adds load after hitting every rep, leaving warm-ups alone', () {
    final history = [session(2, [(60, 8, 8), (60, 8, 9)])];
    final plan = ProgressionPlanner.plan(buildDay(), history, incrementKg: 2.5);
    expect(plan.hints['ex1']!.kind, ProgressionKind.increase);
    expect(plan.hints['ex1']!.deltaKg, 2.5);
    expect(working(plan).map((s) => s.targetWeightKg), [62.5, 62.5]);
    expect(working(plan).map((s) => s.targetReps), [8, 8]);
    expect(plan.day.exercises.first.sets.first.targetWeightKg, 20);
  });

  test('repeats the load after missing reps', () {
    final history = [session(2, [(62.5, 8, 8), (62.5, 8, 6)])];
    final plan = ProgressionPlanner.plan(buildDay(), history, incrementKg: 2.5);
    expect(plan.hints['ex1']!.kind, ProgressionKind.repeat);
    expect(working(plan).map((s) => s.targetWeightKg), [62.5, 62.5]);
  });

  test('repeats when fewer sets were logged than planned', () {
    final history = [session(2, [(60, 8, 8)])];
    final plan = ProgressionPlanner.plan(buildDay(), history, incrementKg: 2.5);
    expect(plan.hints['ex1']!.kind, ProgressionKind.repeat);
  });

  test('deloads ~10% after three sessions without a better estimated 1RM', () {
    final history = [
      session(2, [(70, 8, 6), (70, 8, 5)]),
      session(5, [(70, 8, 7), (70, 8, 6)]),
      session(9, [(70, 8, 7), (70, 8, 7)]),
    ];
    final plan = ProgressionPlanner.plan(buildDay(), history, incrementKg: 2.5);
    expect(plan.hints['ex1']!.kind, ProgressionKind.deload);
    expect(working(plan).map((s) => s.targetWeightKg), [62.5, 62.5]);
    expect(plan.hints['ex1']!.deltaKg, -7.5);
  });

  test('bodyweight work progresses by one rep', () {
    final history = [session(2, [(0, 8, 8), (0, 8, 10)])];
    final plan = ProgressionPlanner.plan(buildDay(weight: 0), history, incrementKg: 2.5);
    expect(plan.hints['ex1']!.kind, ProgressionKind.increase);
    expect(plan.hints['ex1']!.deltaReps, 1);
    expect(working(plan).map((s) => s.targetReps), [9, 9]);
  });

  test('ignores other exercises and unfinished sessions', () {
    final other = session(1, [(100, 5, 5), (100, 5, 5)], exerciseId: 'ex9');
    final unfinished = WorkoutSession(
      id: 'open',
      userId: 'u',
      workoutDayId: 'day1',
      workoutDayName: 'Push Day',
      status: WorkoutSessionStatus.inProgress,
      startedAt: DateTime(2026, 1, 30),
      sets: session(0, [(80, 8, 8), (80, 8, 8)]).sets,
    );
    final plan = ProgressionPlanner.plan(buildDay(), [other, unfinished], incrementKg: 2.5);
    expect(plan.hints['ex1']!.kind, ProgressionKind.firstTime);
  });
}
