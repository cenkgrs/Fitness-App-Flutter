import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/core/theme/app_theme.dart';
import 'package:repwise/core/utils/number_input.dart';
import 'package:repwise/core/widgets/widgets.dart';
import 'package:repwise/features/auth/presentation/controllers/auth_controller.dart';
import 'package:repwise/features/profile/presentation/controllers/profile_providers.dart';
import 'package:repwise/features/progress/domain/measurement_history.dart';
import 'package:repwise/features/progress/domain/measurement_repository.dart';
import 'package:repwise/features/progress/presentation/controllers/measurement_providers.dart';
import 'package:repwise/features/progress/presentation/widgets/measurements_tab.dart';
import 'package:repwise/features/settings/domain/settings_repository.dart';
import 'package:repwise/features/settings/presentation/controllers/settings_controller.dart';
import 'package:repwise/l10n/app_localizations.dart';
import 'package:repwise/shared/models/models.dart';
import 'package:repwise/shared/utils/length_formatter.dart';

ProgressMetric _m(String key, int day, double cm) =>
    ProgressMetric(id: '$key$day$cm', userId: 'local', metricKey: key, date: DateTime(2026, 12, day), value: cm, unit: 'cm');

class _Repo implements MeasurementRepository {
  List<ProgressMetric> metrics;
  bool failing = false;
  _Repo(this.metrics);

  @override
  Future<List<ProgressMetric>> getMeasurements(String userId) async => metrics;
  @override
  Future<void> saveDay(String userId, DateTime date, Map<String, double> values) async {
    if (failing) throw StateError('offline');
    metrics = [
      ...metrics.where((m) => m.date != date),
      for (final MapEntry(:key, :value) in values.entries)
        ProgressMetric(id: '$key$date', userId: userId, metricKey: key, date: date, value: value, unit: 'cm'),
    ];
  }
}

class _Settings implements SettingsRepository {
  final WeightUnit unit;
  _Settings(this.unit);
  @override
  AppSettings getSettings() => AppSettings(weightUnit: unit);
  @override
  Future<void> saveSettings(AppSettings settings) async {}
}

