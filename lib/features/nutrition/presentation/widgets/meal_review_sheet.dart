import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/models/models.dart';

/// Lets the user drop wrong guesses from AI-estimated entries before they
/// land in the diary. Resolves to the kept entries, or null if dismissed.
Future<List<MealEntry>?> showMealReviewSheet(BuildContext context, List<MealEntry> entries) {
  return showModalBottomSheet<List<MealEntry>>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _MealReviewSheet(entries: entries),
  );
}

class _MealReviewSheet extends StatefulWidget {
  final List<MealEntry> entries;
  const _MealReviewSheet({required this.entries});

  @override
  State<_MealReviewSheet> createState() => _MealReviewSheetState();
}

class _MealReviewSheetState extends State<_MealReviewSheet> {
  late final List<MealEntry> _entries = [...widget.entries];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    double sum(double Function(MealEntry) f) => _entries.fold(0.0, (s, e) => s + f(e));

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.8),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.xl, AppSpacing.xl, AppSpacing.xl, AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.mealReviewTitle, style: AppTypography.headingMd),
              const SizedBox(height: AppSpacing.xs),
              Text(l10n.mealReviewSubtitle, style: AppTypography.bodyMd),
              const SizedBox(height: AppSpacing.md),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: _entries.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (context, i) {
                    final e = _entries[i];
                    return Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(e.name, style: AppTypography.bodyLg),
                              Text(
                                '${e.quantityGrams.round()} g · ${e.calories.round()} kcal',
                                style: AppTypography.caption,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(AppIcons.x, size: 18, color: AppColors.textSecondary),
                          onPressed: () => setState(() => _entries.removeAt(i)),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.foodLoggerQuantitySummary(
                  sum((e) => e.calories).round().toString(),
                  sum((e) => e.proteinG).round().toString(),
                  sum((e) => e.carbsG).round().toString(),
                  sum((e) => e.fatG).round().toString(),
                ),
                style: AppTypography.bodyMd.copyWith(color: AppColors.textPrimary),
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                label: l10n.mealReviewAdd(_entries.length),
                onPressed: _entries.isEmpty ? null : () => Navigator.of(context).pop(_entries),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
