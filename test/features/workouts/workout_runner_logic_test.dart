import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/features/workouts/domain/workout_runner_logic.dart';
import 'package:repwise/features/workouts/domain/workout_runner_state.dart';
import 'package:repwise/shared/models/models.dart';

void main() {
  WorkoutDay buildDay() {
    return const WorkoutDay(
      id: 'day1',
      name: 'Push Day',
      dayOfWeek: 1,
      estimatedDuration: Duration(minutes: 45),
      exercises: [
        Exercise(
          id: 'ex1',
          name: 'Bench Press',
          muscleGroup: MuscleGroup.chest,
          equipment: [Equipment.barbell],
          instructions: '',
          restDuration: Duration(seconds: 90),
          sets: [
            ExerciseSet(setNumber: 1, targetReps: 8, targetWeightKg: 60),
            ExerciseSet(setNumber: 2, targetReps: 8, targetWeightKg: 60),
          ],
        ),
        Exercise(
          id: 'ex2',
          name: 'Incline Dumbbell Press',
          muscleGroup: MuscleGroup.chest,
          equipment: [Equipment.dumbbell],
          instructions: '',
          restDuration: Duration(seconds: 60),
          sets: [
            ExerciseSet(setNumber: 1, targetReps: 10, targetWeightKg: 22),
          ],
        ),
      ],
    );
  }

  WorkoutRunnerState initialState() {
    final day = buildDay();
    final session = WorkoutSession(
      id: 'session1',
      userId: 'u1',
      workoutDayId: day.id,
      workoutDayName: day.name,
      status: WorkoutSessionStatus.inProgress,
      startedAt: DateTime(2026, 1, 1),
      sets: const [],
    );
    return WorkoutRunnerState.initial(day, session);
  }

  test('initial state starts on exercise 0, set 0, exercising phase', () {
    final state = initialState();
    expect(state.exerciseIndex, 0);
    expect(state.setIndex, 0);
    expect(state.phase, WorkoutRunnerPhase.exercising);
    expect(state.draftWeightKg, 60);
    expect(state.draftReps, 8);
  });

  test('completing a set logs it and starts rest when more sets remain in the exercise', () {
    final state = initialState();
    final next = WorkoutRunnerLogic.completeSet(state, actualWeight: 60, actualReps: 8);

    expect(next.session.sets.length, 1);
    expect(next.session.sets.first.isCompleted, true);
    expect(next.phase, WorkoutRunnerPhase.resting);
    expect(next.setIndex, 1);
    expect(next.exerciseIndex, 0);
    expect(next.restRemaining, const Duration(seconds: 90));
  });

  test('completing the last set of an exercise advances to the next exercise', () {
    var state = initialState();
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 60, actualReps: 8);
    state = WorkoutRunnerLogic.skipRest(state);
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 62.5, actualReps: 7);

    expect(state.exerciseIndex, 1);
    expect(state.setIndex, 0);
    expect(state.currentExercise.id, 'ex2');
    expect(state.draftWeightKg, 22);
    expect(state.phase, WorkoutRunnerPhase.resting);
  });

  test('completing the final set of the final exercise finishes the session', () {
    var state = initialState();
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 60, actualReps: 8);
    state = WorkoutRunnerLogic.skipRest(state);
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 60, actualReps: 8);
    state = WorkoutRunnerLogic.skipRest(state);
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 22, actualReps: 10);

    expect(state.phase, WorkoutRunnerPhase.finished);
    expect(state.session.status, WorkoutSessionStatus.completed);
    expect(state.session.completedAt, isNotNull);
    expect(state.session.sets.length, 3);
  });

  test('tick counts down rest and auto-transitions to exercising at zero', () {
    var state = initialState();
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 60, actualReps: 8);
    expect(state.phase, WorkoutRunnerPhase.resting);

    state = WorkoutRunnerLogic.tick(state, const Duration(seconds: 89));
    expect(state.phase, WorkoutRunnerPhase.resting);
    expect(state.restRemaining, const Duration(seconds: 1));

    state = WorkoutRunnerLogic.tick(state, const Duration(seconds: 1));
    expect(state.phase, WorkoutRunnerPhase.exercising);
    expect(state.restRemaining, Duration.zero);
  });

  test('tick accumulates elapsed time during the exercising phase', () {
    final state = initialState();
    final next = WorkoutRunnerLogic.tick(state, const Duration(seconds: 5));
    expect(next.elapsed, const Duration(seconds: 5));
    expect(next.phase, WorkoutRunnerPhase.exercising);
  });

  test('paused state does not advance elapsed time', () {
    var state = initialState();
    state = WorkoutRunnerLogic.togglePause(state);
    final next = WorkoutRunnerLogic.tick(state, const Duration(seconds: 10));
    expect(next.elapsed, Duration.zero);
  });

  test('skipRest is a no-op outside the resting phase', () {
    final state = initialState();
    final next = WorkoutRunnerLogic.skipRest(state);
    expect(next.phase, WorkoutRunnerPhase.exercising);
    expect(next, same(state));
  });

  test('adjustRest never goes negative', () {
    var state = initialState();
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 60, actualReps: 8);
    state = WorkoutRunnerLogic.adjustRest(state, const Duration(seconds: -200));
    expect(state.restRemaining, Duration.zero);
  });

  test('skipExercise jumps straight to the next exercise without logging a set', () {
    final state = initialState();
    final next = WorkoutRunnerLogic.skipExercise(state);
    expect(next.exerciseIndex, 1);
    expect(next.session.sets, isEmpty);
    expect(next.phase, WorkoutRunnerPhase.exercising);
  });

  test('skipExercise on the last exercise finishes the session', () {
    var state = initialState();
    state = WorkoutRunnerLogic.skipExercise(state); // now on ex2 (last)
    state = WorkoutRunnerLogic.skipExercise(state); // skip last exercise too
    expect(state.phase, WorkoutRunnerPhase.finished);
    expect(state.session.status, WorkoutSessionStatus.completed);
  });

  test('addExtraSet appends a set to the current exercise using the last set as baseline', () {
    final state = initialState();
    final next = WorkoutRunnerLogic.addExtraSet(state);
    expect(next.currentExercise.sets.length, 3);
    expect(next.currentExercise.sets.last.targetWeightKg, 60);
    expect(next.currentExercise.sets.last.targetReps, 8);
  });

  test('goToExercise jumps to another exercise at its first unlogged set', () {
    final state = initialState();
    final next = WorkoutRunnerLogic.goToExercise(state, 1);
    expect(next.exerciseIndex, 1);
    expect(next.setIndex, 0);
    expect(next.draftWeightKg, 22);
    expect(next.phase, WorkoutRunnerPhase.exercising);
  });

  test('finishing a jumped-to exercise wraps back to ones not done yet', () {
    var state = initialState();
    state = WorkoutRunnerLogic.goToExercise(state, 1);
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 22, actualReps: 10);
    // ex2 was last, but ex1 hasn't been done: the workout goes back to it
    // instead of ending.
    expect(state.phase, WorkoutRunnerPhase.resting);
    expect(state.exerciseIndex, 0);
    expect(state.setIndex, 0);

    var other = initialState();
    other = WorkoutRunnerLogic.completeSet(other, actualWeight: 60, actualReps: 8);
    other = WorkoutRunnerLogic.goToExercise(other, 1);
    other = WorkoutRunnerLogic.completeSet(other, actualWeight: 22, actualReps: 10);
    // Back to ex1 for its second set.
    expect(other.exerciseIndex, 0);
    expect(other.setIndex, 1);
    other = WorkoutRunnerLogic.completeSet(other, actualWeight: 60, actualReps: 8);
    expect(other.phase, WorkoutRunnerPhase.finished);
  });

  test('ending an exercise early keeps its sets and counts it as done', () {
    var state = initialState();
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 60, actualReps: 8); // 1 of 2
    state = WorkoutRunnerLogic.endExercise(state);
    expect(state.exerciseIndex, 1);
    expect(state.phase, WorkoutRunnerPhase.exercising);
    expect(WorkoutRunnerLogic.completedSetCount(state.session, 'ex1'), 1);
    expect(WorkoutRunnerLogic.isExerciseDone(state, 0), isTrue);
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 22, actualReps: 10);
    expect(state.phase, WorkoutRunnerPhase.finished, reason: 'nothing left once ex2 is done');
  });

  test('a skipped exercise can be reopened later', () {
    var state = initialState();
    state = WorkoutRunnerLogic.skipExercise(state); // skip ex1 with no sets
    expect(state.exerciseIndex, 1);
    expect(state.endedExerciseIds, {'ex1'});
    state = WorkoutRunnerLogic.goToExercise(state, 0);
    expect(state.exerciseIndex, 0);
    expect(state.endedExerciseIds, isEmpty);
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 60, actualReps: 8);
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 60, actualReps: 8);
    expect(state.exerciseIndex, 1, reason: 'ex2 still open');
  });

  test('extra sets keep the ended exercises', () {
    var state = initialState();
    state = WorkoutRunnerLogic.skipExercise(state);
    state = WorkoutRunnerLogic.addExtraSet(state);
    expect(state.endedExerciseIds, {'ex1'});
  });

  test('goToExercise ignores exercises whose sets are all logged', () {
    var state = initialState();
    state = WorkoutRunnerLogic.goToExercise(state, 1);
    state = WorkoutRunnerLogic.addExtraSet(state); // keep ex2 open after its first set
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 22, actualReps: 10);
    state = WorkoutRunnerLogic.goToExercise(state, 0);
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 60, actualReps: 8);
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 60, actualReps: 8);
    // ex1 done, next unfinished after it is ex2's extra set.
    expect(state.exerciseIndex, 1);
    expect(state.setIndex, 1);
    expect(WorkoutRunnerLogic.goToExercise(state, 0).exerciseIndex, 1);
  });

  test('finishEarly completes the session with the sets logged so far', () {
    var state = initialState();
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 60, actualReps: 8);
    state = WorkoutRunnerLogic.finishEarly(state);
    expect(state.phase, WorkoutRunnerPhase.finished);
    expect(state.session.status, WorkoutSessionStatus.completed);
    expect(state.session.sets.length, 1);
  });

  const dumbbellPress = Exercise(
    id: 'db',
    name: 'Dumbbell Bench Press',
    muscleGroup: MuscleGroup.chest,
    equipment: [Equipment.dumbbell],
    instructions: '',
    restDuration: Duration(seconds: 45),
    sets: [
      ExerciseSet(setNumber: 1, targetReps: 8, targetWeightKg: 24),
      ExerciseSet(setNumber: 2, targetReps: 8, targetWeightKg: 24),
      ExerciseSet(setNumber: 3, targetReps: 8, targetWeightKg: 24),
    ],
  );

  test('swapping an untouched exercise replaces it, keeping its number of sets', () {
    final state = WorkoutRunnerLogic.swapExercise(initialState(), dumbbellPress);
    expect([for (final e in state.day.exercises) e.id], ['db', 'ex2']);
    expect(state.currentExercise.sets.length, 2);
    expect(state.draftWeightKg, 24);
    expect(state.currentExercise.restDuration, const Duration(seconds: 90));
  });

  test('swapping halfway keeps the sets done and covers the ones left', () {
    var state = WorkoutRunnerLogic.completeSet(initialState(), actualWeight: 60, actualReps: 8);
    state = WorkoutRunnerLogic.swapExercise(state, dumbbellPress);
    expect([for (final e in state.day.exercises) e.id], ['ex1', 'db', 'ex2']);
    expect(state.currentExercise.id, 'db');
    expect(state.currentExercise.sets.length, 1);
    expect(state.phase, WorkoutRunnerPhase.resting, reason: 'the rest that was running goes on');
    expect(WorkoutRunnerLogic.isExerciseDone(state, 0), isTrue);
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 24, actualReps: 8);
    expect(state.currentExercise.id, 'ex2');
    expect(state.session.sets.last.exerciseName, 'Dumbbell Bench Press');
  });

  test('an exercise already in the workout cannot be swapped in or added', () {
    final state = initialState();
    expect(WorkoutRunnerLogic.swapExercise(state, state.day.exercises[1]), same(state));
    expect(WorkoutRunnerLogic.addExercise(state, state.day.exercises[1]), same(state));
  });

  test('an added exercise goes last and has to be done before the workout ends', () {
    var state = WorkoutRunnerLogic.addExercise(initialState(), dumbbellPress);
    expect(state.currentExercise.id, 'ex1');
    state = WorkoutRunnerLogic.endExercise(WorkoutRunnerLogic.endExercise(state));
    expect(state.currentExercise.id, 'db');
    expect(state.phase, WorkoutRunnerPhase.exercising);
  });

  test('a free workout keeps going until the lifter finishes it', () {
    final base = initialState();
    var state = base.copyWith(
      day: WorkoutDay(
        id: freeWorkoutDayId,
        name: 'Free',
        dayOfWeek: 2,
        estimatedDuration: Duration.zero,
        exercises: [base.day.exercises[1]],
      ),
      draftWeightKg: 22,
    );
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: 24, actualReps: 9);
    expect(state.phase, WorkoutRunnerPhase.resting);
    expect(state.currentExercise.sets.length, 2);
    expect(state.setIndex, 1);
    expect((state.draftWeightKg, state.draftReps), (24, 9));
    expect(WorkoutRunnerLogic.finishEarly(state).session.completedSetCount, 1);
  });
}
