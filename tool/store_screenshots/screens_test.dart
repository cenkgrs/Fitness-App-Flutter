// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
// Step 1: renders real app screens with the mock athlete's data.
// Run via tool/store_screenshots/run.sh.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:repwise/core/theme/app_icons.dart';
import 'package:repwise/core/theme/app_theme.dart';
import 'package:repwise/core/widgets/notched_nav_bar.dart';
import 'package:repwise/features/auth/presentation/controllers/auth_controller.dart';
import 'package:repwise/features/coach/presentation/screens/ai_chat_screen.dart';
import 'package:repwise/features/home/presentation/screens/home_screen.dart';
import 'package:repwise/features/nutrition/presentation/screens/food_logger_screen.dart';
import 'package:repwise/features/nutrition/presentation/screens/meal_plan_editor_screen.dart';
import 'package:repwise/features/nutrition/presentation/screens/nutrition_screen.dart';
import 'package:repwise/features/nutrition/presentation/widgets/meal_review_sheet.dart';
import 'package:repwise/features/progress/presentation/screens/day_detail_screen.dart';
import 'package:repwise/features/progress/presentation/screens/progress_screen.dart';
import 'package:repwise/features/workouts/presentation/controllers/workout_providers.dart';
import 'package:repwise/features/workouts/presentation/controllers/workout_runner_controller.dart';
import 'package:repwise/features/workouts/presentation/screens/active_workout_screen.dart';
import 'package:repwise/features/workouts/presentation/screens/workout_detail_screen.dart';
import 'package:repwise/l10n/app_localizations.dart';

import 'harness.dart';
import 'mock_data.dart';

/// The app's tab shell around [child], as in MainShell.
Widget _tab(int index, Widget child) => Scaffold(
      body: Builder(builder: (context) {
        final media = MediaQuery.of(context);
        return MediaQuery(
          data: media.copyWith(padding: media.padding.copyWith(bottom: NotchedNavBar.overhang)),
          child: child,
        );
      }),
      bottomNavigationBar: Builder(builder: (context) {
        final l10n = AppLocalizations.of(context)!;
        return NotchedNavBar(
          currentIndex: index,
          onTap: (_) {},
          items: [
            NavBarItem(icon: AppIcons.house, activeIcon: AppIcons.houseFill, label: l10n.navHome),
            NavBarItem(icon: AppIcons.barbell, activeIcon: AppIcons.barbellFill, label: l10n.navWorkouts),
            NavBarItem(icon: AppIcons.forkKnife, activeIcon: AppIcons.forkKnifeFill, label: l10n.navNutrition),
            NavBarItem(icon: AppIcons.chartLineUp, activeIcon: AppIcons.chartLineUpFill, label: l10n.navProgress),
            NavBarItem(icon: AppIcons.user, activeIcon: AppIcons.userFill, label: l10n.navProfile),
          ],
        );
      }),
    );

/// Stands in for the screen the user came from, with the account loaded.
class _Preload extends ConsumerWidget {
  const _Preload();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(authStateProvider);
    return const SizedBox();
  }
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 25; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<ProviderContainer> _open(WidgetTester tester, Widget screen, {bool pushed = false, bool history = false}) async {
  tester.view.devicePixelRatio = pixelRatio;
  tester.view.physicalSize = phoneSize * pixelRatio;
  tester.view.padding = const FakeViewPadding(top: 62 * pixelRatio, bottom: 34 * pixelRatio);
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: '/base',
    routes: [
      GoRoute(
        path: '/base',
        builder: (_, __) => pushed ? const Scaffold(body: _Preload()) : screen,
        routes: [GoRoute(path: 'screen', builder: (_, __) => screen)],
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(ProviderScope(
    overrides: storeOverrides(history: history),
    child: RepaintBoundary(
      key: captureKey,
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light.copyWith(platform: TargetPlatform.iOS),
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  ));
  await _settle(tester);
  if (pushed) {
    router.go('/base/screen');
    await _settle(tester);
  }
  return ProviderScope.containerOf(tester.element(find.byType(Scaffold).first));
}

Future<void> _save(WidgetTester tester, String name) => capture(tester, '$rawDir/$name.png');

void main() {
  setUpAll(loadAppFonts);
  setUp(() {
    // The workout screen keeps the display awake; there is no display here.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMessageHandler(
      'dev.flutter.pigeon.wakelock_plus_platform_interface.WakelockPlusApi.toggle',
      (_) async => const StandardMessageCodec().encodeMessage(<Object?>[null]),
    );
  });

  testWidgets('home', (tester) async {
    await _open(tester, _tab(0, const HomeScreen()));
    await _save(tester, 'home');
  });

  testWidgets('plan', (tester) async {
    await _open(tester, _tab(1, WorkoutDetailScreen(dayId: workoutDay.id)), pushed: true);
    await _save(tester, 'plan');
  });

  testWidgets('photo meal', (tester) async {
    await _open(tester, const FoodLoggerScreen(mealType: 'dinner'), pushed: true);
    showMealReviewSheet(tester.element(find.byType(FoodLoggerScreen)), photoEntries);
    await _settle(tester);
    await _save(tester, 'photo');
  });

  testWidgets('live workout', (tester) async {
    final container = await _open(tester, ActiveWorkoutScreen(dayId: workoutDay.id));
    final provider = find.byType(ActiveWorkoutScreen);
    expect(provider, findsOneWidget);
    final plan = await container.read(progressionPlanProvider(workoutDay.id).future);
    final runner = container.read(workoutRunnerProvider(plan!.day).notifier);
    // Squats done, two bench sets in, resting before the third.
    for (var i = 0; i < 6; i++) {
      final s = runner.state;
      runner.completeSet(actualWeight: s.draftWeightKg, actualReps: s.draftReps);
      if (i < 5) runner.skipRest();
    }
    runner.state = runner.state.copyWith(
      elapsed: const Duration(minutes: 21, seconds: 34),
      restRemaining: const Duration(seconds: 62),
    );
    await _settle(tester);
    await _save(tester, 'live');
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('nutrition', (tester) async {
    await _open(tester, _tab(2, const NutritionScreen()));
    await _save(tester, 'nutrition');
  });

  testWidgets('coach', (tester) async {
    await _open(tester, const AiChatScreen(), pushed: true);
    await _save(tester, 'coach');
  });

  testWidgets('weight', (tester) async {
    await _open(tester, _tab(3, const ProgressScreen()));
    await tester.tap(find.text('Weight'));
    await _settle(tester);
    await _save(tester, 'weight');
  });

  testWidgets('activity', (tester) async {
    await _open(tester, _tab(3, const ProgressScreen()));
    await tester.tap(find.text('Activity'));
    await _settle(tester);
    await _save(tester, 'activity');
  });

  testWidgets('consistency', (tester) async {
    await _open(tester, _tab(3, const ProgressScreen()), history: true);
    await _save(tester, 'consistency');
  });

  testWidgets('day', (tester) async {
    await _open(tester, _tab(3, DayDetailScreen(date: daysAgo(2))), pushed: true, history: true);
    await _save(tester, 'day_workout');
    await tester.tap(find.text('Nutrition').first);
    await _settle(tester);
    await _save(tester, 'day_nutrition');
  });

  testWidgets('meal plan', (tester) async {
    await _open(tester, _tab(2, const MealPlanEditorScreen(planId: 'mp')), pushed: true);
    await _save(tester, 'meal_plan');
  });
}
