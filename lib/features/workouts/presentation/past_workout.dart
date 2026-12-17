import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/models/models.dart';
import '../../auth/presentation/controllers/auth_controller.dart';
import 'controllers/workout_providers.dart';
import 'widgets/workout_picker_sheet.dart';
import 'workout_names.dart';

/// [day] as a finished workout on [date], every planned set done as
/// written: for training the user did without the app open.
WorkoutSession pastSession(WorkoutDay day, DateTime date, {required String userId}) {
  const uuid = Uuid();
  final start = DateTime(date.year, date.month, date.day, 18);
  final end = start.add(day.estimatedDuration);
  return WorkoutSession(
    id: uuid.v4(),
    userId: userId,
    workoutDayId: day.id,
    workoutDayName: day.name,
    status: WorkoutSessionStatus.completed,
    startedAt: start,
    completedAt: end,
    sets: [
      for (final e in day.exercises)
        for (final (i, s) in e.sets.indexed)
          WorkoutSet(
            id: uuid.v4(),
            exerciseId: e.id,
            exerciseName: e.name,
            muscleGroup: e.muscleGroup,
            setNumber: i + 1,
            targetWeightKg: s.targetWeightKg,
            targetReps: s.targetReps,
            actualWeightKg: s.targetWeightKg,
            actualReps: s.targetReps,
            isCompleted: true,
            completedAt: end,
          ),
    ],
    planned: [
      for (final e in day.exercises)
        PlannedExercise(id: e.id, name: e.name, muscleGroup: e.muscleGroup, sets: e.sets.length),
    ],
  );
}

/// Asks which program day was done on [date] and adds it to the history.
Future<void> logPastWorkout(BuildContext context, WidgetRef ref, DateTime date) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final day = await showWorkoutPicker(context, ref, title: l10n.pastWorkoutTitle);
  if (day == null || !context.mounted) return;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(workoutDayName(l10n, day.name)),
      content: Text(l10n.pastWorkoutConfirm),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.commonCancel)),
        TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.commonAdd)),
      ],
    ),
  );
  if (confirmed != true) return;
  try {
    final userId = (await ref.read(authStateProvider.future))?.id ?? 'local';
    await ref.read(workoutRepositoryProvider).saveSession(pastSession(day, date, userId: userId));
    ref.invalidate(workoutSessionsProvider);
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.mealPlanSaveFailed)));
  }
}
