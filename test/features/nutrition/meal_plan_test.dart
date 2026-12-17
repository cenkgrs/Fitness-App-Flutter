import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:repwise/core/theme/app_theme.dart';
import 'package:repwise/features/auth/presentation/controllers/auth_controller.dart';
import 'package:repwise/features/nutrition/data/meal_plan_repositories.dart';
import 'package:repwise/features/nutrition/domain/meal_plan_logic.dart';
import 'package:repwise/features/nutrition/domain/nutrition_repository.dart';
import 'package:repwise/features/nutrition/domain/training_fuel.dart';
import 'package:repwise/features/nutrition/presentation/controllers/meal_plan_providers.dart';
import 'package:repwise/features/nutrition/presentation/controllers/nutrition_providers.dart';
import 'package:repwise/features/nutrition/presentation/screens/meal_plan_editor_screen.dart';
import 'package:repwise/features/nutrition/presentation/widgets/meal_plan_card.dart';
import 'package:repwise/l10n/app_localizations.dart';
import 'package:repwise/shared/ai/ai_meal_planner.dart';
import 'package:repwise/shared/models/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

MealEntry _food(String name, double grams, double kcal) => MealEntry(
      id: name,
      name: name,
      quantityGrams: grams,
      calories: kcal,
      proteinG: kcal / 10,
      carbsG: 0,
      fatG: 0,
    );

PlannedMeal _meal(String id, MealType type, double kcal) =>
    PlannedMeal(id: id, type: type, name: 'Dish $id', items: [_food('Food $id', 100, kcal)]);

/// Every weekday the same two meals.
MealPlan _plan({String id = 'plan', bool active = false, DateTime? activatedAt}) => MealPlan(
      id: id,
      userId: 'local',
      name: 'Plan',
      source: ProgramSource.custom,
      createdAt: DateTime(2026, 1, 1),
      isActive: active,
      activatedAt: activatedAt,
      days: [
        for (var d = 1; d <= 7; d++)
          MealPlanDay(dayOfWeek: d, meals: [
            _meal('b$d', MealType.breakfast, 400),
            _meal('l$d', MealType.lunch, 600),
          ]),
      ],
    );

class _Diary implements NutritionRepository {
  final meals = <MealType, Meal>{};
  bool failing = false;

  @override
  Future<List<Meal>> getMealsForDate(String userId, DateTime date) async => meals.values.toList();
  @override
  Future<List<Meal>> getMealsBetween(String userId, DateTime start, DateTime end) async => meals.values.toList();
  @override
  Future<void> saveMeal(Meal meal) async {
    if (failing) throw StateError('offline');
    meals[meal.type] = meal;
  }

  List<String> get names => [for (final m in meals.values) ...m.entries.map((e) => e.name)];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  // The app's own font: the test default is far wider and overflows.
  setUpAll(() async {
    final loader = FontLoader('Manrope');
    for (final f in Directory('assets/fonts').listSync().whereType<File>().where((f) => f.path.contains('Manrope'))) {
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });
  setUp(() => SharedPreferences.setMockInitialValues({}));
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);

  group('plan log', () {
    final active = _plan(active: true, activatedAt: DateTime(2026, 12, 10, 15));
    MealPlanLog? log(int day, [MealPlanLog? saved]) =>
        planLogFor(DateTime(2026, 12, day), active, saved, today: DateTime(2026, 12, 17));

    test('covers days from when the plan was started', () {
      expect(log(9), isNull);
      expect(log(10)!.total, 2);
      expect(log(10)!.done, 0);
    });

    test('a past day keeps the plan it was ticked against', () {
      final old = MealPlanLog(
        date: DateTime(2026, 12, 12),
        planned: [_meal('old', MealType.dinner, 500)],
        eaten: const {'old'},
      );
      expect(log(12, old), old);
    });

    test('today follows edits to the plan but keeps what was eaten', () {
      final saved = MealPlanLog(
        date: DateTime(2026, 12, 17),
        planned: [_meal('gone-eaten', MealType.breakfast, 300), _meal('gone', MealType.lunch, 300)],
        eaten: const {'gone-eaten'},
      );
      final merged = log(17, saved)!;
      expect([for (final m in merged.planned) m.id], ['gone-eaten', 'b4', 'l4']);
      expect(merged.done, 1);
    });
  });

  test('an AI day is scaled to the calorie target in 5 g steps', () {
    final day = MealPlanDay(dayOfWeek: 1, meals: [_meal('a', MealType.lunch, 800), _meal('b', MealType.dinner, 800)]);
    final fitted = fitDayToCalories(day, 2000);
    expect(fitted.calories, 2000);
    expect(fitted.meals.first.items.single.quantityGrams, 125);
    // Never more than 1.6x, however far off the model was.
    expect(fitDayToCalories(day, 9000).calories, 2560);
  });

  test('the AI answer is read even with bad numbers and gaps', () {
    final draft = SupabaseAIMealPlanner.parse({
      'name': 'Lean week',
      'days': [
        {
          'dayOfWeek': 2,
          'meals': [
            {
              'type': 'breakfast',
              'name': ' Oats ',
              'items': [
                {'name': 'Oats', 'quantityGrams': 80, 'calories': 300, 'proteinG': 10, 'carbsG': -5, 'fatG': null},
              ],
            },
          ],
        },
      ],
    });
    final meal = draft.days.single.meals.single;
    expect((meal.name, meal.type), ('Oats', MealType.breakfast));
    expect((meal.items.single.carbsG, meal.items.single.fatG), (0, 0));
    expect(fullMealWeek(draft.days).length, 7);
  });

