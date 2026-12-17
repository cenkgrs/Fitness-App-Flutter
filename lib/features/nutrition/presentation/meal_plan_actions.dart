import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/ai/ai_consent.dart';
import '../../../shared/ai/ai_meal_planner.dart';
import '../../subscription/presentation/controllers/subscription_gate.dart';
import 'controllers/meal_plan_providers.dart';

/// Asks how the week should look, has the AI write it, and opens the new
/// plan (now the active one) for review.
Future<void> createMealPlanWithAi(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context)!;
  if (!await requirePremium(context, ref)) return;
  if (!context.mounted || !await ensureAiConsent(context, ref)) return;
  if (!context.mounted) return;

  final request = await showModalBottomSheet<MealPlanRequest>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.surface1,
    builder: (_) => const _RequestSheet(),
  );
  if (request == null || !context.mounted) return;

  showBusyDialog(context, l10n.mealPlanAiCreating);
  final plan = await ref.read(mealPlanControllerProvider.notifier).createWithAi(request);
  if (!context.mounted) return;
  Navigator.of(context, rootNavigator: true).pop();

  if (plan == null) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.mealPlanAiFailed)));
    return;
  }
  context.push('/nutrition/plans/${plan.id}/edit');
}

class _RequestSheet extends StatefulWidget {
  const _RequestSheet();

  @override
  State<_RequestSheet> createState() => _RequestSheetState();
}

class _RequestSheetState extends State<_RequestSheet> {
  int _meals = 4;
  final _avoid = TextEditingController();
  final _wishes = TextEditingController();

  @override
  void dispose() {
    _avoid.dispose();
    _wishes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.xl,
        AppSpacing.xl,
        AppSpacing.xl + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.mealPlanAiTitle, style: AppTypography.headingMd),
          const SizedBox(height: AppSpacing.xs),
          Text(l10n.mealPlanAiBody, style: AppTypography.bodyMd),
          const SizedBox(height: AppSpacing.lg),
          Text(l10n.mealPlanAiMealsPerDay, style: AppTypography.headingSm),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            children: [
              for (final n in const [3, 4, 5, 6])
                ChoiceChip(label: Text('$n'), selected: _meals == n, onSelected: (_) => setState(() => _meals = n)),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          TextField(
            controller: _avoid,
            maxLength: 200,
            decoration: InputDecoration(
              labelText: l10n.mealPlanAiAvoid,
              hintText: l10n.mealPlanAiAvoidHint,
              counterText: '',
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _wishes,
            maxLength: 200,
            decoration: InputDecoration(
              labelText: l10n.mealPlanAiWishes,
              hintText: l10n.mealPlanAiWishesHint,
              counterText: '',
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(l10n.mealPlanAiAllergyNote, style: AppTypography.caption),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            label: l10n.mealPlanAiCreate,
            icon: AppIcons.sparkle,
            onPressed: () => Navigator.pop(
              context,
              MealPlanRequest(mealsPerDay: _meals, avoid: _avoid.text, wishes: _wishes.text),
            ),
          ),
        ],
      ),
    );
  }
}
