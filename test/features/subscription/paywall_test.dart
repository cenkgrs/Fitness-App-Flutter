import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:repwise/core/theme/app_theme.dart';
import 'package:repwise/features/auth/presentation/controllers/auth_controller.dart';
import 'package:repwise/features/coach/presentation/screens/ai_chat_screen.dart';
import 'package:repwise/features/settings/domain/settings_repository.dart';
import 'package:repwise/features/settings/presentation/controllers/settings_controller.dart';
import 'package:repwise/features/subscription/domain/plan_pricing.dart';
import 'package:repwise/features/subscription/domain/premium_limits.dart';
import 'package:repwise/features/subscription/presentation/controllers/subscription_gate.dart';
import 'package:repwise/features/subscription/presentation/controllers/subscription_providers.dart';
import 'package:repwise/features/subscription/presentation/screens/paywall_screen.dart';
import 'package:repwise/l10n/app_localizations.dart';
import 'package:repwise/shared/ai/ai_providers.dart';
import 'package:repwise/shared/ai/supabase_ai_chat_service.dart';
import 'package:repwise/core/services/ad_service.dart';
import 'package:repwise/core/widgets/primary_button.dart';
import 'package:repwise/shared/models/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _context = PresentedOfferingContext('default', null, null);

const _yearly = Package(
  r'$rc_annual',
  PackageType.annual,
  StoreProduct('yearly', '', 'Premium yearly', 29.99, r'$29.99', 'USD',
      introductoryPrice: IntroductoryPrice(0, r'$0.00', 'P1W', 1, PeriodUnit.week, 1)),
  _context,
);
const _monthly = Package(
  r'$rc_monthly',
  PackageType.monthly,
  StoreProduct('monthly', '', 'Premium monthly', 4.99, r'$4.99', 'USD'),
  _context,
);

class _FakeSettings implements SettingsRepository {
  @override
  AppSettings getSettings() => const AppSettings();
  @override
  Future<void> saveSettings(AppSettings settings) async {}
}

class _FakeChat implements SupabaseAiChatService {
  int used = 0;
  int rewards = 0;
  bool? lastPremium;

  int _limit(bool isPremium) =>
      isPremium ? premiumChatMessagesPerDay : freeChatMessagesPerDay + rewards * chatMessagesPerAd;
  int get _rewardsLeft => chatAdRewardsPerDay - rewards;

  @override
  Future<List<ChatMessage>> getHistory(String userId) async => const [];

  @override
  Future<ChatReply> sendMessage(String message, {String locale = 'en', bool isPremium = false}) async {
    lastPremium = isPremium;
    final limit = _limit(isPremium);
    final adRewardsLeft = isPremium ? 0 : _rewardsLeft;
    if (used >= limit) return ChatReply(limitReached: true, remainingToday: 0, adRewardsLeft: adRewardsLeft);
    used++;
    return ChatReply(text: 'Reply $used', limitReached: false, remainingToday: limit - used, adRewardsLeft: adRewardsLeft);
  }

  @override
  Future<ChatAdReward> claimAdReward() async {
    final granted = _rewardsLeft > 0;
    if (granted) rewards++;
    return ChatAdReward(granted: granted, remainingToday: _limit(false) - used, adRewardsLeft: _rewardsLeft);
  }
}

class _FakeAds implements AdService {
  _FakeAds(this.result);
  final RewardedResult result;
  int shown = 0;

  @override
  bool get rewardedAvailable => true;
  @override
  Future<bool> loadRewarded() async => result != RewardedResult.unavailable;
  @override
  Future<RewardedResult> showRewarded() async {
    shown++;
    return result;
  }

  @override
  void preloadInterstitial() {}
  @override
  Future<void> showInterstitialIfDue() async {}
}

