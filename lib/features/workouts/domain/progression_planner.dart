import '../../../shared/models/models.dart';

enum ProgressionKind {
  /// No history for this exercise yet — the program's targets stand.
  firstTime,

  /// Every working set hit its reps last time: add load (or a rep, for
  /// bodyweight work).
  increase,

  /// Missed reps last time: same load, same rep target, try again.
  repeat,

  /// Three sessions without a better estimated 1RM and the last one missed
  /// reps: drop ~10% and build back up.
  deload,
}

class ProgressionHint {
  final ProgressionKind kind;

  /// Change in working weight versus last time (kg); negative on deload.
  final double deltaKg;

  /// Change in target reps versus the program (bodyweight progression).
  final int deltaReps;

  const ProgressionHint(this.kind, {this.deltaKg = 0, this.deltaReps = 0});
}

class ProgressionPlan {
  final WorkoutDay day;
  final Map<String, ProgressionHint> hints;
  const ProgressionPlan(this.day, this.hints);
}

/// Double progression across sessions: the program defines the rep target,
/// history decides the load. Pure so it can be unit tested.
class ProgressionPlanner {
  const ProgressionPlanner._();

  static const _plateauWindow = 3;
  static const _deloadFactor = 0.9;

  static ProgressionPlan plan(
    WorkoutDay day,
    List<WorkoutSession> history, {
    required double incrementKg,
  }) {
    final sessions = history.where((s) => s.isCompleted).toList()
      ..sort((a, b) => b.startedAt.compareTo(a.startedAt));

    final hints = <String, ProgressionHint>{};
    final exercises = <Exercise>[];
    for (final exercise in day.exercises) {
      final past = <List<WorkoutSet>>[];
      for (final session in sessions) {
        final sets = session.sets.where((s) => s.isCompleted && s.exerciseId == exercise.id).toList();
        if (sets.isNotEmpty) past.add(sets);
        if (past.length == _plateauWindow) break;
      }
      final (updated, hint) = _progress(exercise, past, incrementKg);
      exercises.add(updated);
      hints[exercise.id] = hint;
    }
    return ProgressionPlan(day.copyWith(exercises: exercises), hints);
  }

  static (Exercise, ProgressionHint) _progress(Exercise exercise, List<List<WorkoutSet>> past, double incrementKg) {
    final working = exercise.sets.where((s) => !s.isWarmup).toList();
    if (past.isEmpty || working.isEmpty) return (exercise, const ProgressionHint(ProgressionKind.firstTime));

    final last = past.first;
    final lastWeight = last.map((s) => s.actualWeightKg).reduce((a, b) => a > b ? a : b);
    final baseReps = working.first.targetReps;
    final hitAll = last.length >= working.length && last.every((s) => s.actualReps >= s.targetReps);

    if (lastWeight <= 0) {
      // Bodyweight: progress reps instead of load.
      final lastReps = last.map((s) => s.actualReps).reduce((a, b) => a < b ? a : b);
      final reps = hitAll ? lastReps + 1 : lastReps.clamp(1, 999);
      return (
        _withTargets(exercise, 0, reps),
        hitAll
            ? const ProgressionHint(ProgressionKind.increase, deltaReps: 1)
            : const ProgressionHint(ProgressionKind.repeat),
      );
    }

    if (hitAll) {
      return (
        _withTargets(exercise, lastWeight + incrementKg, baseReps),
        ProgressionHint(ProgressionKind.increase, deltaKg: incrementKg),
      );
    }

    if (past.length >= _plateauWindow && _best1rm(past.first) <= _best1rm(past.last)) {
      final step = incrementKg > 0 ? incrementKg : 2.5;
      final deload = ((lastWeight * _deloadFactor) / step).round() * step;
      return (
        _withTargets(exercise, deload, baseReps),
        ProgressionHint(ProgressionKind.deload, deltaKg: deload - lastWeight),
      );
    }

    return (_withTargets(exercise, lastWeight, baseReps), const ProgressionHint(ProgressionKind.repeat));
  }

  static Exercise _withTargets(Exercise exercise, double weightKg, int reps) {
    return exercise.copyWith(
      sets: [
        for (final s in exercise.sets)
          s.isWarmup ? s : s.copyWith(targetWeightKg: weightKg, targetReps: reps),
      ],
    );
  }

  /// Epley estimate of the best set.
  static double _best1rm(List<WorkoutSet> sets) =>
      sets.map((s) => s.actualWeightKg * (1 + s.actualReps / 30)).reduce((a, b) => a > b ? a : b);
}
