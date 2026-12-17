import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/core/widgets/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:repwise/core/theme/app_theme.dart';
import 'package:repwise/features/auth/presentation/controllers/auth_controller.dart';
import 'package:repwise/features/coach/presentation/screens/ai_chat_screen.dart';
import 'package:repwise/features/goals/presentation/controllers/goal_providers.dart';
import 'package:repwise/features/settings/domain/settings_repository.dart';
import 'package:repwise/features/settings/presentation/controllers/settings_controller.dart';
import 'package:repwise/features/settings/presentation/screens/privacy_policy_screen.dart';
import 'package:repwise/features/settings/presentation/screens/settings_screen.dart';
import 'package:repwise/features/subscription/presentation/controllers/subscription_providers.dart';
import 'package:repwise/l10n/app_localizations.dart';
import 'package:repwise/shared/ai/ai_providers.dart';
import 'package:repwise/shared/ai/ai_workout_coach.dart';
import 'package:repwise/shared/ai/supabase_ai_chat_service.dart';
import 'package:repwise/shared/ai/supabase_ai_workout_coach.dart';
import 'package:repwise/shared/models/models.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show SupabaseClient;

class _FakeSettings implements SettingsRepository {
  @override
  AppSettings getSettings() => const AppSettings();
  @override
  Future<void> saveSettings(AppSettings settings) async {}
}

class _FakeCoach implements AIWorkoutCoach {
  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

class _FakeChat implements SupabaseAiChatService {
  final sent = <String>[];
  @override
  Future<List<ChatMessage>> getHistory(String userId) async => const [];
  @override
  Future<ChatReply> sendMessage(String message, {String locale = 'en', bool isPremium = false}) async {
    sent.add(message);
    return const ChatReply(text: 'Sure', limitReached: false, remainingToday: 2);
  }

  @override
  Future<ChatAdReward> claimAdReward() => throw UnimplementedError();
}

void main() {
  setUpAll(() async {
    final loader = FontLoader('Manrope');
    for (final f in Directory('assets/fonts').listSync().whereType<File>().where((f) => f.path.contains('Manrope'))) {
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });

  late _FakeChat chat;
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    chat = _FakeChat();
  });

  Future<void> pump(WidgetTester tester, Widget child, {String lang = 'en'}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 667);
    addTearDown(tester.view.reset);
    final router = GoRouter(routes: [
      GoRoute(path: '/', builder: (_, __) => child),
      GoRoute(path: '/privacy-policy', builder: (_, __) => const PrivacyPolicyScreen()),
    ]);
    addTearDown(router.dispose);
    await tester.pumpWidget(ProviderScope(
      key: UniqueKey(),
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(null)),
        premiumGateEnabledProvider.overrideWithValue(false),
        settingsRepositoryProvider.overrideWithValue(_FakeSettings()),
        activeGoalProvider.overrideWith((ref) async => null),
        aiChatServiceProvider.overrideWithValue(chat),
        aiWorkoutCoachProvider.overrideWithValue(_FakeCoach()),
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

  Future<void> send(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField), text);
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pumpAndSettle();
  }

  testWidgets('nothing is sent until the user agrees, and it is asked once', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await pump(tester, const AiChatScreen());

    await send(tester, 'Hello');
    expect(find.text(l10n.aiConsentTitle), findsOneWidget);
    expect(chat.sent, isEmpty);
    await tester.tap(find.text(l10n.aiConsentDecline));
    await tester.pumpAndSettle();
    expect(chat.sent, isEmpty);
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, 'Hello');

    await send(tester, 'Hello');
    await tester.tap(find.text(l10n.aiConsentAllow));
    await tester.pumpAndSettle();
    expect(chat.sent, ['Hello']);

    await send(tester, 'Again');
    expect(find.text(l10n.aiConsentTitle), findsNothing);
    expect(chat.sent, ['Hello', 'Again']);
  });

  for (final lang in ['en', 'tr', 'de', 'es', 'fr']) {
    testWidgets('consent dialog fits a small phone and links the policy ($lang)', (tester) async {
      final l10n = lookupAppLocalizations(Locale(lang));
      await pump(tester, const AiChatScreen(), lang: lang);
      await send(tester, 'Hello');
      expect(tester.takeException(), isNull);
      expect(find.text(l10n.aiConsentAllow), findsOneWidget);

      await tester.ensureVisible(find.text(l10n.settingsPrivacyPolicy));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.settingsPrivacyPolicy));
      await tester.pumpAndSettle();
      expect(find.byType(PrivacyPolicyScreen).hitTestable(), findsOneWidget);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.text(l10n.aiConsentAllow).hitTestable(), findsOneWidget);
    });
  }

  testWidgets('settings turns sharing on through the dialog and off at once', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await pump(tester, const SettingsScreen());
    final tile = find.widgetWithText(IconRow, l10n.settingsAiConsent);
    await tester.scrollUntilVisible(tile, 200, scrollable: find.byType(Scrollable).first, maxScrolls: 20);
    await tester.pumpAndSettle();
    bool value() => tester.widget<Switch>(find.descendant(of: tile, matching: find.byType(Switch))).value;
    Future<bool?> stored() async => (await SharedPreferences.getInstance()).getBool('ai_data_consent_local');

    expect(value(), isFalse);
    await tester.tap(tile);
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.aiConsentAllow));
    await tester.pumpAndSettle();
    expect(value(), isTrue);
    expect(await stored(), isTrue);

    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(value(), isFalse);
    expect(await stored(), isFalse);
  });

  test("the AI program request leaves out the user's name and id", () async {
    late Map<String, dynamic> body;
    final client = SupabaseClient('http://localhost', 'k', httpClient: MockClient((request) async {
      body = jsonDecode(request.body) as Map<String, dynamic>;
      return http.Response(jsonEncode({'name': 'Plan', 'days': []}), 200,
          headers: {'content-type': 'application/json'}, request: request);
    }));
    const profile = UserProfile(
      userId: 'secret-id',
      name: 'Secret Name',
      age: 28,
      heightCm: 180,
      weightKg: 80,
      gender: Gender.male,
      fitnessLevel: FitnessLevel.intermediate,
      primaryGoal: PrimaryGoal.buildMuscle,
      targetWeightKg: 78,
      workoutDaysPerWeek: 4,
      workoutDurationMinutes: 60,
      workoutLocation: WorkoutLocation.gym,
      availableEquipment: [],
      activityLevel: ActivityLevel.moderatelyActive,
      nutritionPreference: NutritionPreference.standard,
    );
    final program = await SupabaseAIWorkoutCoach(client).generateWorkoutPlan(profile);
    expect(program.userId, 'secret-id');
    expect(jsonEncode(body), isNot(contains('secret-id')));
    expect(jsonEncode(body), isNot(contains('Secret Name')));
    expect((body['profile'] as Map)['age'], 28);
  });
}
