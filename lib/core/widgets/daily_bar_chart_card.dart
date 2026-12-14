import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import 'app_card.dart';

/// One bar per day with the daily average up top and an optional dashed
/// goal line: bars that reach the goal are drawn at full strength, today is
/// outlined. Tap a bar for that day's value.
class DailyBarChartCard extends StatelessWidget {
  final String title;
  final List<DateTime> days;
  final List<double> values;
  final double? goal;
  final String Function(double value) format;
  final Color color;

  /// When a day counts as on target; defaults to reaching [goal]. Calories
  /// eaten use a band around the goal instead, since more isn't better.
  final bool Function(double value)? onTarget;

  const DailyBarChartCard({
    super.key,
    required this.title,
    required this.days,
    required this.values,
    required this.format,
    this.goal,
    this.color = AppColors.primary,
    this.onTarget,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final logged = values.where((v) => v > 0).toList();
    final average = logged.isEmpty ? 0.0 : logged.reduce((a, b) => a + b) / logged.length;
    final best = logged.isEmpty ? 0.0 : logged.reduce((a, b) => a > b ? a : b);
    bool hit(double v) => goal != null && (onTarget?.call(v) ?? v >= goal!);
    final hits = values.where(hit).length;
    final maxY = [best, goal ?? 0].reduce((a, b) => a > b ? a : b) * 1.15;
    final dense = days.length > 10;
    final weekday = DateFormat.E(locale);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTypography.bodyMd),
          const SizedBox(height: AppSpacing.xs),
          if (logged.isEmpty)
            SizedBox(
              height: 120,
              child: Center(child: Text(l10n.historyNoData, style: AppTypography.bodyMd)),
            )
          else ...[
            Text(l10n.historyDailyAverage(format(average)), style: AppTypography.headingMd),
            Text(
              goal == null
                  ? l10n.historyBest(format(best))
                  : onTarget != null
                      ? l10n.historyOnTargetDays(format(goal!), hits, days.length)
                      : l10n.historyGoalDays(format(goal!), hits, days.length),
              style: AppTypography.caption,
            ),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              height: 140,
              child: BarChart(
                duration: const Duration(milliseconds: 450),
                curve: Curves.easeOutCubic,
                BarChartData(
                  maxY: maxY <= 0 ? 1 : maxY,
                  alignment: BarChartAlignment.spaceBetween,
                  borderData: FlBorderData(show: false),
                  gridData: const FlGridData(show: false),
                  extraLinesData: ExtraLinesData(horizontalLines: [
                    if (goal != null)
                      HorizontalLine(y: goal!, color: AppColors.textTertiary, strokeWidth: 1, dashArray: const [4, 4]),
                  ]),
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(),
                    rightTitles: const AxisTitles(),
                    topTitles: const AxisTitles(),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 22,
                        getTitlesWidget: (x, meta) {
                          final i = x.toInt();
                          final last = i == days.length - 1;
                          if (dense && !last && (days.length - 1 - i) % 7 != 0) return const SizedBox.shrink();
                          final d = days[i];
                          return Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              dense ? '${d.day}' : weekday.format(d).characters.take(2).toString(),
                              style: AppTypography.caption.copyWith(
                                color: last ? AppColors.textPrimary : AppColors.textTertiary,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  barTouchData: BarTouchData(
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipColor: (_) => AppColors.surface2,
                      getTooltipItem: (group, _, rod, __) => BarTooltipItem(
                        '${DateFormat.MMMd(locale).format(days[group.x])}\n',
                        AppTypography.caption,
                        children: [TextSpan(text: format(rod.toY), style: AppTypography.headingSm)],
                      ),
                    ),
                  ),
                  barGroups: [
                    for (var i = 0; i < values.length; i++)
                      BarChartGroupData(x: i, barRods: [
                        BarChartRodData(
                          toY: values[i],
                          width: dense ? 6 : 22,
                          borderRadius: BorderRadius.circular(dense ? 3 : 6),
                          color: goal == null || hit(values[i]) ? color : color.withValues(alpha: 0.45),
                          borderSide: i == values.length - 1
                              ? const BorderSide(color: AppColors.textPrimary, width: 1.5)
                              : BorderSide.none,
                        ),
                      ]),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
