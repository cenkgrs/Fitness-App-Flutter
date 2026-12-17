import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/models/models.dart';
import '../../data/dish_catalog.dart';
import '../food_visuals.dart';
import '../portion_labels.dart';

/// A food to pick: what it is at a glance, and its numbers for the portion
/// people usually eat (100 g for packaged food).
class FoodCard extends StatelessWidget {
  final Food food;
  final VoidCallback onTap;
  const FoodCard({super.key, required this.food, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final (group, icon) = foodLook(food);
    final color = foodGroupColor(group);
    final portion = dishById(food.id)?.portions.first;
    final grams = portion?.grams ?? 100;
    final f = grams / 100;
    final amount = portion == null ? '100 g' : '${portionLabel(l10n, portion.unit)} · ${grams.round()} g';

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(AppRadius.md + 2),
            ),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(food.name, style: AppTypography.headingSm, maxLines: 2, overflow: TextOverflow.ellipsis),
                Text(
                  [if (food.brand?.isNotEmpty ?? false) food.brand!, amount].join(' · '),
                  style: AppTypography.caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: AppSpacing.md,
                  children: [
                    _Macro(l10n.macroProtein, food.proteinPer100g * f, AppColors.protein),
                    _Macro(l10n.macroCarbs, food.carbsPer100g * f, AppColors.carbs),
                    _Macro(l10n.macroFat, food.fatPer100g * f, AppColors.fat),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Column(
            children: [
              Text('${(food.caloriesPer100g * f).round()}', style: AppTypography.headingMd),
              const Text('kcal', style: AppTypography.caption),
            ],
          ),
        ],
      ),
    );
  }
}

class _Macro extends StatelessWidget {
  final String name;
  final double grams;
  final Color color;
  const _Macro(this.name, this.grams, this.color);

  @override
  Widget build(BuildContext context) => Semantics(
        label: '$name ${grams.round()} g',
        excludeSemantics: true,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 7, height: 7, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
            const SizedBox(width: 4),
            Text(
              '${name.characters.first} ${grams.round()} g',
              style: AppTypography.caption.copyWith(color: AppColors.textPrimary),
            ),
          ],
        ),
      );
}
