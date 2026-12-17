import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/config/revenuecat_config.dart';
import 'core/config/supabase_config.dart';
import 'core/providers/home_widget_sync.dart';
import 'core/providers/notification_scheduler.dart';
import 'core/providers/remote_sync.dart';
import 'core/routing/app_router.dart';
import 'core/services/notification_service.dart';
import 'core/providers/health_providers.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/controllers/auth_controller.dart';
import 'features/settings/presentation/controllers/settings_controller.dart';
import 'features/settings/presentation/screens/credits_screen.dart';
import 'l10n/app_localizations.dart';
import 'shared/services/local_storage_service.dart';
import 'core/utils/haptics_helper.dart';
import 'core/services/ads_consent.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  registerFontLicenses();
  // Dark status bar icons everywhere, including screens without an app bar.
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
  await LocalStorageService.init();

  // No-op (throws, caught below) until google-services.json is added —
  // see android/app/build.gradle.kts's conditional plugin application.
  var crashlyticsReady = false;
  try {
    await Firebase.initializeApp();
    crashlyticsReady = true;
  } catch (_) {
    // Firebase not configured yet — run without crash reporting.
  }
  if (crashlyticsReady) {
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  }

  await NotificationService.init();
  unawaited(NotificationService.requestPermission());
  if (RevenueCatConfig.isConfigured) {
    await Purchases.configure(PurchasesConfiguration(RevenueCatConfig.apiKey));
  }
  // Guarded so the app still runs (against local/mock repositories) before
  // Supabase credentials are provided via --dart-define.
  if (SupabaseConfig.isConfigured) {
    await Supabase.initialize(
      url: SupabaseConfig.url,
      publishableKey: SupabaseConfig.anonKey,
    );
    // A persisted session means this is a returning user — pull their real
    // profile/settings into the local cache before the router (which reads
    // that cache synchronously) ever renders, so a reinstall/new device
    // doesn't briefly look like a brand-new account.
    final userId = Supabase.instance.client.auth.currentSession?.user.id;
    if (userId != null) {
      await syncProfileAndSettingsFromRemote(
        client: Supabase.instance.client,
        storage: LocalStorageService(),
        userId: userId,
      );
    }
  }
  runApp(const ProviderScope(child: GainStackApp()));
  // Consent prompts need a visible, active app, so they run once the first
  // frame is up rather than during startup.
  WidgetsBinding.instance.addPostFrameCallback((_) {
    Future.delayed(const Duration(milliseconds: 600), AdsConsent.gatherAndStartAds);
  });
}

class GainStackApp extends ConsumerWidget {
  const GainStackApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(authSyncProvider);
    ref.watch(notificationSchedulerProvider);
    ref.watch(homeWidgetSyncProvider);
    ref.watch(healthRefreshProvider);
    final router = ref.watch(routerProvider);
    final settings = ref.watch(settingsControllerProvider);
    final languageCode = settings.languageCode;
    HapticsHelper.enabled = settings.hapticsEnabled;

    return MaterialApp.router(
      title: 'GainStack',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      themeMode: ThemeMode.light,
      routerConfig: router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      // English first: the fallback when the device locale isn't Turkish.
      supportedLocales: AppLocalizations.supportedLocales,
      // 'system' (the default) omits `locale:` entirely so Flutter's own
      // locale resolution matches the device locale against
      // supportedLocales — an explicit 'en'/'tr' forces that choice
      // regardless of device locale.
      locale: languageCode == 'system' ? null : Locale(languageCode),
    );
  }
}
