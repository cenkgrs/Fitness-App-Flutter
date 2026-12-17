import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/models/models.dart';
import '../../../nutrition/presentation/controllers/meal_plan_providers.dart';
import '../../../nutrition/presentation/widgets/nutrition_summary_card.dart' show ProgressBar;
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../../../workouts/presentation/controllers/workout_providers.dart';
import '../../domain/training_adherence.dart';
import '../controllers/consistency_providers.dart';

/// Where the days of a month went: a calendar of workouts and meals (tap a
/// day for the details), how closely the two plans were kept, and the
/// weight lifted week by week.
class ConsistencyTab extends ConsumerWidget {
  const ConsistencyTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = ref.watch(consistencyMonthProvider);
    final sessions = ref.watch(workoutSessionsProvider);
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenMargin,
        AppSpacing.lg,
        AppSpacing.screenMargin,
        AppSpacing.xxl,
      ),
      children: [
        _CalendarCard(month: month),
        const SizedBox(height: AppSpacing.md),
        _PlanScores(month: month),
        const SizedBox(height: AppSpacing.md),
        if (sessions.valueOrNull case final all?) ...[
          _MonthNumbers(month: month, sessions: all),
          const SizedBox(height: AppSpacing.md),
          _VolumeCard(sessions: all),
        ] else
          const LoadingShimmer(height: 160),
      ],
    );
  }
}

class _CalendarCard extends ConsumerWidget {
  final DateTime month;
  const _CalendarCard({required this.month});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final today = dayOnly(DateTime.now());
    final isCurrent = month.year == today.year && month.month == today.month;
    final training = ref.watch(monthAdherenceProvider(month)).valueOrNull;
    final meals = ref.watch(mealPlanMonthProvider(month)).valueOrNull ?? const {};
    final logged = ref.watch(loggedFoodDaysProvider(month)).valueOrNull ?? const {};
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final leading = month.weekday - 1;
    final rows = ((leading + daysInMonth) / 7).ceil();
    final title = DateFormat.yMMMM(locale).format(month);

    void move(int months) =>
        ref.read(consistencyMonthProvider.notifier).state = DateTime(month.year, month.month + months);

