import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/utils/weight_formatter.dart';
import '../../domain/progression_planner.dart';

/// One line explaining why today's target differs from last time.
class ProgressionBadge extends StatelessWidget {
  final ProgressionHint hint;
  final WeightFormatter formatter;

  const ProgressionBadge({super.key, required this.hint, required this.formatter});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final (icon, color, text) = switch (hint.kind) {
      ProgressionKind.increase when hint.deltaReps > 0 =>
        (AppIcons.arrowUp, AppColors.primary, l10n.progressionIncreaseReps(hint.deltaReps)),
      ProgressionKind.increase =>
        (AppIcons.arrowUp, AppColors.primary, l10n.progressionIncreaseWeight(formatter.format(hint.deltaKg))),
      ProgressionKind.deload =>
        (AppIcons.arrowDown, AppColors.warning, l10n.progressionDeload('−${formatter.format(hint.deltaKg.abs())}')),
      _ => (AppIcons.arrowsClockwise, AppColors.textSecondary, l10n.progressionRepeat),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(icon, size: 14, color: color),
          ),
          const SizedBox(width: 6),
          Flexible(child: Text(text, style: AppTypography.caption.copyWith(color: color))),
        ],
      ),
    );
  }
}
