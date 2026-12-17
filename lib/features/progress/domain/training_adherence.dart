import 'dart:math';
import '../../../shared/models/models.dart';

DateTime dayOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// The day a session belongs to: the one it started on. Sessions read back
/// from the server carry local wall-clock time marked as UTC, so compare
/// these dates rather than instants.
DateTime sessionDay(WorkoutSession s) => dayOnly(s.startedAt);

/// How one exercise of a finished workout went.
class ExerciseReport {
  final String id;
  final String? name;
  final MuscleGroup? muscleGroup;
  final List<WorkoutSet> sets;

  /// Sets the program asked for; 0 for one that wasn't in the program (a
  /// swap or an extra), null when the plan isn't known.
  final int? plannedSets;

  /// Not in the program, but done in place of something for the same muscle
  /// that was.
  final bool isStandIn;

  const ExerciseReport({
    required this.id,
    required this.name,
    required this.muscleGroup,
    required this.sets,
    required this.plannedSets,
    this.isStandIn = false,
  });

  double get volumeKg => sets.fold(0, (sum, s) => sum + s.volumeKg);
  bool get isExtra => plannedSets == 0;
  int get missingSets => max(0, (plannedSets ?? 0) - sets.length);
}

/// A finished workout next to what the program asked for.
class WorkoutReport {
  final WorkoutSession session;
  final List<ExerciseReport> exercises;

  /// Planned exercises with no sets done and nothing done in their place.
  final List<PlannedExercise> skipped;

  /// Null when there was no plan to follow (free or older workouts).
  final int? plannedSets;

  /// Planned sets done. Sets of a stand-in exercise count for missed ones
  /// of the same muscle: swapping the bench for dumbbells is still the plan.
  final int planSetsDone;

  const WorkoutReport({
    required this.session,
    required this.exercises,
    required this.skipped,
    required this.plannedSets,
    required this.planSetsDone,
  });

  double? get progress => plannedSets == null ? null : planSetsDone / plannedSets!;
}

/// Reads [session] against the plan saved with it, or against [programDay]
/// for sessions from before plans were saved.
WorkoutReport reportFor(WorkoutSession session, {WorkoutDay? programDay}) {
  final planned = session.planned ??
      (programDay == null
          ? null
          : [
              for (final e in programDay.exercises)
                PlannedExercise(id: e.id, name: e.name, muscleGroup: e.muscleGroup, sets: e.sets.length),
            ]);
  final plan = planned == null || planned.isEmpty ? null : {for (final p in planned) p.id: p};

  final byExercise = <String, List<WorkoutSet>>{};
  for (final s in session.sets.where((s) => s.isCompleted)) {
    byExercise.putIfAbsent(s.exerciseId, () => []).add(s);
  }
  final exercises = [
    for (final MapEntry(key: id, value: sets) in byExercise.entries)
      ExerciseReport(
        id: id,
        name: sets.first.exerciseName ?? plan?[id]?.name,
        muscleGroup: sets.first.muscleGroup ?? plan?[id]?.muscleGroup,
        sets: sets,
        plannedSets: plan == null ? null : (plan[id]?.sets ?? 0),
      ),
  ];
  if (plan == null) {
    return WorkoutReport(
      session: session,
      exercises: exercises,
      skipped: const [],
      plannedSets: null,
      planSetsDone: 0,
    );
  }

  final missing = <MuscleGroup, int>{};
  var done = 0;
  for (final p in plan.values) {
    final sets = byExercise[p.id]?.length ?? 0;
    done += min(sets, p.sets);
    if (sets < p.sets) missing[p.muscleGroup] = (missing[p.muscleGroup] ?? 0) + p.sets - sets;
  }
  for (final (i, e) in exercises.indexed) {
    if (!e.isExtra) continue;
    final covers = min(missing[e.muscleGroup] ?? 0, e.sets.length);
    if (covers == 0) continue;
    done += covers;
    missing[e.muscleGroup!] = missing[e.muscleGroup]! - covers;
    exercises[i] = ExerciseReport(
      id: e.id,
      name: e.name,
      muscleGroup: e.muscleGroup,
      sets: e.sets,
      plannedSets: 0,
      isStandIn: true,
    );
  }
  return WorkoutReport(
    session: session,
    exercises: exercises,
    skipped: [
      for (final p in plan.values)
        if (!byExercise.containsKey(p.id) && (missing[p.muscleGroup] ?? 0) > 0) p,
    ],
    plannedSets: plan.values.fold(0, (sum, p) => sum! + p.sets),
    planSetsDone: done,
  );
}

/// How a month of training compares with the program.
class MonthAdherence {
  /// Days with a finished workout.
  final Set<DateTime> trained;

  /// Planned days that went by without the workout being done, then or on
  /// another day of the same week.
  final Set<DateTime> missed;
  final int plannedDays;
  final int keptDays;

  const MonthAdherence({
    required this.trained,
    required this.missed,
    required this.plannedDays,
    required this.keptDays,
  });

  /// Null when nothing was planned yet.
  double? get progress => plannedDays == 0 ? null : keptDays / plannedDays;
}

/// Adherence over [month], week by week, so a Monday workout done on
/// Tuesday counts as kept. Days before [since] (no program yet) and after
/// [today] aren't judged; today only counts once trained.
MonthAdherence monthAdherence({
  required DateTime month,
  required Set<int> trainingWeekdays,
  required Iterable<DateTime> workoutDays,
  required DateTime? since,
  required DateTime today,
}) {
  final first = DateTime(month.year, month.month);
  final last = DateTime(month.year, month.month + 1, 0);
  final now = dayOnly(today);
  final trained = {
    for (final d in workoutDays)
      if (!dayOnly(d).isBefore(first) && !dayOnly(d).isAfter(last)) dayOnly(d),
  };
  final start = since == null ? null : dayOnly(since);
  final missed = <DateTime>{};
  var planned = 0;

  var weekMissed = <DateTime>[];
  var makeUps = 0;
  void closeWeek() {
    missed.addAll(weekMissed.skip(makeUps));
    weekMissed = [];
    makeUps = 0;
  }

  for (var d = first; !d.isAfter(last) && !d.isAfter(now); d = DateTime(d.year, d.month, d.day + 1)) {
    if (d.weekday == DateTime.monday) closeWeek();
    final isPlanned = start != null && !d.isBefore(start) && trainingWeekdays.contains(d.weekday);
    final isTrained = trained.contains(d);
    if (isPlanned && (isTrained || d != now)) planned++;
    if (isPlanned && !isTrained && d != now) weekMissed.add(d);
    if (!isPlanned && isTrained) makeUps++;
  }
  closeWeek();
  return MonthAdherence(
    trained: trained,
    missed: missed,
    plannedDays: planned,
    keptDays: planned - missed.length,
  );
}

/// Weight lifted (kg) in each of the last [weeks] weeks, oldest first, the
/// current week last. Weeks start on Monday.
List<(DateTime, double)> weeklyVolume(List<WorkoutSession> sessions, DateTime today, {int weeks = 8}) {
  final monday = DateTime(today.year, today.month, today.day - (today.weekday - 1));
  return [
    for (var i = weeks - 1; i >= 0; i--)
      () {
        final start = DateTime(monday.year, monday.month, monday.day - 7 * i);
        final end = DateTime(start.year, start.month, start.day + 7);
        return (
          start,
          sessions
              .where((s) => s.isCompleted && !sessionDay(s).isBefore(start) && sessionDay(s).isBefore(end))
              .fold(0.0, (sum, s) => sum + s.totalVolumeKg),
        );
      }(),
  ];
}