void main() {
  setUpAll(() async {
    final loader = FontLoader('Manrope');
    for (final f in Directory('assets/fonts').listSync().whereType<File>().where((f) => f.path.contains('Manrope'))) {
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });

  setUp(() => SharedPreferences.setMockInitialValues({'ai_data_consent_local': true}));

  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    String lang = 'en',
    bool premium = false,
    Map<String, int> trials = const {'yearly': 7},
    List<Package> packages = const [_monthly, _yearly],
    _FakeChat? chat,
    AdService? ads,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 667);
    addTearDown(tester.view.reset);
    final router = GoRouter(routes: [
      GoRoute(path: '/', builder: (_, __) => child),
      GoRoute(path: '/premium', builder: (_, __) => const PaywallScreen()),
    ]);
    addTearDown(router.dispose);
    await tester.pumpWidget(ProviderScope(
      key: UniqueKey(),
      overrides: [
        premiumGateEnabledProvider.overrideWithValue(true),
        subscriptionStatusProvider.overrideWith((ref) async => premium),
        subscriptionOfferingsProvider.overrideWith((ref) async => packages),
        trialDaysProvider.overrideWith((ref) async => trials),
        authStateProvider.overrideWith((ref) => Stream.value(null)),
        settingsRepositoryProvider.overrideWithValue(_FakeSettings()),
        aiChatServiceProvider.overrideWithValue(chat),
        if (ads != null) adServiceProvider.overrideWithValue(ads),
      ],
      child: MaterialApp.router(
        theme: AppTheme.light,
        locale: Locale(lang),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ));
    await tester.pumpAndSettle();
  }

  group('pricing', () {
    test('saving, monthly equivalent and order', () {
      expect(yearlySavingPercent(_yearly.storeProduct, _monthly.storeProduct), 49);
      expect(yearlySavingPercent(_yearly.storeProduct, null), isNull);
      expect(monthlyEquivalent(_yearly.storeProduct, 'en'), r'$2.50');
      expect(sortPlans([_monthly, _yearly]), [_yearly, _monthly]);
    });

    test('only free introductory offers count as trials', () {
      expect(offeredTrialDays(_yearly.storeProduct), 7);
      expect(offeredTrialDays(_monthly.storeProduct), isNull);
      final paidIntro = _monthly.storeProduct.copyWith(
        introductoryPrice: const IntroductoryPrice(0.99, r'$0.99', 'P1W', 1, PeriodUnit.week, 1),
      );
      expect(offeredTrialDays(paidIntro), isNull);
    });
  });

  for (final lang in ['en', 'tr', 'de', 'es', 'fr']) {
    testWidgets('paywall fits a small phone and states price and period ($lang)', (tester) async {
      final l10n = lookupAppLocalizations(Locale(lang));
      await pump(tester, const PaywallScreen(), lang: lang);
      expect(tester.takeException(), isNull);
      expect(find.text(l10n.paywallTrialButton(7)), findsOneWidget);
      expect(find.textContaining(l10n.paywallTrialNote(7, l10n.paywallPricePerYear(r'$29.99'))), findsOneWidget);

      await tester.scrollUntilVisible(find.text(l10n.paywallPlanMonthly), 100);
      await tester.ensureVisible(find.text(l10n.paywallPlanMonthly));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.paywallPlanMonthly));
      await tester.pumpAndSettle();
      expect(find.text(l10n.paywallSubscribeButton), findsOneWidget);
      expect(find.textContaining('${l10n.paywallPricePerMonth(r'$4.99')}.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('no trial is promised to someone who already used it', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await pump(tester, const PaywallScreen(), trials: const {});
    expect(find.text(l10n.paywallSubscribeButton), findsOneWidget);
    expect(find.textContaining('free,'), findsNothing);
  });

  testWidgets('without products the paywall says so and offers no purchase', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await pump(tester, const PaywallScreen(), packages: const []);
    await tester.scrollUntilVisible(find.text(l10n.paywallUnavailable), 100);
    expect(find.text(l10n.paywallSubscribeButton), findsNothing);
  });

  testWidgets('the gate stops free users and lets premium users through', (tester) async {
    bool? allowed;
    final probe = Consumer(
      builder: (context, ref, _) => Scaffold(
        body: TextButton(
          onPressed: () async => allowed = await requirePremium(context, ref),
          child: const Text('go'),
        ),
      ),
    );
    await pump(tester, probe);
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    expect(find.byType(PaywallScreen), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(allowed, isFalse);

    await pump(tester, probe, premium: true);
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    expect(allowed, isTrue);
    expect(find.byType(PaywallScreen), findsNothing);
  });

  testWidgets('one photo meal a day is free, then none', (tester) async {
    int? left;
    final probe = Consumer(
      builder: (context, ref, _) {
        left = ref.watch(freePhotosLeftProvider).valueOrNull;
        return Scaffold(body: TextButton(onPressed: () => countFreePhoto(ref), child: const Text('use')));
      },
    );
    await pump(tester, probe);
    expect(left, 1);
    for (final expected in [0, 0]) {
      await tester.tap(find.text('use'));
      await tester.pumpAndSettle();
      expect(left, expected);
    }
    // Yesterday's photos don't count against today.
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    SharedPreferences.setMockInitialValues({
      'free_photo_meals_used_local_${yesterday.year}-${yesterday.month}-${yesterday.day}': 1,
    });
    await pump(tester, probe);
    expect(left, 1);
    await pump(tester, probe, premium: true);
    expect(left, isNull);
  });

  testWidgets('free chat stops after three messages and points to Premium', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    final chat = _FakeChat();
    await pump(tester, const AiChatScreen(), chat: chat);
    for (var i = 1; i <= 3; i++) {
      await tester.enterText(find.byType(TextField), 'Question $i');
      await tester.testTextInput.receiveAction(TextInputAction.send);
      await tester.pumpAndSettle();
      expect(find.text('Reply $i'), findsOneWidget);
    }
    expect(chat.lastPremium, isFalse);
    expect(tester.takeException(), isNull);
    expect(find.text(l10n.aiChatFreeLimitReached(premiumChatMessagesPerDay)), findsOneWidget);
    await tester.tap(find.text(l10n.premiumSeePlans));
    await tester.pumpAndSettle();
    expect(find.byType(PaywallScreen), findsOneWidget);
  });

  testWidgets('a question over the limit goes back to the input', (tester) async {
    final chat = _FakeChat()..used = 3;
    await pump(tester, const AiChatScreen(), chat: chat);
    await tester.enterText(find.byType(TextField), 'One more?');
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, 'One more?');
  });

  testWidgets('premium users chat with the full limit', (tester) async {
    final chat = _FakeChat()..used = 3;
    await pump(tester, const AiChatScreen(), chat: chat, premium: true);
    await tester.enterText(find.byType(TextField), 'Hi');
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pumpAndSettle();
    expect(chat.lastPremium, isTrue);
    expect(find.text('Reply 4'), findsOneWidget);
  });

  Future<void> ask(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField), text);
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pumpAndSettle();
  }

  testWidgets('a video unlocks three more chat messages, twice a day', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    final chat = _FakeChat()..used = 3;
    final ads = _FakeAds(RewardedResult.earned);
    await pump(tester, const AiChatScreen(), chat: chat, ads: ads);
    final watch = find.text(l10n.aiChatWatchAdForMessages(chatMessagesPerAd));

    await ask(tester, 'Over the limit');
    for (var round = 0; round < chatAdRewardsPerDay; round++) {
      expect(watch, findsOneWidget);
      await tester.tap(watch);
      await tester.pumpAndSettle();
      expect(find.text(l10n.aiChatRemainingToday(chatMessagesPerAd)), findsOneWidget);
      expect(tester.widget<TextField>(find.byType(TextField)).enabled, isTrue);
      for (var i = 0; i < chatMessagesPerAd; i++) {
        await ask(tester, 'Question');
      }
      expect(chat.used, 3 + (round + 1) * chatMessagesPerAd);
    }
    expect(ads.shown, chatAdRewardsPerDay);
    expect(watch, findsNothing);
    expect(find.text(l10n.premiumSeePlans), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('closing the video early unlocks nothing', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    final chat = _FakeChat()..used = 3;
    await pump(tester, const AiChatScreen(), chat: chat, ads: _FakeAds(RewardedResult.closedEarly));
    await ask(tester, 'Over the limit');
    await tester.tap(find.text(l10n.aiChatWatchAdForMessages(chatMessagesPerAd)));
    await tester.pumpAndSettle();
    expect(chat.rewards, 0);
    expect(tester.widget<TextField>(find.byType(TextField)).enabled, isFalse);
  });

  testWidgets('no video is offered when there is none to show', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    final ads = _FakeAds(RewardedResult.unavailable);
    await pump(tester, const AiChatScreen(), chat: _FakeChat()..used = 3, ads: ads);
    await ask(tester, 'Over the limit');
    expect(find.text(l10n.aiChatWatchAdForMessages(chatMessagesPerAd)), findsNothing);
    expect(find.text(l10n.premiumSeePlans), findsOneWidget);
  });

  testWidgets('every plan is in view, and only this platform is named', (tester) async {
    for (final (platform, own, other) in [
      (TargetPlatform.iOS, 'App Store', 'Google Play'),
      (TargetPlatform.android, 'Google Play', 'App Store'),
    ]) {
      debugDefaultTargetPlatformOverride = platform;
      await pump(tester, const PaywallScreen());
      expect(find.textContaining(own), findsOneWidget);
      expect(find.textContaining(other), findsNothing);
      for (final price in [r'$29.99', r'$4.99']) {
        final card = find.textContaining(price).first;
        expect(tester.getRect(card).bottom, lessThan(tester.getRect(find.byType(PrimaryButton)).top));
      }
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('no video is offered when ads cannot show', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await pump(tester, const AiChatScreen(), chat: _FakeChat()..used = 3);
    await ask(tester, 'Over the limit');
    expect(find.text(l10n.aiChatWatchAdForMessages(chatMessagesPerAd)), findsNothing);
    expect(find.text(l10n.premiumSeePlans), findsOneWidget);
  });

  testWidgets('a watched video gives back one photo meal, up to the daily cap', (tester) async {
    int? left;
    int? videosLeft;
    final probe = Consumer(
      builder: (context, ref, _) {
        left = ref.watch(freePhotosLeftProvider).valueOrNull;
        return Scaffold(
          body: Column(children: [
            TextButton(onPressed: () => countFreePhoto(ref), child: const Text('use')),
            TextButton(
              onPressed: () async {
                await grantPhotoForAd(ref);
                videosLeft = await photoAdRewardsLeft(ref);
              },
              child: const Text('video'),
            ),
          ]),
        );
      },
    );
    await pump(tester, probe);
    for (var i = 0; i < freePhotoMealsPerDay; i++) {
      await tester.tap(find.text('use'));
      await tester.pumpAndSettle();
    }
    expect(left, 0);
    for (var i = 1; i <= photoAdRewardsPerDay; i++) {
      await tester.tap(find.text('video'));
      await tester.pumpAndSettle();
      expect(left, 1);
      expect(videosLeft, photoAdRewardsPerDay - i);
      await tester.tap(find.text('use'));
      await tester.pumpAndSettle();
      expect(left, 0);
    }
  });
}
