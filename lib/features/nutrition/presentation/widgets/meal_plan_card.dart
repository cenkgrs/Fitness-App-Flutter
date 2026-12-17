import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/utils/text_case.dart';
import '../controllers/meal_plan_providers.dart';
import '../controllers/nutrition_providers.dart';
import '../meal_plan_actions.dart';
import '../meal_type_visuals.dart';

/// The nutrition tab's plan section for the selected day: tick meals as you
/// eat them, or start a plan if there isn't one.
class MealPlanCard extends ConsumerWidget {
  const MealPlanCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final date = ref.watch(selectedNutritionDateProvider);
    final active = ref.watch(activeMealPlanProvider);
    final dayAsync = ref.watch(mealPlanDayProvider(date));
    if (!active.hasValue || !dayAsync.hasValue) {
      return active.hasError || dayAsync.hasError ? const SizedBox.shrink() : const LoadingShimmer(height: 120);
    }
    final plan = active.value;
    final log = dayAsync.value;
    if (plan == null && log == null) return const _StartCard();

    return AppCard(
      padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () => context.push('/nutrition/plans'),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    upperForLocale(l10n.mealPlanTitle, Localizations.localeOf(context).languageCode),
                    style: AppTypography.overline,
                  ),
                ),
                Text(l10n.mealPlanManage, style: AppTypography.caption.copyWith(color: AppColors.primary)),
                const SizedBox(width: 2),
                const Icon(AppIcons.caretRight, size: 16, color: AppColors.primary),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (log == null)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Text(l10n.mealPlanNothingPlanned, style: AppTypography.bodyMd),
            )
          else
            MealPlanChecklist(log: log),
        ],
      ),
    );
  }
}

class _StartCard extends ConsumerWidget {
  const _StartCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.amber.withValues(alpha: 0.16),
                  shape: BoxShape.circle,
                ),
                child: const Icon(AppIcons.calendarCheck, color: AppColors.amber, size: 22),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.mealPlanStartTitle, style: AppTypography.headingSm),
                    Text(l10n.mealPlanStartBody, style: AppTypography.bodyMd),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          PrimaryButton(
            label: l10n.programsCreateAi,
            icon: AppIcons.sparkle,
            onPressed: () => createMealPlanWithAi(context, ref),
          ),
          const SizedBox(height: AppSpacing.sm),
          SecondaryButton(
            label: l10n.programsCreateOwn,
            icon: AppIcons.pencilSimple,
            onPressed: () => context.push('/nutrition/plans/new'),
          ),
        ],
      ),
    );
  }
}

/// A day's planned meals with a tick each. Ticking logs the foods in that
/// day's diary; unticking takes them out again.
class MealPlanChecklist extends ConsumerStatefulWidget {
  final MealPlanLog log;
  const MealPlanChecklist({super.key, required this.log});

  @override
  ConsumerState<MealPlanChecklist> createState() => _MealPlanChecklistState();
}

class _MealPlanChecklistState extends ConsumerState<MealPlanChecklist> {
  /// Ticks shown before they're saved. One save runs at a time: each rewrites
  /// the day's record, so two at once could lose a tick.
  final _pending = <String, bool>{};
  bool _saving = false;

  Set<String> get _eaten => {
        for (final m in widget.log.planned)
          if (_pending[m.id] ?? widget.log.eaten.contains(m.id)) m.id,
      };

  @override
  void didUpdateWidget(MealPlanChecklist old) {
    super.didUpdateWidget(old);
    if (old.log.date != widget.log.date) {
      _pending.clear();
    } else if (!_saving) {
      _pending.removeWhere((id, eaten) => widget.log.eaten.contains(id) == eaten);
    }
  }

  Future<void> _toggle(PlannedMeal meal) async {
    if (_saving) return;
    HapticFeedback.selectionClick();
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final eaten = !_eaten.contains(meal.id);
    setState(() {
      _pending[meal.id] = eaten;
      _saving = true;
    });
    final ok = await ref.read(mealPlanControllerProvider.notifier).setEaten(widget.log, meal, eaten);
    if (!mounted) return;
    // Wait for the saved record, so the next tick builds on it.
    if (ok) {
      try {
        await ref.read(mealPlanDayProvider(widget.log.date).future);
      } catch (_) {}
      if (!mounted) return;
    }
    setState(() {
      _saving = false;
      _pending.remove(meal.id);
    });
    if (!ok) messenger.showSnackBar(SnackBar(content: Text(l10n.mealPlanSaveFailed)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final eaten = _eaten;
    final total = widget.log.total;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.full),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: total == 0 ? 0 : eaten.length / total),
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeOut,
                  builder: (_, value, __) => LinearProgressIndicator(
                    value: value,
                    minHeight: 8,
                    backgroundColor: AppColors.surface2,
                    valueColor: const AlwaysStoppedAnimation(AppColors.amber),
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Text(l10n.mealPlanEaten(eaten.length, total), style: AppTypography.caption),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        for (final meal in widget.log.planned)
          _MealRow(meal: meal, eaten: eaten.contains(meal.id), onTap: () => _toggle(meal)),
      ],
    );
  }
}

class _MealRow extends StatelessWidget {
  final PlannedMeal meal;
  final bool eaten;
  final VoidCallback onTap;
  const _MealRow({required this.meal, required this.eaten, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final color = mealTypeColor(meal.type);
    final foods = [
      for (final e in meal.items) e.quantityGrams > 0 ? '${e.name} ${e.quantityGrams.round()} g' : e.name,
    ].join(', ');
    return Semantics(
      checked: eaten,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: eaten ? 0.55 : 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        mealTypeLabel(l10n, meal.type),
                        style: AppTypography.caption.copyWith(color: color, fontWeight: FontWeight.w700),
                      ),
                      Text(meal.title, style: AppTypography.headingSm),
                      if (meal.name.isNotEmpty) Text(foods, style: AppTypography.caption),
                      Text(
                        l10n.mealPlanMealMacros(meal.calories.round(), meal.proteinG.round()),
                        style: AppTypography.caption.copyWith(color: AppColors.textPrimary),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: eaten ? AppColors.primary : Colors.transparent,
                    border: Border.all(color: eaten ? AppColors.primary : AppColors.surfaceBorder, width: 2),
                  ),
                  child: eaten ? const Icon(AppIcons.checkBold, size: 15, color: AppColors.onPrimary) : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
