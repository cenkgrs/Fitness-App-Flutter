import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/muscle_group_visuals.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/utils/text_case.dart';
import '../../../../shared/utils/weight_formatter.dart';
import '../../../nutrition/presentation/controllers/meal_plan_providers.dart';
import '../../../nutrition/presentation/controllers/nutrition_providers.dart';
import '../../../nutrition/presentation/meal_type_visuals.dart';
import '../../../nutrition/presentation/widgets/edit_entry_sheet.dart';
import '../../../nutrition/presentation/widgets/meal_plan_card.dart';
import '../../../nutrition/presentation/widgets/nutrition_summary_card.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../../../workouts/presentation/controllers/workout_providers.dart';
import '../../../workouts/presentation/past_workout.dart';
import '../../../workouts/presentation/widgets/workout_picker_sheet.dart';
import '../../../workouts/presentation/workout_names.dart';
import '../../domain/training_adherence.dart';
import '../controllers/consistency_providers.dart';
import '../controllers/progress_providers.dart';

/// One day looked back on: the workouts done, set by set against the
/// program, and what was eaten against the meal plan.
class DayDetailScreen extends StatefulWidget {
  final DateTime date;
  const DayDetailScreen({super.key, required this.date});

  @override
  State<DayDetailScreen> createState() => _DayDetailScreenState();
}

class _DayDetailScreenState extends State<DayDetailScreen> {
  late DateTime _date = dayOnly(widget.date);

  void _move(int days) => setState(() => _date = DateTime(_date.year, _date.month, _date.day + days));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final isToday = _date == dayOnly(DateTime.now());
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(isToday ? l10n.nutritionToday : DateFormat.MMMEd(locale).format(_date)),
          actions: [
            IconButton(icon: const Icon(AppIcons.caretLeft), onPressed: () => _move(-1)),
            IconButton(icon: const Icon(AppIcons.caretRight), onPressed: isToday ? null : () => _move(1)),
          ],
          bottom: TabBar(
            tabs: [Tab(text: l10n.dayDetailWorkout), Tab(text: l10n.dayDetailNutrition)],
          ),
        ),
        body: TabBarView(
          children: [
            _WorkoutTab(key: ValueKey('w$_date'), date: _date, isToday: isToday),
            _NutritionTab(key: ValueKey('n$_date'), date: _date),
          ],
        ),
      ),
    );
  }
}

const _tabPadding = EdgeInsets.fromLTRB(
  AppSpacing.screenMargin,
  AppSpacing.lg,
  AppSpacing.screenMargin,
  AppSpacing.xxl,
);

class _WorkoutTab extends ConsumerWidget {
  final DateTime date;
  final bool isToday;
  const _WorkoutTab({super.key, required this.date, required this.isToday});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return ref.watch(dayWorkoutsProvider(date)).when(
          loading: () => ListView(padding: _tabPadding, children: const [LoadingShimmer(height: 180)]),
          error: (e, _) => Center(child: Text(l10n.genericError('$e'))),
          data: (reports) => ListView(
            padding: _tabPadding,
            children: [
              if (reports.isEmpty)
                _NoWorkout(date: date, isToday: isToday)
              else
                for (final report in reports) ...[
                  _WorkoutReportView(report: report),
                  const SizedBox(height: AppSpacing.xl),
                ],
            ],
          ),
        );
  }
}

class _NoWorkout extends ConsumerWidget {
  final DateTime date;
  final bool isToday;
  const _NoWorkout({required this.date, required this.isToday});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final program = ref.watch(activeProgramProvider).valueOrNull;
    final planned =
        program?.days.where((d) => d.dayOfWeek == date.weekday && !d.isRestDay && d.exercises.isNotEmpty).firstOrNull;
    final missed =
        ref.watch(monthAdherenceProvider(DateTime(date.year, date.month))).valueOrNull?.missed.contains(date) ?? false;
    final message = planned != null && (missed || isToday)
        ? l10n.dayDetailPlanned(workoutDayName(l10n, planned.name))
        : l10n.dayDetailRest;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                planned == null ? AppIcons.moon : AppIcons.barbell,
                color: missed ? AppColors.terracotta : AppColors.textSecondary,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.dayDetailNoWorkout, style: AppTypography.headingSm),
                    Text(message, style: AppTypography.bodyMd),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          if (isToday)
            PrimaryButton(
              label: l10n.homeStartWorkout,
              icon: AppIcons.playFill,
              onPressed: () => startOtherWorkout(context, ref),
            )
          else
            SecondaryButton(
              label: l10n.pastWorkoutAdd,
              icon: AppIcons.plus,
              onPressed: () => logPastWorkout(context, ref, date),
            ),
        ],
      ),
    );
  }
}

