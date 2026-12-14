import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:repwise/core/theme/app_theme.dart';
import 'package:repwise/features/auth/presentation/controllers/auth_controller.dart';
import 'package:repwise/features/goals/data/daily_goal_repositories.dart';
import 'package:repwise/features/goals/presentation/controllers/daily_goal_providers.dart';
import 'package:repwise/features/goals/presentation/controllers/goal_providers.dart';
import 'package:repwise/features/home/presentation/widgets/daily_goals_card.dart';
import 'package:repwise/features/progress/domain/day_metrics.dart';
import 'package:repwise/features/progress/presentation/controllers/progress_providers.dart';
import 'package:repwise/features/progress/presentation/widgets/activity_history_tab.dart';
import 'package:repwise/features/settings/domain/settings_repository.dart';
import 'package:repwise/features/settings/presentation/controllers/settings_controller.dart';
import 'package:repwise/features/workouts/presentation/controllers/workout_providers.dart';
import 'package:repwise/l10n/app_localizations.dart';
import 'package:repwise/shared/models/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeSettings implements SettingsRepository {
  @override
  AppSettings getSettings() => const AppSettings();
  @override
  Future<void> saveSettings(AppSettings settings) async {}
}

DateTime _today() {
  final n = DateTime.now();
  return DateTime(n.year, n.month, n.day);
}

List<DayMetrics> _history(int n, {bool health = true}) => [
      for (var i = 0; i < n; i++)
        DayMetrics(
          date: DateTime(_today().year, _today().month, _today().day - (n - 1 - i)),
          steps: health ? (i == n - 1 ? 5000 : 9000) : null,
          activeKcal: health ? 300 : null,
          eatenKcal: 2300,
          proteinG: i == n - 1 ? 90 : 170,
          waterMl: i == n - 1 ? 2600 : 2600,
          mealsLogged: 3,
          workedOut: true,
        ),
    ];

