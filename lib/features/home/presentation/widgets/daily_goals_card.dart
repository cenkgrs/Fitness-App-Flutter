import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import '../../../../shared/utils/text_case.dart';
import '../../../goals/presentation/controllers/daily_goal_providers.dart';
import '../../../progress/domain/day_goals.dart';
import '../../../progress/presentation/screens/progress_screen.dart';
import '../../../workouts/presentation/controllers/workout_providers.dart';

/// Today's goals: the ones the app tracks by itself (workout, steps, water,
/// protein, meals) and the user's own, with the goal streak. Once a day it
/// asks what the user wants to aim for.
class DailyGoalsCard extends ConsumerWidget {
  const DailyGoalsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goalsAsync = ref.watch(todayGoalsProvider);
    // Keep showing the last state while a change reloads, so ticking a goal
    // doesn't flash a placeholder.
    final goals = goalsAsync.valueOrNull;
    if (goals == null) {
      return goalsAsync.hasError ? const SizedBox.shrink() : const LoadingShimmer(height: 220);
    }
    return _GoalsBody(goals: goals);
  }
}

class _GoalsBody extends ConsumerStatefulWidget {
  final TodayGoals goals;
  const _GoalsBody({required this.goals});

  @override
  ConsumerState<_GoalsBody> createState() => _GoalsBodyState();
}

/// Removals and ticks show at once; the saved list catches up after.
class _GoalsBodyState extends ConsumerState<_GoalsBody> {
  final _removed = <String>{};
  final _doneOverride = <String, bool>{};

  @override
  void didUpdateWidget(_GoalsBody old) {
    super.didUpdateWidget(old);
    // Drop overrides the saved data now agrees with.
    final saved = {for (final g in widget.goals.custom) g.key: g.done};
    _removed.removeWhere((id) => !saved.containsKey(id));
    _doneOverride.removeWhere((id, done) => saved[id] == done || !saved.containsKey(id));
  }

  @override
  Widget build(BuildContext context) {
    final custom = [
      for (final g in widget.goals.custom)
        if (!_removed.contains(g.key)) g.withDone(_doneOverride[g.key] ?? g.done),
    ];
    final goals = TodayGoals(
      auto: widget.goals.auto,
      custom: custom,
      streak: widget.goals.streak,
      ask: widget.goals.ask,
      suggestions: widget.goals.suggestions,
    );
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final controller = ref.read(dailyGoalsControllerProvider);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: AppColors.surface1,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: goals.allDone ? AppColors.primary : AppColors.surfaceBorder,
          width: goals.allDone ? 1.5 : 1,
        ),
        boxShadow: goals.allDone
            ? [BoxShadow(color: AppColors.primary.withValues(alpha: 0.25), blurRadius: 24, spreadRadius: -4)]
            : const [],
      ),
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(upperForLocale(l10n.goalsTitle, lang), style: AppTypography.overline)),
              if (goals.streak > 0)
                Tooltip(
                  message: l10n.goalsStreakHint,
                  triggerMode: TooltipTriggerMode.tap,
                  child: Row(
                    children: [
                      const Icon(AppIcons.calendarCheck, size: 16, color: AppColors.primary),
                      const SizedBox(width: 4),
                      Text(l10n.goalsStreak(goals.streak), style: AppTypography.caption),
                    ],
                  ),
                ),
              const SizedBox(width: AppSpacing.md),
              Text('${goals.done}/${goals.total}', style: AppTypography.headingSm),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          _AnimatedBar(progress: goals.total == 0 ? 0 : goals.done / goals.total, height: 8),
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            child: goals.allDone
                ? Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.sm),
                    child: Text(
                      l10n.goalsAllDone,
                      style: AppTypography.bodyMd.copyWith(color: AppColors.primary),
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            child: goals.ask
                ? _AskPanel(suggestions: goals.suggestions, hasRecurring: goals.hasRecurring)
                : const SizedBox(width: double.infinity),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final g in goals.auto) _AutoGoalTile(goal: g),
          for (final g in goals.custom)
            Dismissible(
              key: ValueKey(g.key),
              direction: DismissDirection.endToStart,
              // Stopping an every-day goal is bigger than removing today's,
              // so it asks first.
              confirmDismiss: (_) async => !g.isRecurring || await _confirmStop(context, g.title),
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: AppSpacing.lg),
                child: const Icon(AppIcons.trash, color: AppColors.error),
              ),
              onDismissed: (_) {
                setState(() => _removed.add(g.key));
                controller.remove(g);
              },
              child: _CustomGoalTile(
                goal: g,
                onToggle: () {
                  if (!g.done) HapticFeedback.mediumImpact();
                  setState(() => _doneOverride[g.key] = !g.done);
                  controller.setDone(g, !g.done);
                },
              ),
            ),
          if (!goals.ask)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => addGoalFlow(context, ref, goals.suggestions),
                icon: const Icon(AppIcons.plus, size: 18),
                label: Text(l10n.goalsAdd),
              ),
            ),
        ],
      ),
    );
  }
}

