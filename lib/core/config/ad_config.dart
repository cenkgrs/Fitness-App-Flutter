import 'dart:io';

import 'package:flutter/foundation.dart';

/// AdMob wiring. Uses Google's public TEST ad unit IDs by default so the
/// integration can be built/run/tested before a real AdMob account exists —
/// swap [bannerAdUnitId]/[interstitialAdUnitId] (and the AndroidManifest.xml
/// `com.google.android.gms.ads.APPLICATION_ID` meta-data) for the real ones
/// once the account is created. Real ad unit IDs should come from
/// --dart-define, same as the Supabase config, never hardcoded.
class AdConfig {
  // Ad units are per-platform in AdMob: the unsuffixed keys are Android's,
  // the _IOS ones iOS's. A missing iOS unit falls back to the test ID below.
  static const _envBannerIdAndroid = String.fromEnvironment('ADMOB_BANNER_UNIT_ID');
  static const _envInterstitialIdAndroid = String.fromEnvironment('ADMOB_INTERSTITIAL_UNIT_ID');
  static const _envBannerIdIOS = String.fromEnvironment('ADMOB_BANNER_UNIT_ID_IOS');
  static const _envInterstitialIdIOS = String.fromEnvironment('ADMOB_INTERSTITIAL_UNIT_ID_IOS');
  static const _envRewardedIdAndroid = String.fromEnvironment('ADMOB_REWARDED_UNIT_ID');
  static const _envRewardedIdIOS = String.fromEnvironment('ADMOB_REWARDED_UNIT_ID_IOS');

  static String get _envBannerId => Platform.isIOS ? _envBannerIdIOS : _envBannerIdAndroid;

  static bool get isConfigured => _envBannerId.isNotEmpty;

  static String get bannerAdUnitId {
    if (_envBannerId.isNotEmpty) return _envBannerId;
    // Google's shared test banner unit ID — always fills, never real revenue.
    return Platform.isIOS ? 'ca-app-pub-3940256099942544/2934735716' : 'ca-app-pub-3940256099942544/6300978111';
  }

  /// Full-screen units only show in a release build once their real IDs
  /// are supplied: a release would otherwise run Google's test ads, which
  /// earn nothing. Debug and profile builds fall back to the test units.
  static String? get interstitialAdUnitId => _fullScreenUnit(
        Platform.isIOS ? _envInterstitialIdIOS : _envInterstitialIdAndroid,
        test: Platform.isIOS ? 'ca-app-pub-3940256099942544/4411468910' : 'ca-app-pub-3940256099942544/1033173712',
      );

  static String? get rewardedAdUnitId => _fullScreenUnit(
        Platform.isIOS ? _envRewardedIdIOS : _envRewardedIdAndroid,
        test: Platform.isIOS ? 'ca-app-pub-3940256099942544/1712485313' : 'ca-app-pub-3940256099942544/5224354917',
      );

  static String? _fullScreenUnit(String configured, {required String test}) {
    if (configured.isNotEmpty) return configured;
    return kReleaseMode ? null : test;
  }
}
