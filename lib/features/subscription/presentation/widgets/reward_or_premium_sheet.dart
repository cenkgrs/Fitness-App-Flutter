import 'package:flutter/material.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';

enum UnlockChoice { watchVideo, seePremium }

/// Offered when a free user runs out of a feature: watch a rewarded video
/// for one more go, or see the Premium plans. Null if dismissed.
Future<UnlockChoice?> showRewardOrPremiumSheet(
  BuildContext context, {
  required String title,
  required String videoLabel,
}) {
  final l10n = AppLocalizations.of(context)!;
  return showModalBottomSheet<UnlockChoice>(
    context: context,
    builder: (ctx) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.screenMargin),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: AppTypography.headingMd),
            const SizedBox(height: AppSpacing.lg),
            FilledButton.icon(
              onPressed: () => Navigator.pop(ctx, UnlockChoice.watchVideo),
              icon: const Icon(AppIcons.playCircleFill, size: 20),
              label: Text(videoLabel),
            ),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton(
              onPressed: () => Navigator.pop(ctx, UnlockChoice.seePremium),
              child: Text(l10n.premiumSeePlans),
            ),
          ],
        ),
      ),
    ),
  );
}
