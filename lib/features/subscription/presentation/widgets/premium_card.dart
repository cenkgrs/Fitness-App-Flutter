import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/subscription_providers.dart';

/// The subscription at a glance: an invitation for free users, a thank-you
/// for subscribers. Opens the Premium page either way.
class PremiumCard extends ConsumerWidget {
  const PremiumCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final premium = ref.watch(subscriptionStatusProvider).valueOrNull ?? false;
    return Material(
      borderRadius: BorderRadius.circular(AppRadius.lg + 8),
      clipBehavior: Clip.antiAlias,
      child: Ink(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.primaryDark],
          ),
        ),
        child: InkWell(
          onTap: () => context.push('/premium'),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(color: AppColors.amber, shape: BoxShape.circle),
                  child: const Icon(AppIcons.crown, color: Colors.white, size: 26),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.paywallTitle, style: AppTypography.headingSm.copyWith(color: AppColors.onPrimary)),
                      const SizedBox(height: 2),
                      Text(
                        premium ? l10n.paywallAlreadySubscribed : l10n.paywallSubtitle,
                        style: AppTypography.caption.copyWith(color: AppColors.onPrimary.withValues(alpha: 0.78)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Icon(AppIcons.caretRight, color: AppColors.onPrimary.withValues(alpha: 0.78)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
