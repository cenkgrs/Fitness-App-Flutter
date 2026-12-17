import 'package:uuid/uuid.dart';
import '../../../shared/models/models.dart';
import 'workout_runner_state.dart';

/// Pure state-transition functions for the active-workout state machine.
/// Deliberately free of Timer/BuildContext/Riverpod so the workout flow
/// (set completion, rest countdown, exercise navigation) is unit-testable.
class WorkoutRunnerLogic {
  const WorkoutRunnerLogic._();

  static const _uuid = Uuid();

  static WorkoutRunnerState completeSet(
    WorkoutRunnerState state, {
    required double actualWeight,
    required int actualReps,
    int? rpe,
  }) {
    final planned = state.currentPlannedSet;
    final loggedSet = WorkoutSet(
      id: _uuid.v4(),
      exerciseId: state.currentExercise.id,
      exerciseName: state.currentExercise.name,
      muscleGroup: state.currentExercise.muscleGroup,
      setNumber: (planned?.setNumber) ?? (state.setIndex + 1),
      targetWeightKg: planned?.targetWeightKg ?? actualWeight,
      targetReps: planned?.targetReps ?? actualReps,
      actualWeightKg: actualWeight,
      actualReps: actualReps,
      isCompleted: true,
      rpe: rpe,
      completedAt: DateTime.now(),
    );

    final updatedSession = state.session.copyWith(
      sets: [...state.session.sets, loggedSet],
    );

    final hasMoreSetsInExercise = state.setIndex < state.currentExercise.sets.length - 1;

    if (hasMoreSetsInExercise) {
      final nextSet = state.currentExercise.sets[state.setIndex + 1];
      final restDuration = state.currentExercise.restDuration;
      return state.copyWith(
        session: updatedSession,
        setIndex: state.setIndex + 1,
        draftWeightKg: nextSet.targetWeightKg,
        draftReps: nextSet.targetReps,
        phase: WorkoutRunnerPhase.resting,
        restRemaining: restDuration,
        restTotal: restDuration,
      );
    }

    // Move on to the next exercise that still has sets left, wrapping round
    // to ones passed over earlier: finished, ended or out-of-order exercises
    // are skipped, and the workout only ends when nothing is left.
    final nextIndex = _nextOpenExercise(state.copyWith(session: updatedSession));
    if (nextIndex != null) {
      final nextExercise = state.day.exercises[nextIndex];
      final nextSetIndex = completedSetCount(updatedSession, nextExercise.id);
      final nextSet = nextExercise.sets[nextSetIndex];
      final restDuration = state.currentExercise.restDuration;
      return state.copyWith(
        session: updatedSession,
        exerciseIndex: nextIndex,
        setIndex: nextSetIndex,
        draftWeightKg: nextSet.targetWeightKg,
        draftReps: nextSet.targetReps,
        phase: WorkoutRunnerPhase.resting,
        restRemaining: restDuration,
        restTotal: restDuration,
      );
    }

    // A free workout has no plan to run out of: offer another set until the
    // lifter adds an exercise or finishes.
    if (state.day.id == freeWorkoutDayId) {
      final extended = addExtraSet(state.copyWith(session: updatedSession));
      final rest = state.currentExercise.restDuration;
      return extended.copyWith(
        setIndex: state.setIndex + 1,
        draftWeightKg: actualWeight,
        draftReps: actualReps,
        phase: WorkoutRunnerPhase.resting,
        restRemaining: rest,
        restTotal: rest,
      );
    }

    return state.copyWith(
      session: updatedSession.copyWith(
        status: WorkoutSessionStatus.completed,
        completedAt: DateTime.now(),
      ),
      phase: WorkoutRunnerPhase.finished,
      restRemaining: Duration.zero,
    );
  }

  /// Number of sets already logged for [exerciseId] in [session].
  static int completedSetCount(WorkoutSession session, String exerciseId) =>
      session.sets.where((s) => s.isCompleted && s.exerciseId == exerciseId).length;