Future<bool> _confirmStop(BuildContext context, String title) async {
  final l10n = AppLocalizations.of(context)!;
  return await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.goalsStopTitle(title)),
          content: Text(l10n.goalsStopBody),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(l10n.commonCancel)),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(l10n.goalsStop, style: const TextStyle(color: AppColors.error)),
            ),
          ],
        ),
      ) ??
      false;
}

/// Asks for a goal (today only or every day) and saves it.
Future<void> addGoalFlow(BuildContext context, WidgetRef ref, List<String> suggestions) async {
  final result = await showModalBottomSheet<(String, bool)>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.surface1,
    builder: (_) => _AddGoalSheet(suggestions: suggestions),
  );
  if (result == null || result.$1.trim().isEmpty) return;
  await ref.read(dailyGoalsControllerProvider).add(result.$1, everyDay: result.$2);
}

class _AskPanel extends ConsumerWidget {
  final List<String> suggestions;
  final bool hasRecurring;
  const _AskPanel({required this.suggestions, required this.hasRecurring});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(dailyGoalsControllerProvider);
    return Container(
      margin: const EdgeInsets.only(top: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(color: AppColors.primarySoft, borderRadius: BorderRadius.circular(AppRadius.md)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(hasRecurring ? l10n.goalsAskTitleExtra : l10n.goalsAskTitle, style: AppTypography.headingSm),
          const SizedBox(height: 2),
          Text(l10n.goalsAskBody, style: AppTypography.bodyMd),
          if (suggestions.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                for (final s in suggestions)
                  ActionChip(
                    avatar: const Icon(AppIcons.plus, size: 14),
                    label: Text(s),
                    onPressed: () => controller.add(s),
                  ),
              ],
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              FilledButton.icon(
                onPressed: () => addGoalFlow(context, ref, suggestions),
                icon: const Icon(AppIcons.plus, size: 18),
                label: Text(l10n.goalsAdd),
              ),
              TextButton(onPressed: controller.skipToday, child: Text(l10n.goalsSkip)),
            ],
          ),
        ],
      ),
    );
  }
}

class _AutoGoalTile extends ConsumerWidget {
  final AutoGoal goal;
  const _AutoGoalTile({required this.goal});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final number = NumberFormat.decimalPattern(Localizations.localeOf(context).toString());
    String liters(double ml) => (ml / 1000).toStringAsFixed(1);
    final (icon, title, value) = switch (goal.kind) {
      AutoGoalKind.workout => (AppIcons.barbell, l10n.goalWorkout, null),
      AutoGoalKind.steps => (
          AppIcons.footprints,
          l10n.goalSteps(number.format(goal.target.round())),
          '${number.format(goal.current.round())} / ${number.format(goal.target.round())}',
        ),
      AutoGoalKind.water => (
          AppIcons.drop,
          l10n.goalWater(liters(goal.target)),
          '${liters(goal.current)} / ${liters(goal.target)} L',
        ),
      AutoGoalKind.protein => (
          AppIcons.target,
          l10n.goalProtein(goal.target.round()),
          '${goal.current.round()} / ${goal.target.round()} g',
        ),
      AutoGoalKind.meals => (
          AppIcons.forkKnife,
          l10n.goalMeals(goal.target.round()),
          '${goal.current.round()} / ${goal.target.round()}',
        ),
    };
    void open() {
      switch (goal.kind) {
        case AutoGoalKind.workout:
          final day = ref.read(todaysWorkoutDayProvider).valueOrNull;
          if (day != null && !goal.done) context.push('/workout/active/${day.id}');
        case AutoGoalKind.steps:
          ref.read(progressTabRequestProvider.notifier).state = progressActivityTab;
          context.go('/progress');
        case AutoGoalKind.water || AutoGoalKind.protein || AutoGoalKind.meals:
          context.go('/nutrition');
      }
    }

    return _GoalRow(
      done: goal.done,
      leading: Icon(icon, size: 20, color: goal.done ? AppColors.primary : AppColors.textSecondary),
      title: title,
      trailing: value,
      progress: goal.kind == AutoGoalKind.workout ? null : goal.progress,
      onTap: open,
    );
  }
}

