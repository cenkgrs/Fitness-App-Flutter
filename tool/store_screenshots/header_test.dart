// The product page header: 3840x1646, with everything that matters inside
// Apple's safe area (1646x661 at 1097,493), since phones crop the sides.
// Run via tool/store_screenshots/run.sh, after the screens are rendered.
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/core/theme/app_colors.dart';

import 'harness.dart';
import 'phone_frame.dart';

const _size = Size(3840 / pixelRatio, 1646 / pixelRatio);

void main() {
  testWidgets('header', (tester) async {
    await loadAppFonts();
    tester.view.devicePixelRatio = pixelRatio;
    tester.view.physicalSize = _size * pixelRatio;
    addTearDown(tester.view.reset);

    final shots = <String, ui.Image>{};
    await tester.runAsync(() async {
      for (final name in ['plan', 'live', 'nutrition', 'consistency']) {
        final codec = await ui.instantiateImageCodec(File('$rawDir/$name.png').readAsBytesSync());
        shots[name] = (await codec.getNextFrame()).image;
      }
    });

    Widget phone(String shot, {required double x, required double y, required double width, required double tilt}) =>
        Positioned(
          left: x,
          top: y,
          child: Transform.rotate(
            angle: tilt * math.pi / 180,
            child: PhoneFrame(image: shots[shot]!, width: width, height: width * phoneSize.height / phoneSize.width),
          ),
        );

    await tester.pumpWidget(Directionality(
      textDirection: TextDirection.ltr,
      child: RepaintBoundary(
        key: captureKey,
        child: Stack(
          children: [
            const Positioned.fill(child: CustomPaint(painter: _Backdrop())),
            phone('plan', x: -24, y: 108, width: 218, tilt: -9),
            phone('live', x: 172, y: 62, width: 218, tilt: -5),
            phone('consistency', x: 1062, y: 108, width: 218, tilt: 9),
            phone('nutrition', x: 866, y: 62, width: 218, tilt: 5),
            const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Lift. Eat.\nRepeat.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontWeight: FontWeight.w800,
                      fontSize: 82,
                      height: 1.0,
                      letterSpacing: -3.2,
                      color: AppColors.onPrimary,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Training and food in one place',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontWeight: FontWeight.w600,
                      fontSize: 24,
                      color: Color(0xCCEBEBD8),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ));
    await tester.pump();
    await capture(tester, '$rawDir/header.png');
  });
}

/// Olive with the screenshots' flowing bands along the bottom.
class _Backdrop extends CustomPainter {
  const _Backdrop();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primary, AppColors.primaryDark],
        ).createShader(Offset.zero & size),
    );
    double wave(double x, double phase, double base) => base + 34 * math.sin(x / size.width * math.pi * 2.4 + phase);
    Path line(double phase, double base) {
      final path = Path()..moveTo(0, wave(0, phase, base));
      for (double x = 4; x <= size.width; x += 4) {
        path.lineTo(x, wave(x, phase, base));
      }
      return path;
    }

    final bank = line(0.5, 478)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(bank, Paint()..color = AppColors.sage);
    final near = line(0.15, 512)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(near, Paint()..color = AppColors.surface2);
    for (final (color, phase, base) in [(AppColors.terracotta, 0.85, 442.0), (AppColors.amber, 0.65, 460.0)]) {
      canvas.drawPath(
        line(phase, base),
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6,
      );
    }
  }

  @override
  bool shouldRepaint(_Backdrop old) => false;
}
