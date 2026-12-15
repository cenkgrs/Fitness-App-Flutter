import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/core/theme/app_theme.dart';
import 'package:repwise/features/auth/presentation/controllers/auth_controller.dart';
import 'package:repwise/features/nutrition/domain/nutrition_repository.dart';
import 'package:repwise/features/nutrition/presentation/controllers/nutrition_providers.dart';
import 'package:repwise/features/nutrition/presentation/widgets/edit_entry_sheet.dart';
import 'package:repwise/l10n/app_localizations.dart';
import 'package:repwise/shared/models/models.dart';

class _FakeRepo implements NutritionRepository {
  final meals = <MealType, Meal>{};
  @override
  Future<List<Meal>> getMealsForDate(String userId, DateTime date) async => meals.values.toList();
  @override
  Future<void> saveMeal(Meal meal) async => meals[meal.type] = meal;
  @override
  Future<void> removeEntry(String mealId, String entryId) async {
    final type = meals.values.firstWhere((m) => m.id == mealId).type;
    meals[type] = meals[type]!.copyWith(entries: [for (final e in meals[type]!.entries) if (e.id != entryId) e]);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError('${invocation.memberName}');
}

const _rice = MealEntry(id: 'r', name: 'Rice', quantityGrams: 200, calories: 260, proteinG: 5, carbsG: 56, fatG: 0.6);
const _chicken = MealEntry(id: 'c', name: 'Chicken', quantityGrams: 150, calories: 250, proteinG: 46, carbsG: 0, fatG: 5);

void main() {
  setUpAll(() async {
    final loader = FontLoader('Manrope');
    for (final f in Directory('assets/fonts').listSync().whereType<File>().where((f) => f.path.contains('Manrope'))) {
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });

  late _FakeRepo repo;
  late Meal lunch;

  setUp(() {
    repo = _FakeRepo();
    lunch = Meal(id: 'l', userId: 'u', date: DateTime(2026, 12, 14), type: MealType.lunch, entries: const [_rice, _chicken]);
    repo.meals[MealType.lunch] = lunch;
  });

  Future<void> open(WidgetTester tester, {String lang = 'en'}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 667);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        nutritionRepositoryProvider.overrideWithValue(repo),
        authStateProvider.overrideWith((ref) => Stream.value(null)),
        dailyNutritionProvider.overrideWith((ref) async => throw UnimplementedError()),
      ],
      child: MaterialApp(
        theme: AppTheme.light,
        locale: Locale(lang),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Consumer(
          builder: (context, ref, _) => Scaffold(
            body: TextButton(
              onPressed: () => showEditEntrySheet(context, meal: lunch, entry: _rice),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  for (final lang in ['en', 'tr', 'de', 'es', 'fr']) {
    testWidgets('fits a small phone ($lang)', (tester) async {
      await open(tester, lang: lang);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('changing the amount rescales the food in place', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await open(tester);
    await tester.enterText(find.widgetWithText(TextField, l10n.editEntryAmount), '100');
    await tester.pump();
    expect(find.textContaining('130 kcal'), findsOneWidget);
    await tester.tap(find.text(l10n.commonSave));
    await tester.pumpAndSettle();
    final saved = repo.meals[MealType.lunch]!.entries;
    expect(saved.map((e) => e.id), ['r', 'c'], reason: 'order kept');
    expect(saved.first.quantityGrams, 100);
    expect(saved.first.calories, closeTo(130, 0.001));
  });

  testWidgets('moving to another meal takes it out of this one', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await open(tester);
    await tester.tap(find.text(l10n.mealTypeDinner));
    await tester.pump();
    await tester.tap(find.text(l10n.commonSave));
    await tester.pumpAndSettle();
    expect(repo.meals[MealType.lunch]!.entries.map((e) => e.id), ['c']);
    expect(repo.meals[MealType.dinner]!.entries.single.name, 'Rice');
    expect(repo.meals[MealType.dinner]!.date, DateTime(2026, 12, 14));
  });

  testWidgets('remove takes it out of the log', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await open(tester);
    await tester.tap(find.text(l10n.editEntryDelete));
    await tester.pumpAndSettle();
    expect(repo.meals[MealType.lunch]!.entries.map((e) => e.id), ['c']);
  });
}
