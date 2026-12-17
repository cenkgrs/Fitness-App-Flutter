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
import '../../../workouts/presentation/program_actions.dart' show confirmDestructive;
import '../controllers/meal_plan_providers.dart';
import '../meal_plan_actions.dart';

/// Every meal plan the user keeps: switch, edit, copy, delete, or start a
/// new one with AI or by hand.
class MealPlansScreen extends ConsumerWidget {
  const MealPlansScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final plansAsync = ref.watch(mealPlansProvider);
    final busy = ref.watch(mealPlanControllerProvider).isLoading;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.mealPlansTitle)),
      body: plansAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
        error: (e, st) => Center(child: Text(l10n.genericError(e.toString()))),
        data: (plans) => plans.isEmpty
            ? EmptyState(
                icon: AppIcons.calendarCheck,
                title: l10n.mealPlanStartTitle,
                message: l10n.mealPlanStartBody,
              )
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.xxl,
                ),
                itemCount: plans.length,
                separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
                itemBuilder: (context, i) => _PlanCard(
                  plan: plans[i],
                  onTap: busy ? null : () => _showActions(context, ref, plans[i]),
                ),
              ),
      ),
      bottomNavigationBar: SafeArea(
        minimum:
            const EdgeInsets.fromLTRB(AppSpacing.screenMargin, AppSpacing.sm, AppSpacing.screenMargin, AppSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PrimaryButton(
              label: l10n.programsCreateAi,
              icon: AppIcons.sparkle,
              onPressed: busy ? null : () => createMealPlanWithAi(context, ref),
            ),
            const SizedBox(height: AppSpacing.sm),
            SecondaryButton(
              label: l10n.programsCreateOwn,
              icon: AppIcons.pencilSimple,
              onPressed: busy ? null : () => context.push('/nutrition/plans/new'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showActions(BuildContext context, WidgetRef ref, MealPlan plan) async {
    final l10n = AppLocalizations.of(context)!;
    final action = await showModalBottomSheet<_Action>(
      context: context,
      backgroundColor: AppColors.surface1,
      builder: (sheetContext) {
        ListTile tile(_Action action, IconData icon, String label, {Color? color}) => ListTile(
              leading: Icon(icon, color: color),
              title: Text(label, style: color == AppColors.error ? const TextStyle(color: AppColors.error) : null),
              onTap: () => Navigator.pop(sheetContext, action),
            );
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.sm),
                child: Text(plan.name, style: AppTypography.headingSm),
              ),
              if (!plan.isActive)
                tile(_Action.activate, AppIcons.checkCircleFill, l10n.mealPlanUse, color: AppColors.primary),
              tile(_Action.edit, AppIcons.pencilSimple, l10n.programsEdit),
              tile(_Action.duplicate, AppIcons.copy, l10n.programsDuplicate),
              tile(_Action.delete, AppIcons.trash, l10n.programsDelete, color: AppColors.error),
            ],
          ),
        );
      },
    );
    if (action == null || !context.mounted) return;

    final controller = ref.read(mealPlanControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);
    var ok = true;
    switch (action) {
      case _Action.activate:
        ok = await controller.activate(plan.id);
        if (ok) messenger.showSnackBar(SnackBar(content: Text(l10n.mealPlanSwitched(plan.name))));
      case _Action.edit:
        context.push('/nutrition/plans/${plan.id}/edit');
      case _Action.duplicate:
        ok = await controller.duplicate(plan, l10n.programsCopyName(plan.name));
      case _Action.delete:
        final confirmed = await confirmDestructive(
          context,
          title: l10n.mealPlanDeleteTitle,
          body: l10n.mealPlanDeleteBody,
          confirmLabel: l10n.programsDelete,
        );
        if (confirmed) ok = await controller.delete(plan.id);
    }
    if (!ok) messenger.showSnackBar(SnackBar(content: Text(l10n.mealPlanSaveFailed)));
  }
}

enum _Action { activate, edit, duplicate, delete }

class _PlanCard extends StatelessWidget {
  final MealPlan plan;
  final VoidCallback? onTap;
  const _PlanCard({required this.plan, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final source = plan.source == ProgramSource.ai ? l10n.programSourceAi : l10n.programSourceCustom;
    return AppCard(
      onTap: onTap,
      accentColor: plan.isActive ? AppColors.amber : null,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(plan.name, style: AppTypography.headingSm, overflow: TextOverflow.ellipsis),
                    ),
                    if (plan.isActive) ...[
                      const SizedBox(width: AppSpacing.sm),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.amber.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(AppRadius.sm),
                        ),
                        child: Text(
                          l10n.programsActive,
                          style: AppTypography.caption.copyWith(color: AppColors.amber),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '${l10n.mealPlanAverage(NumberFormat.decimalPattern(locale).format(plan.averageCalories.round()))}'
                  ' · $source · ${DateFormat.yMMMd(locale).format(plan.createdAt)}',
                  style: AppTypography.caption,
                ),
              ],
            ),
          ),
          const Icon(AppIcons.dotsThree, color: AppColors.textTertiary),
        ],
      ),
    );
  }
}
