import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/models/models.dart';
import '../../../progress/domain/training_adherence.dart' show sessionDay;
import '../controllers/workout_providers.dart';
import '../workout_names.dart';
import 'exercise_sheets.dart';

enum WorkoutDayStatus { missed, open, done }

/// Where each training day of [program] stands in the week of [now]: done,
/// missed (its weekday has passed without it) or still open. Missed days
/// come first, then the rest in program order.
List<(WorkoutDay, WorkoutDayStatus)> workoutDaysThisWeek(
  WorkoutProgram program,
  List<WorkoutSession> sessions,
  DateTime now,
) {
  final monday = DateTime(now.year, now.month, now.day - (now.weekday - 1));
  final doneIds = {
    for (final s in sessions)
      if (s.isCompleted && !sessionDay(s).isBefore(monday)) s.workoutDayId,
  };
  final days = [
    for (final d in program.days)
      if (!d.isRestDay && d.exercises.isNotEmpty)
        (
          d,
          doneIds.contains(d.id)
              ? WorkoutDayStatus.done
              : d.dayOfWeek < now.weekday
                  ? WorkoutDayStatus.missed
                  : WorkoutDayStatus.open,
        ),
  ];
  return [
    ...days.where((d) => d.$2 == WorkoutDayStatus.missed),
    ...days.where((d) => d.$2 != WorkoutDayStatus.missed),
  ];
}

/// The latest time the program day [dayId] was finished this week, if any.
WorkoutSession? doneThisWeek(List<WorkoutSession> sessions, String dayId, DateTime now) {
  final monday = DateTime(now.year, now.month, now.day - (now.weekday - 1));
  final done = [
    for (final s in sessions)
      if (s.isCompleted && s.workoutDayId == dayId && !sessionDay(s).isBefore(monday)) s,
  ]..sort((a, b) => b.startedAt.compareTo(a.startedAt));
  return done.firstOrNull;
}

/// "Done today", or the weekday it was done on.
String workoutDoneLabel(AppLocalizations l10n, WorkoutSession session, DateTime now) =>
    sessionDay(session) == DateTime(now.year, now.month, now.day)
        ? l10n.workoutDoneToday
        : l10n.workoutDoneOn(weekdayName(l10n, sessionDay(session).weekday));

/// Lets the user do any program day today, or a free workout, and starts it.
Future<void> startOtherWorkout(BuildContext context, WidgetRef ref) async {
  final day = await showWorkoutPicker(context, ref, allowFree: true);
  if (day == null || !context.mounted) return;
  if (day.id == freeWorkoutDayId) ref.read(freeWorkoutProvider.notifier).state = day;
  context.push('/workout/active/${day.id}');
}

/// Picks one of the active program's training days; with [allowFree], also
/// a free workout starting from any exercise.
Future<WorkoutDay?> showWorkoutPicker(
  BuildContext context,
  WidgetRef ref, {
  String? title,
  bool allowFree = false,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final program = await ref.read(activeProgramProvider.future).catchError((_) => null);
  final sessions = await ref.read(workoutSessionsProvider.future).catchError((_) => const <WorkoutSession>[]);
  if (!context.mounted) return null;
  final days = program == null
      ? const <(WorkoutDay, WorkoutDayStatus)>[]
      : workoutDaysThisWeek(program, sessions, DateTime.now());

  final picked = await showModalBottomSheet<Object>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.surface1,
    builder: (sheetContext) => SafeArea(
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.sm),
            child: Text(title ?? l10n.workoutPickerTitle, style: AppTypography.headingMd),
          ),
          for (final (day, status) in days)
            ListTile(
              title: Text(workoutDayName(l10n, day.name), style: AppTypography.bodyLg),
              subtitle: Text(
                '${weekdayName(l10n, day.dayOfWeek)} · '
                '${l10n.homeWorkoutSummary(day.estimatedDuration.inMinutes, day.exercises.length)}',
                style: AppTypography.caption,
              ),
              trailing: switch (status) {
                WorkoutDayStatus.missed => _Tag(l10n.workoutPickerMissed, AppColors.terracotta),
                WorkoutDayStatus.done => _Tag(l10n.workoutPickerDone, AppColors.olive),
                WorkoutDayStatus.open => const Icon(AppIcons.caretRight, color: AppColors.textTertiary),
              },
              onTap: () => Navigator.pop(sheetContext, day),
            ),
          if (allowFree)
            ListTile(
              leading: const Icon(AppIcons.plus, color: AppColors.primary),
              title: Text(l10n.workoutPickerFree, style: AppTypography.bodyLg),
              subtitle: Text(l10n.workoutPickerFreeHint, style: AppTypography.caption),
              onTap: () => Navigator.pop(sheetContext, freeWorkoutDayId),
            ),
        ],
      ),
    ),
  );
  if (picked is WorkoutDay) return picked;
  if (picked == null || !context.mounted) return null;

  final first = await showExercisePicker(context, taken: const {}, title: l10n.workoutPickerFirstExercise);
  if (first == null) return null;
  return WorkoutDay(
    id: freeWorkoutDayId,
    name: l10n.workoutPickerFree,
    dayOfWeek: DateTime.now().weekday,
    exercises: [first],
    estimatedDuration: const Duration(minutes: 45),
  );
}

class _Tag extends StatelessWidget {
  final String label;
  final Color color;
  const _Tag(this.label, this.color);

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 3),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        child: Text(label, style: AppTypography.caption.copyWith(color: color, fontWeight: FontWeight.w700)),
      );
}
