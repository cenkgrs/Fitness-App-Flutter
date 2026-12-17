import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/features/progress/domain/training_adherence.dart';
import 'package:repwise/shared/models/models.dart';

WorkoutSet _set(String id, MuscleGroup group, {double kg = 50, int reps = 10}) => WorkoutSet(
      id: '$id-$kg-$reps',
      exerciseId: id,
      exerciseName: id,
      muscleGroup: group,
      setNumber: 1,
      targetWeightKg: kg,
      targetReps: reps,
      actualWeightKg: kg,
      actualReps: reps,
      isCompleted: true,
    );

WorkoutSession _session(List<WorkoutSet> sets, {List<PlannedExercise>? planned, DateTime? at}) => WorkoutSession(
      id: 's',
      userId: 'u',
      workoutDayId: 'd',
      workoutDayName: 'Push',
      status: WorkoutSessionStatus.completed,
      startedAt: at ?? DateTime(2026, 12, 15, 18),
      sets: sets,
      planned: planned,
    );

const _bench = PlannedExercise(id: 'bench', name: 'bench', muscleGroup: MuscleGroup.chest, sets: 3);
const _curl = PlannedExercise(id: 'curl', name: 'curl', muscleGroup: MuscleGroup.biceps, sets: 2);

void main() {
  group('workout report', () {
    test('counts done, short and skipped exercises', () {
      final r = reportFor(_session(
        [_set('bench', MuscleGroup.chest), _set('bench', MuscleGroup.chest)],
        planned: const [_bench, _curl],
      ));
      expect(r.plannedSets, 5);
      expect(r.planSetsDone, 2);
      expect(r.exercises.single.missingSets, 1);
      expect(r.skipped, const [_curl]);
      expect(r.exercises.single.volumeKg, 1000);
    });

    test('a stand-in for the same muscle keeps the plan, another muscle does not', () {
      final r = reportFor(_session([
        for (var i = 0; i < 3; i++) _set('dumbbell press', MuscleGroup.chest),
        for (var i = 0; i < 4; i++) _set('squat', MuscleGroup.legs),
      ], planned: const [
        _bench,
        _curl,
      ]));
      expect(r.planSetsDone, 3);
      expect([for (final e in r.exercises) e.isStandIn], [true, false]);
      expect(r.skipped, const [_curl], reason: 'the bench was covered');
    });

    test('extra sets never take it past the plan', () {
      final r =
          reportFor(_session([for (var i = 0; i < 6; i++) _set('bench', MuscleGroup.chest)], planned: const [_bench]));
      expect(r.progress, 1);
    });

    test('free workouts and old ones without a plan have no score', () {
      final sets = [_set('bench', MuscleGroup.chest)];
      expect(reportFor(_session(sets, planned: const [])).progress, isNull);
      expect(reportFor(_session(sets)).progress, isNull);
    });
  });

  group('month adherence', () {
    // December 2026: the 1st is a Tuesday. Training Mon/Wed/Fri.
    MonthAdherence month(List<int> trained, {int today = 17, DateTime? since}) => monthAdherence(
          month: DateTime(2026, 12),
          trainingWeekdays: const {1, 3, 5},
          workoutDays: [for (final d in trained) DateTime(2026, 12, d, 19)],
          since: since ?? DateTime(2026, 11),
          today: DateTime(2026, 12, today, 12),
        );

    test('a Monday workout done on Tuesday is not missed', () {
      final m = month([2, 4, 8, 9, 11, 14, 16]); // 7th moved to the 8th
      expect(m.missed, isEmpty);
      expect((m.keptDays, m.plannedDays), (7, 7));
    });

    test('missed days count, today does not until it is over', () {
      final m = month([2, 4, 7], today: 9); // the 9th is a training day
      expect(m.missed, isEmpty);
      expect(m.plannedDays, 3);
      final later = month([2, 4, 7], today: 12);
      expect(later.missed, {DateTime(2026, 12, 9), DateTime(2026, 12, 11)});
      expect((later.keptDays, later.plannedDays), (3, 5));
    });

    test('an extra workout does not make up for another week', () {
      final m = month([2, 4, 5, 9, 11], today: 13); // 5th is extra, 7th missed
      expect(m.missed, {DateTime(2026, 12, 7)});
    });

    test('days before the program started are not judged', () {
      final m = month([], since: DateTime(2026, 12, 14, 9), today: 17);
      expect(m.missed, {DateTime(2026, 12, 14), DateTime(2026, 12, 16)});
      expect(month([], since: DateTime(2027)).progress, isNull);
    });
  });

  test('weekly volume groups by Monday weeks, current week last', () {
    final weeks = weeklyVolume([
      _session([_set('a', MuscleGroup.chest)], at: DateTime(2026, 12, 14, 8)),
      _session([_set('a', MuscleGroup.chest)], at: DateTime(2026, 12, 13, 22)),
    ], DateTime(2026, 12, 17), weeks: 2);
    expect(weeks, [(DateTime(2026, 12, 7), 500.0), (DateTime(2026, 12, 14), 500.0)]);
  });
}
