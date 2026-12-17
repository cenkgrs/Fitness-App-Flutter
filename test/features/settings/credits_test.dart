import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/core/theme/app_theme.dart';
import 'package:repwise/features/settings/presentation/screens/credits_screen.dart';
import 'package:repwise/l10n/app_localizations.dart';
import 'package:repwise/shared/services/wger_exercise_image_client.dart';

void main() {
  setUpAll(() async {
    final loader = FontLoader('Manrope');
    for (final f in Directory('assets/fonts')
        .listSync()
        .whereType<File>()
        .where((f) => f.path.contains('Manrope-') && f.path.endsWith('.ttf'))) {
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });

  test('a photo keeps its author and licence, through the cache too', () {
    final photo = ExercisePhoto.fromWger({
      'image': 'https://wger.de/a.png',
      'thumbnails': {'medium': 'https://wger.de/a-medium.png'},
      'license': 2,
      'license_author': ' Everkinetic ',
    })!;
    expect((photo.url, photo.author, photo.license),
        ('https://wger.de/a-medium.png', 'Everkinetic / wger.de', 'CC BY-SA 4.0'));
    expect(ExercisePhoto.fromJson(photo.toJson()).author, photo.author);
  });

  test('no author credits the community; an unknown licence is not used', () {
    expect(ExercisePhoto.fromWger({'image': 'x', 'license': 1, 'license_author': ''})!.author, 'wger.de');
    expect(ExercisePhoto.fromWger({'image': 'x', 'license': 99}), isNull);
    expect(ExercisePhoto.fromWger({'license': 1}), isNull);
  });

  testWidgets('the font licences ship with the app', (tester) async {
    registerFontLicenses();
    final packages = await tester.runAsync(
      () =>
          LicenseRegistry.licenses.where((l) => l.packages.any(const ['Manrope', 'Phosphor Icons'].contains)).toList(),
    );
    expect(packages, hasLength(2));
  });

  for (final lang in ['en', 'tr', 'de', 'es', 'fr']) {
    testWidgets('credits name every source ($lang)', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(375, 900);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.light,
        locale: Locale(lang),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const CreditsScreen(),
      ));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      for (final name in ['wger.de', 'Creative Commons', 'Open Food Facts', 'ODbL']) {
        expect(find.text(name), findsOneWidget);
      }
    });
  }
}
