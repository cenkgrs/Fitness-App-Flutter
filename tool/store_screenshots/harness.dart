import 'dart:io';
import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// 6.9" iPhone: 440x956 points at 3x = 1320x2868 px, the size App Store
/// Connect asks for.
const phoneSize = Size(440, 956);
const pixelRatio = 3.0;

/// Intermediate files; run.sh writes the finished ones to store/screenshots.
const rawDir = 'build/store_screenshots';

Future<void> loadAppFonts() async {
  Future<void> load(String family, Iterable<String> paths) async {
    final loader = FontLoader(family);
    for (final path in paths) {
      loader.addFont(Future.value(ByteData.sublistView(File(path).readAsBytesSync())));
    }
    await loader.load();
  }

  await load('Manrope', [
    for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold']) 'assets/fonts/Manrope-$w.ttf',
  ]);
  for (final w in ['Regular', 'Fill', 'Bold']) {
    await load('Phosphor$w', ['assets/fonts/phosphor/Phosphor-$w.ttf']);
  }
  await load('MaterialIcons', [
    '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  ]);
}

/// Writes the repaint boundary keyed [captureKey] to [path] at 3x.
Future<void> capture(WidgetTester tester, String path) async {
  final boundary = tester.renderObject<RenderRepaintBoundary>(find.byKey(captureKey));
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: pixelRatio);
    final bytes = await image.toByteData(format: ImageByteFormat.png);
    File(path)
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

const captureKey = ValueKey('capture');
