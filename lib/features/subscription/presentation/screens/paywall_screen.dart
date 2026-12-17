import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/platform_names.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/plan_pricing.dart';
import '../../domain/premium_limits.dart';
import '../controllers/subscription_providers.dart';
import '../../../../core/theme/app_icons.dart';

/// What Premium includes, the plans with their full price and period, and
/// the purchase button. Pops with true once the user is subscribed, so the
/// feature that opened it can carry on.
class PaywallScreen extends ConsumerStatefulWidget {
  const PaywallScreen({super.key});

  @override
  ConsumerState<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends ConsumerState<PaywallScreen> {
  bool _busy = false;
  String? _selectedId;

  void _finishSubscribed(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    if (context.canPop()) context.pop(true);
  }

  Future<void> _purchase(Package package) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      await Purchases.purchasePackage(package);
      ref.invalidate(subscriptionStatusProvider);
      final isPremium = await ref.read(subscriptionStatusProvider.future);
      if (mounted && isPremium) _finishSubscribed(l10n.paywallWelcome);
    } catch (e) {
      // Backing out of the store's sheet isn't a failure worth a message.
      final cancelled =
          e is PlatformException && PurchasesErrorHelper.getErrorCode(e) == PurchasesErrorCode.purchaseCancelledError;
      if (mounted && !cancelled) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.paywallPurchaseFailed)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _restore() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      await Purchases.restorePurchases();
      ref.invalidate(subscriptionStatusProvider);
      final isPremium = await ref.read(subscriptionStatusProvider.future);
      if (!mounted) return;
      if (isPremium) {
        _finishSubscribed(l10n.paywallRestoreSuccess);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.paywallRestoreNone)));
      }
    } catch (_) {
      // Silently ignore — restore failing (e.g. offline) isn't worth a
      // scary error for what's essentially a best-effort action.
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final statusAsync = ref.watch(subscriptionStatusProvider);

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: statusAsync.when(
          loading: () => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
          error: (e, st) => Center(child: Text(l10n.genericError(e.toString()))),
          data: (isPremium) => isPremium
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.screenMargin),
                    child: Text(l10n.paywallAlreadySubscribed,
                        style: AppTypography.headingSm, textAlign: TextAlign.center),
                  ),
                )
              : _buildOffer(context, l10n),
        ),
      ),
    );
  }

  Widget _buildOffer(BuildContext context, AppLocalizations l10n) {
    final offeringsAsync = ref.watch(subscriptionOfferingsProvider);
    final trials = ref.watch(trialDaysProvider).valueOrNull ?? const <String, int>{};
    final plans = sortPlans(offeringsAsync.valueOrNull ?? const []);
    final selected = plans.where((p) => p.identifier == _selectedId).firstOrNull ?? plans.firstOrNull;
    final monthly = plans.where((p) => p.packageType == PackageType.monthly).firstOrNull;
    final selectedTrial = selected == null ? null : trials[selected.storeProduct.identifier];

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(AppSpacing.screenMargin, 0, AppSpacing.screenMargin, AppSpacing.lg),
            children: [
              const Wordmark(size: 32, suffix: 'Premium'),
              const SizedBox(height: AppSpacing.sm),
              Text(l10n.paywallSubtitle, style: AppTypography.bodyLg.copyWith(color: AppColors.textSecondary)),
              const SizedBox(height: AppSpacing.lg),
              _FeatureRow(icon: AppIcons.camera, label: l10n.paywallFeaturePhoto),
              _FeatureRow(icon: AppIcons.forkKnife, label: l10n.paywallFeatureAiMeals),
              _FeatureRow(icon: AppIcons.barbell, label: l10n.paywallFeatureAiWorkouts),
              _FeatureRow(icon: AppIcons.calendarCheck, label: l10n.paywallFeatureWeeklyReview),
              _FeatureRow(
                icon: AppIcons.chatCircleText,
                label: l10n.paywallFeatureChat(premiumChatMessagesPerDay, freeChatMessagesPerDay),
              ),
              _FeatureRow(icon: AppIcons.prohibit, label: l10n.paywallFeatureNoAds),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.screenMargin, AppSpacing.sm, AppSpacing.screenMargin, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (offeringsAsync.isLoading)
                const Center(child: CircularProgressIndicator(color: AppColors.primary))
              else if (plans.isEmpty)
                Text(l10n.paywallUnavailable, style: AppTypography.bodyMd)
              else
                // Side by side and fixed above the button, so every plan is in
                // view however long the feature list runs.
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final (i, plan) in plans.indexed) ...[
                        if (i > 0) const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _PlanCard(
                            plan: plan,
                            selected: plan == selected,
                            savingPercent: plan.packageType == PackageType.annual
                                ? yearlySavingPercent(plan.storeProduct, monthly?.storeProduct)
                                : null,
                            onTap: _busy ? null : () => setState(() => _selectedId = plan.identifier),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              const SizedBox(height: AppSpacing.md),
              if (selected != null) ...[
                PrimaryButton(
                  label: selectedTrial != null ? l10n.paywallTrialButton(selectedTrial) : l10n.paywallSubscribeButton,
                  isLoading: _busy,
                  onPressed: () => _purchase(selected),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  [
                    if (selectedTrial != null)
                      l10n.paywallTrialNote(selectedTrial, _priceWithPeriod(l10n, selected))
                    else
                      '${_priceWithPeriod(l10n, selected)}.',
                    l10n.paywallAutoRenewNote(storeName),
                  ].join(' '),
                  style: AppTypography.caption,
                  textAlign: TextAlign.center,
                ),
              ],
              Wrap(
                alignment: WrapAlignment.center,
                children: [
                  TextButton(
                    onPressed: _busy ? null : _restore,
                    child: Text(l10n.paywallRestoreButton, style: AppTypography.caption),
                  ),
                  TextButton(
                    onPressed: () => launchUrl(
                      Uri.parse('https://www.apple.com/legal/internet-services/itunes/dev/stdeula/'),
                      mode: LaunchMode.inAppBrowserView,
                    ),
                    child: Text(l10n.paywallTerms, style: AppTypography.caption),
                  ),
                  TextButton(
                    onPressed: () => context.push('/privacy-policy'),
                    child: Text(l10n.settingsPrivacyPolicy, style: AppTypography.caption),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The full renewal price with its period ("$29.99 / year"), which Apple
/// requires on the sign-up screen.
String _priceWithPeriod(AppLocalizations l10n, Package plan) {
  final price = plan.storeProduct.priceString;
  return switch (plan.packageType) {
    PackageType.annual => l10n.paywallPricePerYear(price),
    PackageType.monthly => l10n.paywallPricePerMonth(price),
    PackageType.weekly => l10n.paywallPricePerWeek(price),
    _ => price,
  };
}

class _PlanCard extends StatelessWidget {
  final Package plan;
  final bool selected;
  final int? savingPercent;
  final VoidCallback? onTap;

  const _PlanCard({required this.plan, required this.selected, required this.savingPercent, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final title = switch (plan.packageType) {
      PackageType.annual => l10n.paywallPlanYearly,
      PackageType.monthly => l10n.paywallPlanMonthly,
      PackageType.weekly => l10n.paywallPlanWeekly,
      _ => plan.storeProduct.title,
    };
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? AppColors.primarySoft : AppColors.surface1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: BorderSide(color: selected ? AppColors.primary : AppColors.surfaceBorder, width: selected ? 2 : 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: AppSpacing.sm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(title, style: AppTypography.bodyMd),
                    if (savingPercent != null)
                      Text(
                        l10n.paywallSave(savingPercent!),
                        style: AppTypography.caption.copyWith(color: AppColors.primary),
                      ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(_priceWithPeriod(l10n, plan), style: AppTypography.headingSm),
                if (plan.packageType == PackageType.annual)
                  Text(
                    l10n.paywallMonthlyEquivalent(
                      monthlyEquivalent(plan.storeProduct, Localizations.localeOf(context).toString()),
                    ),
                    style: AppTypography.caption,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FeatureRow({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 22),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: Text(label, style: AppTypography.bodyLg)),
        ],
      ),
    );
  }
}
