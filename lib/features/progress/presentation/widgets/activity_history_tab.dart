import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/providers/health_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/services/health_service.dart';
import '../../../goals/presentation/controllers/goal_providers.dart';
import '../../../nutrition/presentation/controllers/nutrition_providers.dart';
import '../../domain/day_goals.dart';
import '../controllers/progress_providers.dart';

/// Steps, active calories, food and water day by day over the last week or
/// month, each against its goal where there is one.
class ActivityHistoryTab extends ConsumerStatefulWidget {
  const ActivityHistoryTab({super.key});

  @override
  ConsumerState<ActivityHistoryTab> createState() => _ActivityHistoryTabState();
}

class _ActivityHistoryTabState extends ConsumerState<ActivityHistoryTab> {
  int _days = 7;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final historyAsync = ref.watch(dailyHistoryProvider(_days));
    final goal = ref.watch(activeGoalProvider).valueOrNull;
    final number = NumberFormat.decimalPattern(Localizations.localeOf(context).toString());

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.screenMargin),
      children: [
        SegmentedButton<int>(
          segments: [
            for (final d in const [7, 30]) ButtonSegment(value: d, label: Text(l10n.historyRange(d))),
          ],
          selected: {_days},
          showSelectedIcon: false,
          style: SegmentedButton.styleFrom(
            selectedBackgroundColor: AppColors.primarySoft,
            selectedForegroundColor: AppColors.primary,
            foregroundColor: AppColors.textSecondary,
            side: const BorderSide(color: AppColors.surfaceBorder),
          ),
          onSelectionChanged: (s) => setState(() => _days = s.first),
        ),
        const SizedBox(height: AppSpacing.lg),
        historyAsync.when(
          loading: () => const LoadingShimmer(height: 240),
          error: (e, st) => Text(l10n.genericError(e.toString())),
          data: (history) {
            final days = [for (final d in history) d.date];
            Widget chart(String title, List<double> values, String Function(double) format,
                    {double? target, Color color = AppColors.primary, bool Function(double)? onTarget}) =>
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: DailyBarChartCard(
                    title: title,
                    days: days,
                    values: values,
                    goal: target,
                    format: format,
                    color: color,
                    onTarget: onTarget,
                  ),
                );
            final hasHealth = history.any((d) => d.steps != null);
            return Column(
              children: [
                if (hasHealth) ...[
                  chart(l10n.healthStepsLabel, [for (final d in history) (d.steps ?? 0).toDouble()],
                      (v) => number.format(v.round()),
                      target: dailyStepGoal.toDouble(), color: AppColors.teal),
                  chart(l10n.healthCaloriesBurnedLabel, [for (final d in history) d.activeKcal ?? 0],
                      (v) => '${number.format(v.round())} kcal',
                      color: AppColors.amber),
                ] else
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: AppCard(
                      onTap: () async {
                        if (await HealthService.requestPermissions()) ref.invalidate(dailyHealthStatsProvider);
                      },
                      child: Row(
                        children: [
                          const Icon(AppIcons.heartbeat, color: AppColors.textSecondary),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(child: Text(l10n.historyHealthPrompt, style: AppTypography.bodyMd)),
                          const Icon(AppIcons.caretRight, color: AppColors.textTertiary),
                        ],
                      ),
                    ),
                  ),
                chart(l10n.historyCaloriesEaten, [for (final d in history) d.eatenKcal],
                    (v) => '${number.format(v.round())} kcal',
                    target: goal?.dailyCalorieTarget.toDouble(),
                    color: AppColors.terracotta,
                    onTarget: (v) =>
                        goal != null && (v - goal.dailyCalorieTarget).abs() <= goal.dailyCalorieTarget * 0.1),
                chart(l10n.macroProtein, [for (final d in history) d.proteinG], (v) => '${v.round()} g',
                    target: goal?.dailyProteinTarget.toDouble(), color: AppColors.protein),
                chart(l10n.historyWater, [for (final d in history) d.waterMl.toDouble()],
                    (v) => '${(v / 1000).toStringAsFixed(1)} L',
                    target: waterGoalMl.toDouble(), color: AppColors.sky),
              ],
            );
          },
        ),
      ],
    );
  }
}