    return AppCard(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.md, AppSpacing.lg),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(icon: const Icon(AppIcons.caretLeft), onPressed: () => move(-1)),
              Expanded(
                child: Text(
                  title[0].toUpperCase() + title.substring(1),
                  textAlign: TextAlign.center,
                  style: AppTypography.headingSm,
                ),
              ),
              IconButton(icon: const Icon(AppIcons.caretRight), onPressed: isCurrent ? null : () => move(1)),
            ],
          ),
          Row(
            children: [
              for (var d = 1; d <= 7; d++)
                Expanded(
                  child: Text(
                    DateFormat.E(locale).format(DateTime(2024, 1, d)).substring(0, 2),
                    textAlign: TextAlign.center,
                    style: AppTypography.caption.copyWith(color: AppColors.textTertiary),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          for (var row = 0; row < rows; row++)
            Row(
              children: [
                for (var col = 0; col < 7; col++)
                  Expanded(
                    child: () {
                      final number = row * 7 + col - leading + 1;
                      if (number < 1 || number > daysInMonth) return const SizedBox(height: 48);
                      final day = DateTime(month.year, month.month, number);
                      return _DayCell(
                        day: day,
                        isToday: day == today,
                        isFuture: day.isAfter(today),
                        trained: training?.trained.contains(day) ?? false,
                        missed: training?.missed.contains(day) ?? false,
                        meals: meals[day]?.progress,
                        foodLogged: logged.contains(day),
                      );
                    }(),
                  ),
              ],
            ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.lg,
            runSpacing: AppSpacing.xs,
            alignment: WrapAlignment.center,
            children: [
              _Legend(color: AppColors.primary, label: l10n.consistencyLegendWorkout),
              _Legend(color: AppColors.terracotta, label: l10n.consistencyLegendMissed, small: true),
              _Legend(color: AppColors.amber, label: l10n.consistencyLegendMeals, ring: true),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(l10n.consistencyTapDay, style: AppTypography.caption.copyWith(color: AppColors.textTertiary)),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  final DateTime day;
  final bool isToday;
  final bool isFuture;
  final bool trained;
  final bool missed;

  /// Share of the meal plan eaten; null without a plan.
  final double? meals;
  final bool foodLogged;

  const _DayCell({
    required this.day,
    required this.isToday,
    required this.isFuture,
    required this.trained,
    required this.missed,
    required this.meals,
    required this.foodLogged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final textColor = trained
        ? AppColors.onPrimary
        : isFuture
            ? AppColors.textTertiary.withValues(alpha: 0.55)
            : AppColors.textPrimary;
    return Semantics(
      button: !isFuture,
      label: [
        DateFormat.MMMMd(locale).format(day),
        if (trained) l10n.consistencyLegendWorkout,
        if (missed) l10n.consistencyLegendMissed,
      ].join(', '),
      excludeSemantics: true,
      child: InkResponse(
        radius: 26,
        onTap: isFuture ? null : () => context.push('/progress/day/${DateFormat('yyyy-MM-dd').format(day)}'),
        child: SizedBox(
          height: 48,
          child: Center(
            child: SizedBox.square(
              dimension: 42,
              child: CustomPaint(
                painter:
                    _MealRing(progress: isFuture ? null : (meals ?? (foodLogged ? 1 : null)), faint: meals == null),
                child: Center(
                  child: Container(
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: trained ? AppColors.primary : null,
                      border: isToday && !trained ? Border.all(color: AppColors.primary, width: 1.5) : null,
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Center(
                          child: Text(
                            '${day.day}',
                            style: AppTypography.bodyMd.copyWith(
                              color: textColor,
                              fontWeight: trained || isToday ? FontWeight.w800 : FontWeight.w600,
                            ),
                          ),
                        ),
                        if (missed)
                          Align(
                            alignment: const Alignment(0, 0.95),
                            child: Container(
                              width: 5,
                              height: 5,
                              decoration: const BoxDecoration(color: AppColors.terracotta, shape: BoxShape.circle),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Amber arc around a day for how much of the meal plan was eaten; with no
/// plan, a faint full ring says food was logged.
class _MealRing extends CustomPainter {
  final double? progress;
  final bool faint;
  const _MealRing({required this.progress, required this.faint});

  @override
  void paint(Canvas canvas, Size size) {
    final value = progress;
    if (value == null) return;
    final rect = (Offset.zero & size).deflate(1.5);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, 2 * math.pi, false, paint..color = AppColors.amber.withValues(alpha: faint ? 0.4 : 0.18));
    if (faint || value <= 0) return;
    canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * value.clamp(0, 1), false, paint..color = AppColors.amber);
  }

  @override
  bool shouldRepaint(_MealRing old) => old.progress != progress || old.faint != faint;
}

class _Legend extends StatelessWidget {
  final Color color;
  final String label;
  final bool ring;
  final bool small;
  const _Legend({required this.color, required this.label, this.ring = false, this.small = false});

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: small ? 6 : 12,
            height: small ? 6 : 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ring ? null : color,
              border: ring ? Border.all(color: color, width: 2.5) : null,
            ),
          ),
          const SizedBox(width: 6),
          Text(label, style: AppTypography.caption),
        ],
      );
}

/// The month's two scores side by side: program and meal plan.
class _PlanScores extends ConsumerWidget {
  final DateTime month;
  const _PlanScores({required this.month});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final training = ref.watch(monthAdherenceProvider(month)).valueOrNull;
    final today = dayOnly(DateTime.now());
    final logs = [
      for (final MapEntry(key: day, value: log)
          in (ref.watch(mealPlanMonthProvider(month)).valueOrNull ?? const <DateTime, MealPlanLog>{}).entries)
        // Today isn't over: it counts once something was ticked.
        if (day != today || log.done > 0) log,
    ];
    final mealsTotal = logs.fold(0, (sum, l) => sum + l.total);
    final mealsDone = logs.fold(0, (sum, l) => sum + l.done);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _Score(
              title: l10n.consistencyProgram,
              color: AppColors.primary,
              progress: training?.progress,
              detail: training?.progress == null
                  ? l10n.consistencyNoProgram
                  : l10n.consistencyProgramDetail(training!.keptDays, training.plannedDays),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: _Score(
              title: l10n.mealPlanTitle,
              color: AppColors.amber,
              progress: mealsTotal == 0 ? null : mealsDone / mealsTotal,
              detail: mealsTotal == 0 ? l10n.consistencyNoMealPlan : l10n.consistencyMealsDetail(mealsDone, mealsTotal),
            ),
          ),
        ],
      ),
    );
  }
}

class _Score extends StatelessWidget {
  final String title;
  final Color color;
  final double? progress;
  final String detail;
  const _Score({required this.title, required this.color, required this.progress, required this.detail});

  @override
  Widget build(BuildContext context) {
    final value = progress;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTypography.bodyMd.copyWith(color: color, fontWeight: FontWeight.w700)),
          const SizedBox(height: AppSpacing.xs),
          Text(value == null ? '–' : '${(value * 100).round()}%', style: AppTypography.displayMd),
          const SizedBox(height: AppSpacing.sm),
          ProgressBar(progress: value ?? 0, color: color),
          const SizedBox(height: AppSpacing.sm),
          Text(detail, style: AppTypography.caption),
        ],
      ),
    );
  }
}

class _MonthNumbers extends ConsumerWidget {
  final DateTime month;
  final List<WorkoutSession> sessions;
  const _MonthNumbers({required this.month, required this.sessions});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final formatter = ref.watch(weightFormatterProvider);
    final number = NumberFormat.decimalPattern(Localizations.localeOf(context).toString());
    final ofMonth = [
      for (final s in sessions)
        if (s.isCompleted && s.startedAt.year == month.year && s.startedAt.month == month.month) s,
    ];
    final volume = ofMonth.fold(0.0, (sum, s) => sum + s.totalVolumeKg);
    final prs = ofMonth.fold(0, (sum, s) => sum + s.personalRecordSetIds.length);

    Widget cell(String value, String label, Color color) => Expanded(
          child: Column(
            children: [
              Text(value, style: AppTypography.headingMd.copyWith(color: color), textAlign: TextAlign.center),
              const SizedBox(height: 2),
              Text(label, style: AppTypography.caption, textAlign: TextAlign.center),
            ],
          ),
        );
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          cell('${ofMonth.length}', l10n.consistencyWorkouts, AppColors.primary),
          cell(
            '${number.format(formatter.fromKg(volume).round())} ${formatter.suffix}',
            l10n.workoutSummaryTotalVolume,
            AppColors.terracotta,
          ),
          cell('$prs', l10n.consistencyRecords, AppColors.teal),
        ],
      ),
    );
  }
}

