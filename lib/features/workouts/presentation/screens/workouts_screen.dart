import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/workout_providers.dart';
import '../../../../shared/utils/text_case.dart';
import '../program_actions.dart';
import '../workout_names.dart';
import '../../../../core/theme/app_icons.dart';

class WorkoutsScreen extends ConsumerWidget {
  const WorkoutsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final programAsync = ref.watch(activeProgramProvider);
    final sessionsAsync = ref.watch(workoutSessionsProvider);
    final busy = ref.watch(programLibraryControllerProvider).isLoading;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.workoutsScreenTitle),
        actions: [
          IconButton(
            icon: const Icon(AppIcons.listBullets),
            tooltip: l10n.programsTitle,
            onPressed: () => context.push('/workouts/programs'),
          ),
          IconButton(
            icon: const Icon(AppIcons.sparkle),
            tooltip: l10n.workoutsAiUpdateTooltip,
            onPressed: busy ? null : () => createProgramWithAi(context, ref),
          ),
        ],
      ),
      body: programAsync.when(
        loading: () => ListView(
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          children: List.generate(
              7,
              (_) => const Padding(
                    padding: EdgeInsets.only(bottom: AppSpacing.md),
                    child: LoadingShimmer(height: 76),
                  )),
        ),
        error: (e, st) => Center(child: Text(l10n.workoutsFailedToLoad(e.toString()))),
        data: (program) {
          if (program == null) {
            return EmptyState(
              icon: AppIcons.barbell,
              title: l10n.homeNoWorkoutPlanned,
              message: l10n.workoutsOnboardingCta,
              ctaLabel: l10n.workoutsCreateMyPlan,
              onCta: () => context.go('/onboarding'),
            );
          }
          // Ticks only for this week's sessions (weeks start on Monday).
          final now = DateTime.now();
          final weekStart = DateTime(now.year, now.month, now.day).subtract(Duration(days: now.weekday - 1));
          final completedDayIds = sessionsAsync.valueOrNull
                  ?.where((s) => s.isCompleted && !s.startedAt.isBefore(weekStart))
                  .map((s) => s.workoutDayId)
                  .toSet() ??
              {};
          final todayWeekday = DateTime.now().weekday;

          final lang = Localizations.localeOf(context).languageCode;
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenMargin,
              0,
              AppSpacing.screenMargin,
              AppSpacing.xxl,
            ),
            itemCount: program.days.length + 1,
            separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.lg),
            itemBuilder: (context, i) {
              if (i == 0) {
                return Row(
                  children: [
                    Expanded(
                      child: Text(workoutProgramName(l10n, program.name), style: AppTypography.headingSm),
                    ),
                    TextButton.icon(
                      onPressed: () => context.push('/workouts/programs/${program.id}/edit'),
                      icon: const Icon(AppIcons.pencilSimple, size: 18),
                      label: Text(l10n.programsEdit),
                    ),
                  ],
                );
              }
              final index = i - 1;
              final day = program.days[index];
              final isToday = day.dayOfWeek == todayWeekday;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: Text(
                      upperForLocale(weekdayName(l10n, day.dayOfWeek), lang),
                      style: AppTypography.overline.copyWith(
                        color: isToday ? AppColors.primary : AppColors.textTertiary,
                      ),
                    ),
                  ),
                  WorkoutCard(
                    day: day,
                    isCompleted: completedDayIds.contains(day.id),
                    isToday: isToday && !day.isRestDay,
                    onTap: day.isRestDay ? null : () => context.push('/workouts/day/${day.id}'),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