void main() {
  setUpAll(() async {
    final loader = FontLoader('Manrope');
    for (final f in Directory('assets/fonts').listSync().whereType<File>().where((f) => f.path.contains('Manrope'))) {
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });

  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> pump(WidgetTester tester, Widget child, {String lang = 'en', bool health = true}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 1400);
    addTearDown(tester.view.reset);
    final router = GoRouter(routes: [GoRoute(path: '/', builder: (_, __) => Scaffold(body: ListView(children: [child])))]);
    addTearDown(router.dispose);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(null)),
        settingsRepositoryProvider.overrideWithValue(_FakeSettings()),
        dailyGoalRepositoryProvider.overrideWithValue(LocalDailyGoalRepository()),
        activeGoalProvider.overrideWith((ref) async => Goal(
              id: 'g',
              userId: 'local',
              type: PrimaryGoal.buildMuscle,
              weeklyWorkoutTarget: 4,
              dailyCalorieTarget: 2600,
              dailyProteinTarget: 160,
              dailyCarbsTarget: 300,
              dailyFatTarget: 80,
              isManualNutrition: false,
              createdAt: DateTime(2026),
            )),
        activeProgramProvider.overrideWith((ref) async => null),
        todaysWorkoutDayProvider.overrideWith((ref) async => null),
        for (final n in [7, 30, goalHistoryDays]) dailyHistoryProvider(n).overrideWith((ref) async => _history(n, health: health)),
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

  testWidgets('asks for today\'s goal, adds it, ticks it, and stops asking', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await pump(tester, const DailyGoalsCard());
    expect(find.text(l10n.goalsAskTitle), findsOneWidget);
    // Steps 5,000/8,000 and protein 90/160 are open; water and meals are done.
    expect(find.text('2/4'), findsOneWidget);

    await tester.tap(find.text(l10n.goalsAdd));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '100 squats');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.text(l10n.goalsAskTitle), findsNothing);
    expect(find.text('100 squats'), findsOneWidget);
    expect(find.text('2/5'), findsOneWidget);

    await tester.tap(find.text('100 squats'));
    await tester.pumpAndSettle();
    expect(find.text('3/5'), findsOneWidget);

    await tester.drag(find.text('100 squats'), const Offset(-500, 0));
    await tester.pumpAndSettle();
    expect(find.text('100 squats'), findsNothing);
    expect(find.text('2/4'), findsOneWidget);
  });

  testWidgets('"not today" puts the question off and yesterday\'s goals come back as suggestions', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    final yesterday = DateTime(_today().year, _today().month, _today().day - 1);
    await LocalDailyGoalRepository()
        .add(DailyGoal(id: 'y', userId: 'local', date: yesterday, title: 'No sugar', done: true));
    await pump(tester, const DailyGoalsCard());
    expect(find.widgetWithText(ActionChip, 'No sugar'), findsOneWidget);

    await tester.tap(find.text(l10n.goalsSkip));
    await tester.pumpAndSettle();
    expect(find.text(l10n.goalsAskTitle), findsNothing);
    expect(find.text(l10n.goalsAdd), findsOneWidget);

    await tester.tap(find.text(l10n.goalsAdd));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ActionChip, 'No sugar'));
    await tester.pumpAndSettle();
    expect(find.text('No sugar'), findsOneWidget);
  });

  testWidgets('a streak shows when earlier days hit 80%', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await pump(tester, const DailyGoalsCard());
    // 29 full days before today; today isn't there yet.
    expect(find.text(l10n.goalsStreak(goalHistoryDays - 1)), findsOneWidget);
  });

  testWidgets('an every-day goal comes back each day and asks before it stops', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    // Added three days ago, ticked the day before yesterday only.
    final repo = LocalDailyGoalRepository();
    final added = DateTime(_today().year, _today().month, _today().day - 3);
    await repo.addRecurring(RecurringGoal(id: 'r1', userId: 'local', title: 'Stretch', createdAt: added));
    await repo.add(DailyGoal(
      id: 't1',
      userId: 'local',
      date: DateTime(_today().year, _today().month, _today().day - 2),
      title: 'Stretch',
      done: true,
      recurringGoalId: 'r1',
    ));
    await pump(tester, const DailyGoalsCard());
    expect(find.text('Stretch'), findsOneWidget);
    expect(find.text(l10n.goalsEveryDay), findsOneWidget);
    expect(find.text(l10n.goalsAskTitleExtra), findsOneWidget, reason: 'still asks for extras');
    expect(find.text('2/5'), findsOneWidget);

    await tester.tap(find.text('Stretch'));
    await tester.pumpAndSettle();
    expect(find.text('3/5'), findsOneWidget);
    final rows = await repo.getBetween('local', _today(), _today());
    expect(rows.single.recurringGoalId, 'r1');
    expect(rows.single.done, isTrue);

    // Swiping asks first; cancelling keeps it.
    await tester.drag(find.text('Stretch'), const Offset(-500, 0));
    await tester.pumpAndSettle();
    expect(find.text(l10n.goalsStopBody), findsOneWidget);
    await tester.tap(find.text(l10n.commonCancel));
    await tester.pumpAndSettle();
    expect(find.text('Stretch'), findsOneWidget);

    await tester.drag(find.text('Stretch'), const Offset(-500, 0));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.goalsStop));
    await tester.pumpAndSettle();
    expect(find.text('Stretch'), findsNothing);
    final stopped = (await repo.getRecurring('local')).single;
    expect(stopped.archivedAt, isNotNull);
    expect(stopped.isActiveOn(DateTime(_today().year, _today().month, _today().day - 1)), isTrue);
    expect(stopped.isActiveOn(_today()), isFalse);
  });

  testWidgets('adding with "every day" makes a recurring goal', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await pump(tester, const DailyGoalsCard());
    await tester.tap(find.text(l10n.goalsAdd));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '10 min walk');
    await tester.tap(find.text(l10n.goalsEveryDay));
    await tester.pumpAndSettle();
    expect(find.text(l10n.goalsEveryDayHint), findsOneWidget);
    await tester.tap(find.widgetWithText(ElevatedButton, l10n.goalsAdd));
    await tester.pumpAndSettle();
    expect((await LocalDailyGoalRepository().getRecurring('local')).single.title, '10 min walk');
    expect(find.text('10 min walk'), findsOneWidget);
    expect(find.text(l10n.goalsEveryDay), findsOneWidget);
  });

  for (final lang in ['en', 'tr', 'de', 'es', 'fr']) {
    testWidgets('goals and activity fit a small phone ($lang)', (tester) async {
      await pump(tester, const DailyGoalsCard(), lang: lang);
      expect(tester.takeException(), isNull);
      await tester.tap(find.text(lookupAppLocalizations(Locale(lang)).goalsAdd).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(lookupAppLocalizations(Locale(lang)).goalsEveryDay));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'add sheet');
      await pump(tester, const SizedBox(height: 1300, child: ActivityHistoryTab()), lang: lang);
      expect(tester.takeException(), isNull);
      await pump(tester, const SizedBox(height: 1300, child: ActivityHistoryTab()), lang: lang, health: false);
      expect(tester.takeException(), isNull);
    });
  }
}