class _WorkoutReportView extends ConsumerWidget {
  final WorkoutReport report;
  const _WorkoutReportView({required this.report});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final formatter = ref.watch(weightFormatterProvider);
    final names = ref.watch(exerciseNameByIdProvider).valueOrNull ?? const <String, String>{};
    final prs = report.session.personalRecordSetIds.toSet();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _WorkoutHero(report: report, formatter: formatter),
        const SizedBox(height: AppSpacing.lg),
        Text(upperForLocale(l10n.activeWorkoutExercisesHeader, lang), style: AppTypography.overline),
        const SizedBox(height: AppSpacing.sm),
        for (final (i, e) in report.exercises.indexed) ...[
          _ExerciseCard(
            index: i,
            report: e,
            name: exerciseName(l10n, e.name ?? names[e.id] ?? '—'),
            formatter: formatter,
            personalRecords: prs,
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        if (report.skipped.isNotEmpty)
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.dayDetailSkipped,
                  style: AppTypography.bodyMd.copyWith(color: AppColors.terracotta, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: AppSpacing.xs),
                for (final p in report.skipped)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(
                      children: [
                        Expanded(child: Text(exerciseName(l10n, p.name), style: AppTypography.bodyMd)),
                        Text(l10n.dayDetailSets(p.sets), style: AppTypography.caption),
                      ],
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _WorkoutHero extends StatelessWidget {
  final WorkoutReport report;
  final WeightFormatter formatter;
  const _WorkoutHero({required this.report, required this.formatter});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final number = NumberFormat.decimalPattern(Localizations.localeOf(context).toString());
    final session = report.session;
    final soft = AppColors.onPrimary.withValues(alpha: 0.75);
    Widget stat(String value, String label) => Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(value, style: AppTypography.headingMd.copyWith(color: AppColors.onPrimary)),
              ),
              Text(label, style: AppTypography.caption.copyWith(color: soft)),
            ],
          ),
        );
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
          Text(
            workoutDayName(l10n, session.workoutDayName),
            style: AppTypography.headingLg.copyWith(color: AppColors.onPrimary),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              stat(
                '${number.format(formatter.fromKg(session.totalVolumeKg).round())} ${formatter.suffix}',
                l10n.dayDetailLifted,
              ),
              const SizedBox(width: AppSpacing.md),
              stat('${session.completedSetCount}', l10n.dayDetailSetsDone),
              const SizedBox(width: AppSpacing.md),
              stat(l10n.dayDetailMinutes(session.duration.inMinutes), l10n.workoutSummaryDuration),
            ],
          ),
          if (report.progress case final progress?) ...[
            const SizedBox(height: AppSpacing.lg),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.full),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: AppColors.onPrimary.withValues(alpha: 0.2),
                valueColor: const AlwaysStoppedAnimation(AppColors.sage),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.dayDetailFollowed((progress * 100).round(), report.planSetsDone, report.plannedSets!),
              style: AppTypography.bodyMd.copyWith(color: AppColors.onPrimary),
            ),
          ],
        ],
      ),
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  final int index;
  final ExerciseReport report;
  final String name;
  final WeightFormatter formatter;
  final Set<String> personalRecords;

  const _ExerciseCard({
    required this.index,
    required this.report,
    required this.name,
    required this.formatter,
    required this.personalRecords,
  });

  String _set(WorkoutSet s) {
    if (s.actualWeightKg <= 0) return '${s.actualReps}';
    return '${formatter.number(s.actualWeightKg)} × ${s.actualReps}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final number = NumberFormat.decimalPattern(Localizations.localeOf(context).toString());
    final accent = muscleGroupColor(report.muscleGroup ?? MuscleGroup.fullBody);
    final (status, statusColor) = report.isStandIn
        ? (l10n.dayDetailStandIn, AppColors.teal)
        : report.isExtra
            ? (l10n.dayDetailNotInPlan, AppColors.slate)
            : report.missingSets > 0
                ? (l10n.dayDetailSetsShort(report.missingSets), AppColors.terracotta)
                : (null, AppColors.olive);
    return AppCard(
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
                Text(name, style: AppTypography.headingSm),
                if (status != null)
                  Text(
                    status,
                    style: AppTypography.caption.copyWith(color: statusColor, fontWeight: FontWeight.w700),
                  ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final s in report.sets)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.surface2,
                          borderRadius: BorderRadius.circular(AppRadius.full),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (personalRecords.contains(s.id)) ...[
                              const Icon(AppIcons.trophyFill, size: 13, color: AppColors.amber),
                              const SizedBox(width: 4),
                            ],
                            Text(_set(s), style: AppTypography.caption.copyWith(color: AppColors.textPrimary)),
                          ],
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          if (report.volumeKg > 0) ...[
            const SizedBox(width: AppSpacing.sm),
            Text(
              '${number.format(formatter.fromKg(report.volumeKg).round())} ${formatter.suffix}',
              style: AppTypography.bodyMd.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w700),
            ),
          ],
        ],
      ),
    );
  }
}