class _VolumeCard extends ConsumerWidget {
  final List<WorkoutSession> sessions;
  const _VolumeCard({required this.sessions});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final formatter = ref.watch(weightFormatterProvider);
    final locale = Localizations.localeOf(context).toString();
    final number = NumberFormat.decimalPattern(locale);
    final weeks = weeklyVolume(sessions, DateTime.now());
    final top = weeks.map((w) => w.$2).reduce(math.max);
    if (top <= 0) return const SizedBox.shrink();

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.consistencyVolumeTitle, style: AppTypography.bodyMd),
          Text(
            l10n.consistencyVolumeWeek(
              '${number.format(formatter.fromKg(weeks.last.$2).round())} ${formatter.suffix}',
            ),
            style: AppTypography.headingMd,
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            height: 120,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final (i, (start, kg)) in weeks.indexed)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: math.max(4, 92 * kg / top),
                            decoration: BoxDecoration(
                              color: kg <= 0
                                  ? AppColors.surface2
                                  : AppColors.terracotta.withValues(alpha: i == weeks.length - 1 ? 1 : 0.5),
                              borderRadius: BorderRadius.circular(AppRadius.sm),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            DateFormat.Md(locale).format(start),
                            maxLines: 1,
                            softWrap: false,
                            overflow: TextOverflow.visible,
                            style: AppTypography.caption.copyWith(fontSize: 10, color: AppColors.textTertiary),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
