import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../config/ad_config.dart';
import 'ads_consent.dart';

/// Full-screen ads: an interstitial at natural breaks and rewarded videos
/// the user chooses to watch. Screens go through [adServiceProvider] so
/// tests can swap in a fake instead of the AdMob SDK.
abstract class AdService {
  /// Whether a rewarded video can be offered at all (consent given and a
  /// unit configured). It may still fail to fill when shown.
  bool get rewardedAvailable;

  /// Loads a rewarded video ahead of time and says whether there is one, so
  /// it's only offered when it can be shown, and starts at once on tap.
  Future<bool> loadRewarded();

  /// Shows a rewarded video and says how it went.
  Future<RewardedResult> showRewarded();

  /// Loads an interstitial ahead of the break it will be shown at.
  void preloadInterstitial();

  /// Shows the preloaded interstitial unless one was shown in the last
  /// [interstitialGap]; finishes once it is closed.
  Future<void> showInterstitialIfDue();
}

enum RewardedResult {
  /// Watched to the end: grant the reward.
  earned,

  /// Closed before the reward.
  closedEarly,

  /// No video to show (no fill, offline, no consent).
  unavailable,
}

/// Never more than one interstitial within this window.
const interstitialGap = Duration(minutes: 10);

/// A loaded full-screen ad expires after an hour.
const _adLifetime = Duration(minutes: 55);

final adServiceProvider = Provider<AdService>((ref) => AdMobAdService());

class AdMobAdService implements AdService {
  InterstitialAd? _interstitial;
  DateTime? _interstitialLoadedAt;
  bool _interstitialLoading = false;
  DateTime? _lastInterstitialShown;

  RewardedAd? _rewarded;
  DateTime? _rewardedLoadedAt;
  Completer<RewardedAd?>? _rewardedLoading;

  @override
  bool get rewardedAvailable => AdsConsent.ready.value && AdConfig.rewardedAdUnitId != null;

  @override
  Future<bool> loadRewarded() async {
    if (!rewardedAvailable) return false;
    return await _loadRewarded().timeout(const Duration(seconds: 10), onTimeout: () => null) != null;
  }

  Future<RewardedAd?> _loadRewarded() {
    final loaded = _rewarded;
    if (loaded != null && DateTime.now().difference(_rewardedLoadedAt!) < _adLifetime) {
      return Future.value(loaded);
    }
    _rewarded = null;
    loaded?.dispose();
    final pending = _rewardedLoading;
    if (pending != null) return pending.future;

    final completer = _rewardedLoading = Completer<RewardedAd?>();
    RewardedAd.load(
      adUnitId: AdConfig.rewardedAdUnitId!,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewarded = ad;
          _rewardedLoadedAt = DateTime.now();
          _rewardedLoading = null;
          completer.complete(ad);
        },
        onAdFailedToLoad: (_) {
          _rewardedLoading = null;
          completer.complete(null);
        },
      ),
    );
    return completer.future;
  }

  @override
  Future<RewardedResult> showRewarded() async {
    if (!rewardedAvailable) return RewardedResult.unavailable;
    final ad = await _loadRewarded().timeout(const Duration(seconds: 15), onTimeout: () => null);
    if (ad == null) return RewardedResult.unavailable;
    _rewarded = null;

    var earned = false;
    final closed = Completer<void>();
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        closed.complete();
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        ad.dispose();
        closed.complete();
      },
    );
    try {
      await ad.show(onUserEarnedReward: (_, __) => earned = true);
    } catch (_) {
      return RewardedResult.unavailable;
    }
    await closed.future;
    return earned ? RewardedResult.earned : RewardedResult.closedEarly;
  }

  @override
  void preloadInterstitial() {
    final unit = AdConfig.interstitialAdUnitId;
    if (!AdsConsent.ready.value || unit == null || _interstitialLoading) return;
    final loaded = _interstitial;
    if (loaded != null) {
      if (DateTime.now().difference(_interstitialLoadedAt!) < _adLifetime) return;
      _interstitial = null;
      loaded.dispose();
    }
    _interstitialLoading = true;
    InterstitialAd.load(
      adUnitId: unit,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitial = ad;
          _interstitialLoadedAt = DateTime.now();
          _interstitialLoading = false;
        },
        onAdFailedToLoad: (_) => _interstitialLoading = false,
      ),
    );
  }

  @override
  Future<void> showInterstitialIfDue() async {
    final ad = _interstitial;
    final last = _lastInterstitialShown;
    if (ad == null || (last != null && DateTime.now().difference(last) < interstitialGap)) return;
    if (DateTime.now().difference(_interstitialLoadedAt!) >= _adLifetime) {
      preloadInterstitial();
      return;
    }
    _interstitial = null;

    final closed = Completer<void>();
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        closed.complete();
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        ad.dispose();
        closed.complete();
      },
    );
    _lastInterstitialShown = DateTime.now();
    try {
      await ad.show();
      await closed.future;
    } catch (e) {
      debugPrint('Interstitial failed: $e');
    }
  }
}
