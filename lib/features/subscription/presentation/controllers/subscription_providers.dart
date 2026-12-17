import 'dart:io';
import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/config/revenuecat_config.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../domain/plan_pricing.dart';
import '../../domain/premium_limits.dart';

/// Whether there's a real paywall to send anyone to. Without RevenueCat
/// keys every feature is open.
final premiumGateEnabledProvider = Provider<bool>((ref) => RevenueCatConfig.isConfigured);

/// Whether the current user has the premium entitlement (ad-free + AI
/// features). Always false when RevenueCat isn't configured yet — see
/// RevenueCatConfig — so the app runs fully in "free" mode until real
/// API keys are supplied.
///
/// It follows the signed-in account: switching accounts re-reads the
/// status, and RevenueCat is pointed at the new account first, so one
/// account's subscription never shows up under another.
final subscriptionStatusProvider = FutureProvider<bool>((ref) async {
  if (!RevenueCatConfig.isConfigured) return false;
  final userId = (await ref.watch(authStateProvider.future))?.id;
  try {
    final info = await _customerInfoFor(userId);
    return info.entitlements.active.containsKey(RevenueCatConfig.premiumEntitlementId);
  } catch (_) {
    return false;
  }
});

/// RevenueCat's view of [userId], switching its identity first if it is
/// still on another account (or on a signed-out one).
Future<CustomerInfo> _customerInfoFor(String? userId) async {
  if (userId == null) {
    return await Purchases.isAnonymous ? Purchases.getCustomerInfo() : Purchases.logOut();
  }
  if (await Purchases.appUserID != userId) return (await Purchases.logIn(userId)).customerInfo;
  return Purchases.getCustomerInfo();
}

/// Available subscription packages to show on the paywall. Empty when
/// RevenueCat isn't configured, or if the dashboard has no offerings yet.
final subscriptionOfferingsProvider = FutureProvider<List<Package>>((ref) async {
  if (!RevenueCatConfig.isConfigured) return const [];
  try {
    final offerings = await Purchases.getOfferings();
    return offerings.current?.availablePackages ?? const [];
  } catch (_) {
    return const [];
  }
});

/// Free-trial days this user can still claim, by product id. Promising a
/// trial to someone who has already used one would be a false price, so on
/// iOS only products the store reports as eligible are listed. (Google
/// Play leaves ineligible offers out by itself.)
final trialDaysProvider = FutureProvider<Map<String, int>>((ref) async {
  final packages = await ref.watch(subscriptionOfferingsProvider.future);
  final offered = {
    for (final p in packages)
      if (offeredTrialDays(p.storeProduct) case final days?) p.storeProduct.identifier: days,
  };
  if (offered.isEmpty || !Platform.isIOS) return offered;
  try {
    final eligibility = await Purchases.checkTrialOrIntroductoryPriceEligibility(offered.keys.toList());
    return {
      for (final MapEntry(:key, :value) in offered.entries)
        if (eligibility[key]?.status == IntroEligibilityStatus.introEligibilityStatusEligible) key: value,
    };
  } catch (_) {
    return const {};
  }
});

String _dayKey(DateTime day) => '${day.year}-${day.month}-${day.day}';

String _freePhotosKey(String? userId) => 'free_photo_meals_used_${userId ?? 'local'}_${_dayKey(DateTime.now())}';

/// Photo meals a free user has left today; null when there's no limit
/// (premium, or no paywall configured). Refresh it before acting on it:
/// the app may have been open since yesterday.
final freePhotosLeftProvider = FutureProvider<int?>((ref) async {
  if (!ref.watch(premiumGateEnabledProvider)) return null;
  final userFuture = ref.watch(authStateProvider.future);
  if (await ref.watch(subscriptionStatusProvider.future)) return null;
  final userId = (await userFuture)?.id;
  final prefs = await SharedPreferences.getInstance();
  return max(0, freePhotoMealsPerDay - (prefs.getInt(_freePhotosKey(userId)) ?? 0));
});

/// Counts one successful photo meal against today's free ones and returns
/// how many are left.
Future<int?> countFreePhoto(WidgetRef ref) async {
  final key = _freePhotosKey((await ref.read(authStateProvider.future))?.id);
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt(key, (prefs.getInt(key) ?? 0) + 1);
  ref.invalidate(freePhotosLeftProvider);
  return ref.read(freePhotosLeftProvider.future);
}

String _photoAdRewardsKey(String? userId, DateTime day) =>
    'photo_ad_rewards_${userId ?? 'local'}_${_dayKey(day)}';

/// Rewarded videos a free user can still watch today for another photo meal.
Future<int> photoAdRewardsLeft(WidgetRef ref) async {
  final userId = (await ref.read(authStateProvider.future))?.id;
  final prefs = await SharedPreferences.getInstance();
  return max(0, photoAdRewardsPerDay - (prefs.getInt(_photoAdRewardsKey(userId, DateTime.now())) ?? 0));
}

/// Hands back one free photo meal for a rewarded video the user watched.
Future<void> grantPhotoForAd(WidgetRef ref) async {
  final userId = (await ref.read(authStateProvider.future))?.id;
  final prefs = await SharedPreferences.getInstance();
  final rewardsKey = _photoAdRewardsKey(userId, DateTime.now());
  await prefs.setInt(rewardsKey, (prefs.getInt(rewardsKey) ?? 0) + 1);
  final usedKey = _freePhotosKey(userId);
  await prefs.setInt(usedKey, max(0, (prefs.getInt(usedKey) ?? 0) - 1));
  ref.invalidate(freePhotosLeftProvider);
}