class _NutritionTab extends ConsumerWidget {
  final DateTime date;
  const _NutritionTab({super.key, required this.date});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final log = ref.watch(mealPlanDayProvider(date)).valueOrNull;
    final water = ref.watch(dayWaterProvider(date)).valueOrNull;
    return ref.watch(dayNutritionProvider(date)).when(
          // Keep the page up while a tick reloads it.
          skipLoadingOnReload: true,
          loading: () => ListView(padding: _tabPadding, children: const [LoadingShimmer(height: 150)]),
          error: (e, _) => Center(child: Text(l10n.genericError('$e'))),
          data: (nutrition) {
            final meals = [
              for (final type in MealType.values)
                ...nutrition.meals.where((m) => m.type == type && m.entries.isNotEmpty),
            ];
            return ListView(
              padding: _tabPadding,
              children: [
                NutritionSummaryCard(nutrition: nutrition),
                if (water != null && water > 0) ...[
                  const SizedBox(height: AppSpacing.md),
                  AppCard(
                    child: Row(
                      children: [
                        const Icon(AppIcons.drop, color: AppColors.water, size: 20),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(child: Text(l10n.waterCardTitle, style: AppTypography.headingSm)),
                        Text(l10n.waterCardAmount(water, waterGoalMl), style: AppTypography.bodyMd),
                      ],
                    ),
                  ),
                ],
                if (log != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  AppCard(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(upperForLocale(l10n.mealPlanTitle, lang), style: AppTypography.overline),
                        const SizedBox(height: AppSpacing.sm),
                        MealPlanChecklist(log: log),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                Text(upperForLocale(l10n.dayDetailEaten, lang), style: AppTypography.overline),
                const SizedBox(height: AppSpacing.sm),
                if (meals.isEmpty)
                  Text(l10n.dayDetailNothingLogged, style: AppTypography.bodyMd)
                else
                  for (final meal in meals) ...[
                    _EatenMeal(meal: meal),
                    const SizedBox(height: AppSpacing.sm),
                  ],
                const SizedBox(height: AppSpacing.sm),
                SecondaryButton(
                  label: l10n.mealCardAddFood,
                  icon: AppIcons.plus,
                  onPressed: () {
                    ref.read(selectedNutritionDateProvider.notifier).state = date;
                    context.go('/nutrition');
                  },
                ),
              ],
            );
          },
        );
  }
}

class _EatenMeal extends StatelessWidget {
  final Meal meal;
  const _EatenMeal({required this.meal});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  mealTypeLabel(l10n, meal.type),
                  style: AppTypography.headingSm.copyWith(color: mealTypeColor(meal.type)),
                ),
              ),
              Text(
                l10n.mealPlanMealMacros(meal.totalCalories.round(), meal.totalProteinG.round()),
                style: AppTypography.caption,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          for (final e in meal.entries)
            InkWell(
              onTap: () => showEditEntrySheet(context, meal: meal, entry: e),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Expanded(child: Text(e.name, style: AppTypography.bodyLg)),
                    Text(
                      [
                        if (e.quantityGrams > 0) '${e.quantityGrams.round()} g',
                        '${e.calories.round()} kcal',
                      ].join(' · '),
                      style: AppTypography.caption,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
