import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/features/workouts/presentation/widgets/workout_picker_sheet.dart';
import 'package:repwise/shared/models/models.dart';

void main() {
  WorkoutDay day(String id, int weekday, {bool rest = false}) => WorkoutDay(
        id: id,
        name: id,
        dayOfWeek: weekday,
        isRestDay: rest,
        estimatedDuration: Duration.zero,
        exercises: [
          if (!rest)
            const Exercise(
              id: 'e',
              name: 'e',
              muscleGroup: MuscleGroup.chest,
              equipment: [],
              instructions: '',
              sets: [],
              restDuration: Duration.zero,
            ),
        ],
      );
  WorkoutSession done(String dayId, DateTime at) => WorkoutSession(
        id: '$dayId$at',
        userId: 'u',
        workoutDayId: dayId,
        workoutDayName: dayId,
        status: WorkoutSessionStatus.completed,
        startedAt: at,
        sets: const [],
      );

  test('days missed this week come first; last week does not count', () {
    final program = WorkoutProgram(
      id: 'p',
      userId: 'u',
      name: 'p',
      createdAt: DateTime(2026),
      days: [day('pull', 1), day('push', 2), day('rest', 3, rest: true), day('chest', 4), day('legs', 5)],
    );
    final thursday = DateTime(2026, 12, 17, 18);
    final status = workoutDaysThisWeek(
      program,
      // Monday's pull was done on Tuesday; push only last week.
      [done('pull', DateTime(2026, 12, 15, 19)), done('push', DateTime(2026, 12, 8, 19))],
      thursday,
    );
    expect([
      for (final (d, s) in status) (d.id, s)
    ], [
      ('push', WorkoutDayStatus.missed),
      ('pull', WorkoutDayStatus.done),
      ('chest', WorkoutDayStatus.open),
      ('legs', WorkoutDayStatus.open),
    ]);
  });

  test('a day counts as done only for this week, latest first', () {
    final thursday = DateTime(2026, 12, 17, 20);
    final sessions = [
      done('a', DateTime(2026, 12, 14, 18)),
      done('a', DateTime(2026, 12, 17, 19)),
      done('b', DateTime(2026, 12, 13, 18)),
    ];
    expect(doneThisWeek(sessions, 'a', thursday)!.startedAt.day, 17);
    expect(doneThisWeek(sessions, 'b', thursday), isNull);
  });
}