  /// Whether the exercise at [index] needs nothing more: every planned set
  /// logged, or ended early by the user.
  static bool isExerciseDone(WorkoutRunnerState state, int index) {
    final exercise = state.day.exercises[index];
    return state.endedExerciseIds.contains(exercise.id) ||
        completedSetCount(state.session, exercise.id) >= exercise.sets.length;
  }

  /// The next exercise after the current one that isn't done, wrapping
  /// round to the start; null when every exercise is done.
  static int? _nextOpenExercise(WorkoutRunnerState state) {
    final count = state.day.exercises.length;
    for (var step = 1; step < count; step++) {
      final i = (state.exerciseIndex + step) % count;
      if (!isExerciseDone(state, i)) return i;
    }
    return null;
  }

  /// [state] moved onto the exercise at [index], at its first unlogged set.
  static WorkoutRunnerState _moveTo(WorkoutRunnerState state, int index) {
    final exercise = state.day.exercises[index];
    final setIndex = completedSetCount(state.session, exercise.id).clamp(0, exercise.sets.length - 1);
    final set = exercise.sets[setIndex];
    return state.copyWith(
      exerciseIndex: index,
      setIndex: setIndex,
      draftWeightKg: set.targetWeightKg,
      draftReps: set.targetReps,
      phase: WorkoutRunnerPhase.exercising,
      restRemaining: Duration.zero,
    );
  }

  static WorkoutRunnerState _finished(WorkoutRunnerState state) => state.copyWith(
        session: state.session.copyWith(status: WorkoutSessionStatus.completed, completedAt: DateTime.now()),
        phase: WorkoutRunnerPhase.finished,
        restRemaining: Duration.zero,
      );

  /// Jumps to another exercise (e.g. when its equipment frees up first),
  /// resuming at its first unlogged set. Fully logged exercises are left
  /// alone; one the user ended early is reopened.
  static WorkoutRunnerState goToExercise(WorkoutRunnerState state, int index) {
    if (index < 0 || index >= state.day.exercises.length || index == state.exerciseIndex) return state;
    final exercise = state.day.exercises[index];
    if (completedSetCount(state.session, exercise.id) >= exercise.sets.length) return state;
    final reopened = state.endedExerciseIds.contains(exercise.id)
        ? state.copyWith(endedExerciseIds: {...state.endedExerciseIds}..remove(exercise.id))
        : state;
    return _moveTo(reopened, index);
  }

  /// Ends the current exercise now, keeping the sets already done (none
  /// means it was skipped), and moves to the next open exercise.
  static WorkoutRunnerState endExercise(WorkoutRunnerState state) {
    final ended = state.copyWith(endedExerciseIds: {...state.endedExerciseIds, state.currentExercise.id});
    final next = _nextOpenExercise(ended);
    return next == null ? _finished(ended) : _moveTo(ended, next);
  }

  /// Ends the workout now, keeping whatever sets were logged so far.
  static WorkoutRunnerState finishEarly(WorkoutRunnerState state) {
    return state.copyWith(
      session: state.session.copyWith(
        status: WorkoutSessionStatus.completed,
        completedAt: DateTime.now(),
      ),
      phase: WorkoutRunnerPhase.finished,
      restRemaining: Duration.zero,
    );
  }

  static WorkoutRunnerState tick(WorkoutRunnerState state, Duration delta) {
    if (state.isPaused || state.phase == WorkoutRunnerPhase.finished) {
      return state.copyWith(elapsed: state.elapsed + (state.isPaused ? Duration.zero : delta));
    }
    final elapsed = state.elapsed + delta;
    if (state.phase != WorkoutRunnerPhase.resting) {
      return state.copyWith(elapsed: elapsed);
    }
    final remaining = state.restRemaining - delta;
    if (remaining <= Duration.zero) {
      return state.copyWith(
        elapsed: elapsed,
        phase: WorkoutRunnerPhase.exercising,
        restRemaining: Duration.zero,
      );
    }
    return state.copyWith(elapsed: elapsed, restRemaining: remaining);
  }