void main() {
  setUpAll(() async {
    final loader = FontLoader('Manrope');
    for (final f in Directory('assets/fonts').listSync().whereType<File>().where((f) => f.path.contains('Manrope'))) {
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });

  test('decimals work with a comma or a point', () {
    expect(parseDecimal('32,5'), 32.5);
    expect(parseDecimal(' 32.5 '), 32.5);
    expect(parseDecimal(''), isNull);
    expect(parseDecimal('3,2,1'), isNull);
  });

  test('history runs newest first, with the change since the last reading', () {
    final days = measurementHistory([_m('waist', 1, 90), _m('biceps', 1, 36), _m('waist', 8, 88.5), _m('biceps', 15, 36.5)]);
    expect([for (final d in days) d.date.day], [15, 8, 1]);
    expect(days[0].changes['biceps']!.cm, 0.5);
    expect(days[0].changes['biceps']!.since, DateTime(2026, 12, 1), reason: 'the 8th had no biceps reading');
    expect(days[1].changes['waist']!.cm, -1.5);
    expect(days[2].changes, isEmpty);
  });

  test('inches go with pounds', () {
    const inches = LengthFormatter(imperial: true);
    expect(inches.format(81.28), '32 in');
    expect(inches.toCm(32), closeTo(81.28, 0.001));
    expect(const LengthFormatter(imperial: false).format(82.5), '82.5 cm');
  });

  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);

  Future<_Repo> pump(
    WidgetTester tester, {
    List<ProgressMetric> metrics = const [],
    WeightUnit unit = WeightUnit.kg,
    Size size = const Size(375, 667),
    String lang = 'en',
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);
    final repo = _Repo(metrics);
    await tester.pumpWidget(ProviderScope(
      key: UniqueKey(),
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(null)),
        userProfileProvider.overrideWith((ref) async => null),
        settingsRepositoryProvider.overrideWithValue(_Settings(unit)),
        measurementRepositoryProvider.overrideWithValue(repo),
      ],
      child: MaterialApp(
        theme: AppTheme.light,
        locale: Locale(lang),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: MeasurementsTab()),
      ),
    ));
    await tester.pumpAndSettle();
    return repo;
  }

  for (final lang in ['en', 'tr', 'de', 'es', 'fr']) {
    testWidgets('Save stays above the keyboard and a comma value is kept ($lang)', (tester) async {
      final l10n = lookupAppLocalizations(Locale(lang));
      final repo = await pump(tester, lang: lang);
      await tester.tap(find.text(l10n.measurementsAddButton));
      await tester.pumpAndSettle();
      tester.view.viewInsets = const FakeViewPadding(bottom: 291);
      await tester.pumpAndSettle();
      final save = find.widgetWithText(PrimaryButton, l10n.commonSave);
      expect(tester.getRect(save).bottom, lessThanOrEqualTo(667 - 291));
      await tester.enterText(find.widgetWithText(TextField, l10n.measurementBiceps), '36,5');
      await tester.tap(save);
      tester.view.viewInsets = FakeViewPadding.zero;
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect((repo.metrics.single.metricKey, repo.metrics.single.value), ('biceps', 36.5));
      expect(repo.metrics.single.date, today);
      expect(find.text('36.5 cm'), findsWidgets);
    });
  }

  testWidgets('a date opens with its values, and only what changed is rewritten', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    final repo = await pump(
      tester,
      metrics: [_m('waist', 1, 90), _m('waist', 8, 88.47), _m('neck', 8, 38)],
      unit: WeightUnit.lbs,
      size: const Size(375, 1400),
    );
    await tester.tap(find.text('December 8, 2026'));
    await tester.pumpAndSettle();
    expect(find.text(l10n.measurementsEditTitle), findsOneWidget);
    expect(find.text(l10n.measurementsLast('35.4 in')), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, l10n.measurementNeck), '15,5');
    await tester.tap(find.widgetWithText(PrimaryButton, l10n.commonSave));
    await tester.pumpAndSettle();
    final saved = {for (final m in repo.metrics.where((m) => m.date.day == 8)) m.metricKey: m.value};
    expect(saved['waist'], 88.47, reason: 'not rounded through inches');
    expect(saved['neck'], closeTo(39.37, 0.001));
  });

  testWidgets('nothing entered or a failed save is said, not swallowed', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    final repo = await pump(tester);
    repo.failing = true;
    await tester.tap(find.text(l10n.measurementsAddButton));
    await tester.pumpAndSettle();
    final save = find.widgetWithText(PrimaryButton, l10n.commonSave);
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(find.text(l10n.measurementsNothingEntered), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, l10n.measurementWaist), '90');
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(find.text(l10n.mealPlanSaveFailed), findsOneWidget);
  });

  testWidgets('every measurement can be entered, in every language', (tester) async {
    for (final lang in ['en', 'tr', 'de', 'es', 'fr']) {
      final l10n = lookupAppLocalizations(Locale(lang));
      final repo = await pump(tester, lang: lang, size: const Size(375, 900));
      await tester.tap(find.text(l10n.measurementsAddButton));
      await tester.pumpAndSettle();
      final fields = find.byType(TextField);
      expect(fields, findsNWidgets(measurementKeys.length));
      for (var i = 0; i < measurementKeys.length; i++) {
        await tester.enterText(fields.at(i), '${40 + i}');
      }
      await tester.tap(find.widgetWithText(PrimaryButton, l10n.commonSave));
      await tester.pumpAndSettle();
      expect({for (final m in repo.metrics) m.metricKey: m.value}, {
        for (final (i, key) in measurementKeys.indexed) key: 40.0 + i,
      });
      for (final label in [l10n.measurementShoulders, l10n.measurementForearm, l10n.measurementCalf]) {
        expect(find.text(label), findsWidgets);
      }
      expect(tester.takeException(), isNull);
    }
  });
}
