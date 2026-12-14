import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'subscription_providers.dart';

/// Returns true if the caller may proceed with a premium (AI) feature.
///
/// While RevenueCat isn't configured ([premiumGateEnabledProvider] is
/// false), this always allows the feature through: there's no paywall to
/// send anyone to. Otherwise free users see the paywall, and carry on with
/// what they were doing if they subscribe there.
Future<bool> requirePremium(BuildContext context, WidgetRef ref) async {
  if (!ref.read(premiumGateEnabledProvider)) return true;
  if (await ref.read(subscriptionStatusProvider.future)) return true;
  if (!context.mounted) return false;
  return await context.push<bool>('/premium') ?? false;
}