  static WorkoutRunnerState skipRest(WorkoutRunnerState state) {
    if (state.phase != WorkoutRunnerPhase.resting) return state;
    return state.copyWith(phase: WorkoutRunnerPhase.exercising, restRemaining: Duration.zero);
  }

  static WorkoutRunnerState adjustRest(WorkoutRunnerState state, Duration delta) {
    final updated = state.restRemaining + delta;
    return state.copyWith(restRemaining: updated < Duration.zero ? Duration.zero : updated);
  }

  static WorkoutRunnerState togglePause(WorkoutRunnerState state) {
    return state.copyWith(isPaused: !state.isPaused);
  }

  static WorkoutRunnerState updateDraft(WorkoutRunnerState state, {double? weight, int? reps}) {
    return state.copyWith(draftWeightKg: weight, draftReps: reps);
  }

  /// Skips the rest of the current exercise (same as [endExercise]; the
  /// sets already done still count).
  static WorkoutRunnerState skipExercise(WorkoutRunnerState state) => endExercise(state);

  /// Appends an extra ad-hoc set to the current exercise (program-deviation
  /// allowance from the spec) by returning a state whose [WorkoutDay] has
  /// one more planned set for the exercise in progress.
  static WorkoutRunnerState addExtraSet(WorkoutRunnerState state) {
    final exercise = state.currentExercise;
    final lastSet = exercise.sets.isNotEmpty ? exercise.sets.last : null;
    final extraSet = ExerciseSet(
      setNumber: exercise.sets.length + 1,
      targetReps: lastSet?.targetReps ?? state.draftReps,
      targetWeightKg: lastSet?.targetWeightKg ?? state.draftWeightKg,
    );
    final updatedExercise = exercise.copyWith(sets: [...exercise.sets, extraSet]);
    final updatedExercises = [...state.day.exercises];
    updatedExercises[state.exerciseIndex] = updatedExercise;
    return state.copyWith(day: state.day.copyWith(exercises: updatedExercises));
  }

  /// Does [replacement] instead of the current exercise (its machine is
  /// taken, say), for today only. With sets already done, those stay and
  /// the replacement covers the sets that were left.
  static WorkoutRunnerState swapExercise(WorkoutRunnerState state, Exercise replacement) {
    if (state.day.exercises.any((e) => e.id == replacement.id)) return state;
    final current = state.currentExercise;
    final done = completedSetCount(state.session, current.id);
    final left = (current.sets.length - done).clamp(1, current.sets.length);
    final swappedIn = replacement.copyWith(
      sets: [
        for (var i = 0; i < left; i++)
          (i < replacement.sets.length ? replacement.sets[i] : replacement.sets.last).copyWith(setNumber: i + 1),
      ],
      restDuration: current.restDuration,
    );
    final exercises = [...state.day.exercises];
    if (done == 0) {
      exercises[state.exerciseIndex] = swappedIn;
      final ended = {...state.endedExerciseIds}..remove(current.id);
      return _moveTo(
        state.copyWith(day: state.day.copyWith(exercises: exercises), endedExerciseIds: ended),
        state.exerciseIndex,
      );
    }
    exercises.insert(state.exerciseIndex + 1, swappedIn);
    final moved = _moveTo(
      state.copyWith(
        day: state.day.copyWith(exercises: exercises),
        endedExerciseIds: {...state.endedExerciseIds, current.id},
      ),
      state.exerciseIndex + 1,
    );
    // A rest that's running carries on.
    return moved.copyWith(phase: state.phase, restRemaining: state.restRemaining);
  }

  /// Adds [exercise] to the end of today's workout. The one in progress
  /// carries on.
  static WorkoutRunnerState addExercise(WorkoutRunnerState state, Exercise exercise) {
    if (state.day.exercises.any((e) => e.id == exercise.id)) return state;
    return state.copyWith(day: state.day.copyWith(exercises: [...state.day.exercises, exercise]));
  }
}