  test('switching plans keeps one active; copies get their own meals', () async {
    final repo = LocalMealPlanRepository();
    await repo.addPlan(_plan(id: 'a'));
    await repo.addPlan(_plan(id: 'b'));
    expect([
      for (final p in await repo.getPlans('local'))
        if (p.isActive) p.id
    ], [
      'b'
    ]);
    final copies = copyMeals([_meal('x', MealType.lunch, 100)]);
    expect(copies.single.id, isNot('x'));
  });

  Future<(_Diary, LocalMealPlanRepository)> pump(WidgetTester tester, Widget child, {MealPlan? plan}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 1400);
    addTearDown(tester.view.reset);
    final diary = _Diary();
    final repo = LocalMealPlanRepository();
    if (plan != null) await repo.addPlan(plan);
    final router = GoRouter(
      initialLocation: '/screen',
      routes: [
        GoRoute(
          path: '/',
          builder: (_, __) => const Scaffold(),
          routes: [GoRoute(path: 'screen', builder: (_, __) => Scaffold(body: child))],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(null)),
        nutritionRepositoryProvider.overrideWithValue(diary),
        mealPlanRepositoryProvider.overrideWithValue(repo),
        dailyNutritionProvider.overrideWith((ref) async => DailyNutrition(
              date: today,
              meals: const [],
              calorieGoal: 2000,
              proteinGoal: 100,
              carbsGoal: 200,
              fatGoal: 60,
            )),
        weekFuelProvider.overrideWith((ref) async => List.filled(
              7,
              const DayFuel(
                type: FuelDayType.training,
                workoutName: null,
                calories: 2000,
                proteinG: 120,
                carbsG: 220,
                fatG: 65,
                carbsDeltaG: 0,
              ),
            )),
      ],
      child: MaterialApp.router(
        theme: AppTheme.light,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ));
    await tester.pumpAndSettle();
    return (diary, repo);
  }

  testWidgets('ticking a meal logs its foods, unticking takes them out', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    final (diary, repo) = await pump(tester, const SingleChildScrollView(child: MealPlanCard()), plan: _plan());
    final d = today.weekday;
    diary.meals[MealType.lunch] = Meal(
      id: 'm',
      userId: 'local',
      date: today,
      type: MealType.lunch,
      entries: [_food('Coffee', 200, 5)],
    );
    expect(find.text(l10n.mealPlanEaten(0, 2)), findsOneWidget);

    await tester.tap(find.text('Dish l$d'));
    await tester.pumpAndSettle();
    expect(find.text(l10n.mealPlanEaten(1, 2)), findsOneWidget);
    expect(diary.names, ['Coffee', 'Food l$d']);
    expect((await repo.getLogs('local', today, today)).single.eaten, {'l$d'});

    await tester.tap(find.text('Dish l$d'));
    await tester.pumpAndSettle();
    expect(find.text(l10n.mealPlanEaten(0, 2)), findsOneWidget);
    expect(diary.names, ['Coffee']);
  });

  testWidgets('a tick that cannot be saved is taken back and said so', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    final (diary, _) = await pump(tester, const SingleChildScrollView(child: MealPlanCard()), plan: _plan());
    diary.failing = true;
    await tester.tap(find.text('Dish b${today.weekday}'));
    await tester.pumpAndSettle();
    expect(find.text(l10n.mealPlanEaten(0, 2)), findsOneWidget);
    expect(find.text(l10n.mealPlanSaveFailed), findsOneWidget);
  });

  testWidgets('without a plan the card offers to make one', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await pump(tester, const SingleChildScrollView(child: MealPlanCard()));
    expect(find.text(l10n.mealPlanStartTitle), findsOneWidget);
    expect(find.text(l10n.programsCreateAi), findsOneWidget);
    expect(find.text(l10n.programsCreateOwn), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final lang in ['en', 'tr', 'de', 'es', 'fr']) {
    testWidgets('the editor copies a day to the rest of the week ($lang)', (tester) async {
      tester.platformDispatcher.localeTestValue = Locale(lang);
      tester.platformDispatcher.localesTestValue = [Locale(lang)];
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      final l10n = lookupAppLocalizations(Locale(lang));
      final single = _plan(id: 'p').copyWith(
        days: fullMealWeek([
          MealPlanDay(dayOfWeek: today.weekday, meals: [_meal('only', MealType.dinner, 700)]),
        ]),
      );
      final (_, repo) = await pump(tester, const MealPlanEditorScreen(planId: 'p'), plan: single);
      expect(find.text('Dish only'), findsOneWidget);
      await tester.tap(find.text(l10n.mealPlanCopyDay));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.mealPlanCopyAction));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.tap(find.text(l10n.commonSave));
      await tester.pumpAndSettle();
      final saved = (await repo.getPlans('local')).single;
      expect(saved.days.every((d) => d.meals.length == 1), isTrue);
      expect({for (final d in saved.days) d.meals.single.id}.length, 7, reason: 'each copy is its own meal');
    });
  }
}