class _CustomGoalTile extends StatelessWidget {
  final OwnGoal goal;
  final VoidCallback onToggle;
  const _CustomGoalTile({required this.goal, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return _GoalRow(
      done: goal.done,
      leading: Icon(
        goal.isRecurring ? AppIcons.arrowsClockwise : AppIcons.flag,
        size: 20,
        color: goal.done ? AppColors.primary : AppColors.textSecondary,
      ),
      title: goal.title,
      trailing: goal.isRecurring ? AppLocalizations.of(context)!.goalsEveryDay : null,
      onTap: onToggle,
    );
  }
}

/// One goal: icon, title, optional value and bar, and a check that pops in
/// when it's reached.
class _GoalRow extends StatelessWidget {
  final bool done;
  final Widget leading;
  final String title;
  final String? trailing;
  final double? progress;
  final VoidCallback onTap;

  const _GoalRow({
    required this.done,
    required this.leading,
    required this.title,
    required this.onTap,
    this.trailing,
    this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: done,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Row(
            children: [
              SizedBox(width: 28, child: leading),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 250),
                            style: AppTypography.bodyLg.copyWith(
                              color: done ? AppColors.textSecondary : AppColors.textPrimary,
                              decoration: done ? TextDecoration.lineThrough : TextDecoration.none,
                              decorationColor: AppColors.textTertiary,
                            ),
                            child: Text(title, maxLines: 2, overflow: TextOverflow.ellipsis),
                          ),
                        ),
                        if (trailing != null) ...[
                          const SizedBox(width: AppSpacing.sm),
                          Text(trailing!, style: AppTypography.caption),
                        ],
                      ],
                    ),
                    if (progress != null) ...[
                      const SizedBox(height: 6),
                      _AnimatedBar(progress: progress!, height: 4),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              _Check(done: done),
            ],
          ),
        ),
      ),
    );
  }
}

class _Check extends StatelessWidget {
  final bool done;
  const _Check({required this.done});

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 350),
      switchInCurve: Curves.elasticOut,
      transitionBuilder: (child, animation) => ScaleTransition(scale: animation, child: child),
      child: done
          ? Container(
              key: const ValueKey(true),
              width: 26,
              height: 26,
              decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
              child: const Icon(AppIcons.checkBold, size: 14, color: AppColors.onPrimary),
            )
          : Container(
              key: const ValueKey(false),
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.surfaceBorder, width: 2),
              ),
            ),
    );
  }
}

/// A progress bar that slides to its new value.
class _AnimatedBar extends StatelessWidget {
  final double progress;
  final double height;
  const _AnimatedBar({required this.progress, required this.height});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: progress.clamp(0, 1)),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) => ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.full),
        child: LinearProgressIndicator(
          value: value,
          minHeight: height,
          backgroundColor: AppColors.surface2,
          valueColor: AlwaysStoppedAnimation(value >= 1 ? AppColors.primary : AppColors.primary.withValues(alpha: 0.8)),
        ),
      ),
    );
  }
}

class _AddGoalSheet extends StatefulWidget {
  final List<String> suggestions;
  const _AddGoalSheet({required this.suggestions});

  @override
  State<_AddGoalSheet> createState() => _AddGoalSheetState();
}

class _AddGoalSheetState extends State<_AddGoalSheet> {
  final _text = TextEditingController();
  bool _everyDay = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        MediaQuery.viewInsetsOf(context).bottom + AppSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.goalsAskTitle, style: AppTypography.headingMd),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _text,
            autofocus: true,
            maxLength: 80,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(hintText: l10n.goalsAddHint),
            onSubmitted: (v) => Navigator.pop(context, (v, _everyDay)),
          ),
          SegmentedButton<bool>(
            segments: [
              ButtonSegment(value: false, label: Text(l10n.goalsTodayOnly), icon: const Icon(AppIcons.flag, size: 16)),
              ButtonSegment(
                value: true,
                label: Text(l10n.goalsEveryDay),
                icon: const Icon(AppIcons.arrowsClockwise, size: 16),
              ),
            ],
            selected: {_everyDay},
            showSelectedIcon: false,
            style: SegmentedButton.styleFrom(
              selectedBackgroundColor: AppColors.primarySoft,
              selectedForegroundColor: AppColors.primary,
              foregroundColor: AppColors.textSecondary,
              side: const BorderSide(color: AppColors.surfaceBorder),
            ),
            onSelectionChanged: (v) => setState(() => _everyDay = v.first),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            child: _everyDay
                ? Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.xs),
                    child: Text(l10n.goalsEveryDayHint, style: AppTypography.caption),
                  )
                : const SizedBox(width: double.infinity),
          ),
          const SizedBox(height: AppSpacing.md),
          if (widget.suggestions.isNotEmpty) ...[
            Text(l10n.goalsRecent, style: AppTypography.caption),
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                for (final s in widget.suggestions)
                  ActionChip(label: Text(s), onPressed: () => Navigator.pop(context, (s, _everyDay))),
              ],
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          PrimaryButton(label: l10n.goalsAdd, onPressed: () => Navigator.pop(context, (_text.text, _everyDay))),
        ],
      ),
    );
  }
}
