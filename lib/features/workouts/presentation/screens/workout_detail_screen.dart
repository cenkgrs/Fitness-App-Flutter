import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/muscle_group_visuals.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/utils/weight_formatter.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../controllers/workout_providers.dart';
import '../workout_names.dart';
import '../widgets/workout_picker_sheet.dart';

class WorkoutDetailScreen extends ConsumerWidget {
  final String dayId;
  const WorkoutDetailScreen({super.key, required this.dayId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final programAsync = ref.watch(activeProgramProvider);
    final sessionsAsync = ref.watch(workoutSessionsProvider);
    final formatter = ref.watch(weightFormatterProvider);

    final done = doneThisWeek(sessionsAsync.valueOrNull ?? const [], dayId, DateTime.now());

    return Scaffold(
      appBar: AppBar(),
      body: programAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
        error: (e, st) => Center(child: Text(l10n.genericError(e.toString()))),
        data: (program) {
          final programDay = program?.days.firstWhere((d) => d.id == dayId, orElse: () => program.days.first);
          if (programDay == null) return Center(child: Text(l10n.workoutDetailNotFound));
          // Show today's progressed targets once they're computed.
          final day = ref.watch(progressionPlanProvider(dayId)).valueOrNull?.day ?? programDay;

          final sessions = sessionsAsync.valueOrNull ?? [];
          final restSeconds = ref.watch(settingsControllerProvider).defaultRestTime.inSeconds;
          final muscles = day.exercises.map((e) => e.muscleGroup).toSet();

          return ListView(
            padding: const EdgeInsets.fromLTRB(AppSpacing.screenMargin, 0, AppSpacing.screenMargin, AppSpacing.xxl),
            children: [
              _WorkoutHeader(
                title: workoutDayName(l10n, day.name),
                summary: l10n.homeWorkoutSummary(day.estimatedDuration.inMinutes, day.exercises.length),
                muscles: muscles,
              ),
              const SizedBox(height: AppSpacing.lg),
              AppCard(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.xs),
                child: Column(
                  children: [
                    for (var i = 0; i < day.exercises.length; i++) ...[
                      if (i > 0) const Divider(),
                      _ExerciseLine(
                        index: i,
                        exercise: day.exercises[i],
                        previousBest: _previousBest(l10n, sessions, day.exercises[i].id, formatter),
                        restSeconds: restSeconds,
                        formatter: formatter,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: programAsync.valueOrNull == null
          ? null
          : SafeArea(
              minimum: const EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.sm,
                AppSpacing.screenMargin,
                AppSpacing.md,
              ),
              child: done == null
                  ? PrimaryButton(
                      label: l10n.workoutDetailStartButton,
                      icon: AppIcons.playFill,
                      onPressed: () => context.push('/workout/active/$dayId'),
                    )
                  : _DoneActions(session: done, dayId: dayId),
            ),
    );
  }

  String? _previousBest(
    AppLocalizations l10n,
    List<WorkoutSession> sessions,
    String exerciseId,
    WeightFormatter formatter,
  ) {
    for (final session in sessions) {
      final matches = session.sets.where((s) => s.isCompleted && s.exerciseId == exerciseId);
      if (matches.isNotEmpty) {
        final best = matches.reduce((a, b) => a.actualWeightKg >= b.actualWeightKg ? a : b);
        return setText(l10n, formatter, best);
      }
    }
    return null;
  }
}

/// In place of the start button once the day is done this week: what
/// happened comes first, doing it again is still possible.
class _DoneActions extends StatelessWidget {
  final WorkoutSession session;
  final String dayId;
  const _DoneActions({required this.session, required this.dayId});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(AppIcons.checkCircleFill, size: 18, color: AppColors.olive),
            const SizedBox(width: 6),
            Text(workoutDoneLabel(l10n, session, DateTime.now()), style: AppTypography.headingSm),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        PrimaryButton(
          label: l10n.workoutSeeResult,
          onPressed: () => context.push('/workout/summary/${session.id}?review=1'),
        ),
        TextButton(
          onPressed: () => context.push('/workout/active/$dayId'),
          child: Text(l10n.workoutDoAgain),
        ),
      ],
    );
  }
}

class _WorkoutHeader extends StatelessWidget {
  final String title;
  final String summary;
  final Set<MuscleGroup> muscles;

  const _WorkoutHeader({required this.title, required this.summary, required this.muscles});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.lg + 8),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.primaryDark],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTypography.displayMd.copyWith(color: AppColors.onPrimary)),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Icon(AppIcons.timer, size: 18, color: AppColors.onPrimary.withValues(alpha: 0.75)),
              const SizedBox(width: AppSpacing.xs),
              Flexible(
                child: Text(
                  summary,
                  style: AppTypography.bodyLg.copyWith(color: AppColors.onPrimary.withValues(alpha: 0.75)),
                ),
              ),
            ],
          ),
          if (muscles.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.lg),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (final group in muscles)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 6),
                    decoration: BoxDecoration(
                      color: muscleGroupColor(group),
                      borderRadius: BorderRadius.circular(AppRadius.full),
                    ),
                    child: Text(
                      muscleGroupLabel(l10n, group),
                      style: AppTypography.caption.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ExerciseLine extends StatelessWidget {
  final int index;
  final Exercise exercise;
  final String? previousBest;
  final int restSeconds;
  final WeightFormatter formatter;

  const _ExerciseLine({
    required this.index,
    required this.exercise,
    required this.previousBest,
    required this.restSeconds,
    required this.formatter,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final working = exercise.sets.where((s) => !s.isWarmup).toList();
    final reps = working.isNotEmpty ? working.first.targetReps : 0;
    final weight = working.isNotEmpty ? working.first.targetWeightKg : 0.0;
    final accent = muscleGroupColor(exercise.muscleGroup);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: accent.withValues(alpha: 0.14), shape: BoxShape.circle),
            child: Text('${index + 1}', style: AppTypography.headingSm.copyWith(color: accent, fontSize: 14)),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(exerciseName(l10n, exercise.name), style: AppTypography.bodyLg),
                const SizedBox(height: 2),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: muscleGroupLabel(l10n, exercise.muscleGroup),
                        style: TextStyle(color: accent, fontWeight: FontWeight.w700),
                      ),
                      TextSpan(text: ' · ${l10n.workoutDetailRest(restSeconds)}'),
                    ],
                  ),
                  style: AppTypography.caption,
                ),
                if (previousBest != null)
                  Text(l10n.activeWorkoutLastTime(previousBest!), style: AppTypography.caption),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.surface2,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Text(l10n.exerciseCardSetsReps(working.length, reps), style: AppTypography.headingSm),
              ),
              if (weight > 0) ...[
                const SizedBox(height: 4),
                Text(formatter.format(weight), style: AppTypography.caption),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
