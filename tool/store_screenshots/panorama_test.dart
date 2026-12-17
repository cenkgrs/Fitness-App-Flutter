// Step 2: lays the raw screens out on one wide canvas, eight store panels
// side by side, so the artwork flows from one screenshot into the next.
// Run via tool/store_screenshots/run.sh, which cuts it into panels.
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/core/theme/app_colors.dart';
import 'package:repwise/core/theme/app_icons.dart';

import 'harness.dart';

const _panels = 8;
final _pw = phoneSize.width;
final _ph = phoneSize.height;

const _captions = [
  ('Lift. Eat.\nRepeat.', 'Workouts, meals and daily goals\nin one place.'),
  ('A plan that\nfits your week', 'Built around your goal, your level\nand the equipment you have.'),
  ('Snap it.\nIt’s logged.', 'AI estimates calories and macros.\nYou check, then save.'),
  ('Just lift.\nWe count.', 'Sets, rest and last time’s numbers\non one screen.'),
  ('A meal plan\nyou tick off', 'Tick a meal and it’s in your diary.\nMore carbs on training days.'),
  ('Stuck? Ask\nyour AI coach', 'Quick answers on training,\nfood and recovery.'),
  ('Every day,\naccounted for', 'Tap any day: what you lifted,\nwhat you ate, what you missed.'),
  ('See it\nworking', 'Weight, steps, strength and records\nover time.'),
];

void main() {
  testWidgets('panorama', (tester) async {
    await loadAppFonts();
    tester.view.devicePixelRatio = pixelRatio;
    tester.view.physicalSize = Size(_pw * _panels, _ph) * pixelRatio;
    addTearDown(tester.view.reset);

    final shots = <String, ui.Image>{};
    await tester.runAsync(() async {
      for (final name in ['home', 'plan', 'photo', 'live', 'nutrition', 'coach', 'weight', 'activity', 'consistency']) {
        final codec = await ui.instantiateImageCodec(File('$rawDir/$name.png').readAsBytesSync());
        shots[name] = (await codec.getNextFrame()).image;
      }
    });

    Widget phone(int panel, String shot, {required double width, required double top, double dx = 0, double tilt = 0}) {
      final height = width * _ph / _pw;
      return Positioned(
        left: _pw * panel + (_pw - width) / 2 + dx,
        top: top,
        child: Transform.rotate(
          angle: tilt * math.pi / 180,
          child: _Phone(image: shots[shot]!, width: width, height: height),
        ),
      );
    }

    await tester.pumpWidget(Directionality(
      textDirection: TextDirection.ltr,
      child: RepaintBoundary(
        key: captureKey,
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned.fill(child: CustomPaint(painter: _Backdrop())),
            for (final (i, (title, body)) in _captions.indexed)
              Positioned(
                left: _pw * i + 34,
                top: 62,
                width: _pw - 60,
                child: _Caption(title: title, body: body, onDark: i == 0 || i == _panels - 1),
              ),
            phone(0, 'home', width: 314, top: 250),
            phone(1, 'plan', width: 352, top: 290, tilt: -4),
            phone(2, 'photo', width: 322, top: 278),
            Positioned(left: _pw * 2 + 188, top: 252, child: const _Plate(size: 236)),
            phone(3, 'live', width: 352, top: 286, tilt: 4),
            phone(4, 'nutrition', width: 352, top: 280),
            phone(5, 'coach', width: 352, top: 286, tilt: -4),
            phone(6, 'consistency', width: 352, top: 280),
            phone(7, 'activity', width: 292, top: 330, dx: 84, tilt: 5),
            phone(7, 'weight', width: 292, top: 270, dx: -44, tilt: -3),
          ],
        ),
      ),
    ));
    await tester.pump();
    await capture(tester, '$rawDir/panorama.png');
  });
}

class _Caption extends StatelessWidget {
  final String title;
  final String body;
  final bool onDark;
  const _Caption({required this.title, required this.body, required this.onDark});

  @override
  Widget build(BuildContext context) {
    final ink = onDark ? AppColors.onPrimary : AppColors.textPrimary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w800,
            fontSize: 49,
            height: 1.04,
            letterSpacing: -1.8,
            color: ink,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          body,
          style: TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w600,
            fontSize: 20,
            height: 1.32,
            color: onDark ? ink.withValues(alpha: 0.78) : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

/// Olive opens and closes the set; in between it runs as a river behind the
/// phones, with a sage bank and two thin accent lines.
class _Backdrop extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = AppColors.background);

    final start = _pw;
    final end = _pw * (_panels - 1);
    double river(double x, double phase, double base, double swing) =>
        base + swing * math.sin((x / _pw) * math.pi * 0.92 + phase);

    Path bank(double phase, double base, double swing) {
      final path = Path()..moveTo(0, size.height);
      for (double x = 0; x <= size.width; x += 4) {
        path.lineTo(x, river(x, phase, base, swing));
      }
      return path
        ..lineTo(size.width, size.height)
        ..close();
    }

    canvas.drawPath(bank(0.5, 470, 84), Paint()..color = AppColors.surface2);
    canvas.drawPath(bank(0.2, 560, 92), Paint()..color = AppColors.sage);
    final olive = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [AppColors.primary, AppColors.primaryDark],
      ).createShader(Offset.zero & size);
    canvas.drawPath(bank(-0.15, 650, 100), olive);

    canvas.drawRect(Rect.fromLTRB(0, 0, start, size.height), olive);
    canvas.drawRect(Rect.fromLTRB(end, 0, size.width, size.height), olive);

    // The accent lines run through every panel, dark ones included.
    for (final (color, phase, base) in [(AppColors.terracotta, 0.36, 516.0), (AppColors.amber, 0.02, 604.0)]) {
      final line = Path();
      for (double x = 0; x <= size.width; x += 4) {
        final y = river(x, phase, base, 90);
        x == 0 ? line.moveTo(x, y) : line.lineTo(x, y);
      }
      canvas.drawPath(
        line,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 7,
      );
    }
  }

  @override
  bool shouldRepaint(_Backdrop old) => false;
}

class _Phone extends StatelessWidget {
  final ui.Image image;
  final double width;
  final double height;
  const _Phone({required this.image, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    final scale = width / _pw;
    final bezel = 11 * scale;
    final radius = 62 * scale;
    return Container(
      padding: EdgeInsets.all(bezel),
      decoration: BoxDecoration(
        color: const Color(0xFF15180F),
        borderRadius: BorderRadius.circular(radius + bezel),
        border: Border.all(color: const Color(0xFF6E745C), width: 1.2),
        boxShadow: const [
          BoxShadow(color: Color(0x59161A0E), blurRadius: 44, offset: Offset(0, 22), spreadRadius: -6),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: SizedBox(
          width: width,
          height: height,
          child: FittedBox(
            child: SizedBox(
              width: _pw,
              height: _ph,
              child: Stack(
                children: [
                  Positioned.fill(child: RawImage(image: image, fit: BoxFit.fill, filterQuality: FilterQuality.high)),
                  const Positioned(left: 0, right: 0, top: 0, height: 62, child: _StatusBar()),
                  Positioned(
                    bottom: 8,
                    left: _pw / 2 - 70,
                    child: Container(
                      width: 140,
                      height: 5,
                      decoration: BoxDecoration(color: const Color(0xFF15180F), borderRadius: BorderRadius.circular(3)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF15180F);
    return Stack(
      children: [
        Positioned(
          top: 14,
          left: _pw / 2 - 62,
          child: Container(
            width: 124,
            height: 36,
            decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(18)),
          ),
        ),
        const Positioned(
          left: 52,
          top: 21,
          child: Text(
            '9:41',
            style: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.w700, fontSize: 17, color: ink, height: 1.3),
          ),
        ),
        const Positioned(right: 38, top: 24, child: CustomPaint(size: Size(72, 16), painter: _StatusIcons())),
      ],
    );
  }
}

class _StatusIcons extends CustomPainter {
  const _StatusIcons();

  @override
  void paint(Canvas canvas, Size size) {
    final ink = Paint()..color = const Color(0xFF15180F);
    for (var i = 0; i < 4; i++) {
      final h = 4.0 + i * 2.8;
      canvas.drawRRect(RRect.fromLTRBR(i * 4.8, 13 - h, i * 4.8 + 3.2, 13, const Radius.circular(1)), ink);
    }
    final arc = Paint()
      ..color = ink.color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    const center = Offset(31.5, 12.5);
    for (final r in [4.2, 7.6, 11.0]) {
      canvas.drawArc(Rect.fromCircle(center: center, radius: r), -math.pi * 0.75, math.pi / 2, false, arc);
    }
    canvas.drawCircle(center, 1.6, ink);
    canvas.drawRRect(
      RRect.fromLTRBR(46, 1, 69, 13, const Radius.circular(4)),
      Paint()
        ..color = ink.color.withValues(alpha: 0.4)
        ..style = PaintingStyle.stroke,
    );
    canvas.drawRRect(RRect.fromLTRBR(48, 3, 67, 11, const Radius.circular(2.4)), ink);
    canvas.drawRRect(RRect.fromLTRBR(70.2, 5, 71.8, 9, const Radius.circular(1)), ink);
  }

  @override
  bool shouldRepaint(_StatusIcons old) => false;
}

/// The dinner being photographed, drawn top-down in a camera frame.
class _Plate extends StatelessWidget {
  final double size;
  const _Plate({required this.size});

  @override
  Widget build(BuildContext context) => Transform.rotate(
        angle: 0.07,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: const Color(0xFFD9A36B),
            borderRadius: BorderRadius.circular(34),
            border: Border.all(color: AppColors.surface1, width: 7),
            boxShadow: const [BoxShadow(color: Color(0x66161A0E), blurRadius: 34, offset: Offset(0, 16))],
          ),
          child: Stack(
            children: [
              const Positioned.fill(child: CustomPaint(painter: _PlatePainter())),
              Positioned(
                right: 12,
                bottom: 12,
                child: Container(
                  width: 46,
                  height: 46,
                  decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                  child: const Icon(AppIcons.camera, color: AppColors.onPrimary, size: 24),
                ),
              ),
            ],
          ),
        ),
      );
}

class _PlatePainter extends CustomPainter {
  const _PlatePainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.clipRRect(RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(27)));
    // Table grain.
    final grain = Paint()
      ..color = const Color(0x22704214)
      ..strokeWidth = 2;
    for (var y = 18.0; y < size.height; y += 27) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y + 7), grain);
    }
    final s = size.width / 222;
    canvas.scale(s);
    const c = Offset(111, 111);
    canvas.drawCircle(
      c + const Offset(0, 6),
      92,
      Paint()
        ..color = const Color(0x44301C08)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9),
    );
    canvas.drawCircle(c, 92, Paint()..color = const Color(0xFFFBFAF4));
    canvas.drawCircle(c, 74, Paint()..color = const Color(0xFFF0EEE2));

    // Rice.
    final rice = Path()..addOval(Rect.fromCenter(center: const Offset(80, 88), width: 78, height: 66));
    canvas.drawPath(rice, Paint()..color = const Color(0xFFFFFDF6));
    final rnd = math.Random(4);
    for (var i = 0; i < 90; i++) {
      final a = rnd.nextDouble() * math.pi * 2;
      final r = math.sqrt(rnd.nextDouble());
      final p = Offset(80 + 35 * r * math.cos(a), 88 + 29 * r * math.sin(a));
      canvas.save();
      canvas.translate(p.dx, p.dy);
      canvas.rotate(rnd.nextDouble() * math.pi);
      canvas.drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(-4, -1.4, 8, 2.8), const Radius.circular(2)),
        Paint()..color = i.isEven ? const Color(0xFFE7E2CF) : Colors.white,
      );
      canvas.restore();
    }

    // Broccoli.
    for (final (x, y, r) in [(143.0, 70.0, 15.0), (160.0, 88.0, 14.0), (136.0, 92.0, 13.0)]) {
      canvas.drawRRect(
        RRect.fromLTRBR(x - 4, y, x + 4, y + r + 8, const Radius.circular(3)),
        Paint()..color = const Color(0xFF9DBB72),
      );
      for (var k = 0; k < 7; k++) {
        final a = k * math.pi * 2 / 7;
        canvas.drawCircle(
          Offset(x + r * 0.62 * math.cos(a), y + r * 0.55 * math.sin(a)),
          r * 0.52,
          Paint()..color = k.isEven ? const Color(0xFF4E7F3A) : const Color(0xFF5E9146),
        );
      }
      canvas.drawCircle(Offset(x - 2, y - 3), r * 0.5, Paint()..color = const Color(0xFF6DA354));
    }

    // Salmon fillet with grill marks.
    canvas.save();
    canvas.translate(108, 143);
    canvas.rotate(-0.16);
    final fillet = RRect.fromRectAndCorners(
      const Rect.fromLTWH(-50, -22, 100, 44),
      topLeft: const Radius.circular(24),
      bottomLeft: const Radius.circular(18),
      topRight: const Radius.circular(14),
      bottomRight: const Radius.circular(22),
    );
    canvas.drawRRect(fillet.shift(const Offset(0, 4)), Paint()..color = const Color(0x33301C08));
    canvas.drawRRect(fillet, Paint()..color = const Color(0xFFEF8A5F));
    canvas.clipRRect(fillet);
    for (var x = -44.0; x < 60; x += 17) {
      canvas.drawLine(
        Offset(x, -24),
        Offset(x - 13, 24),
        Paint()
          ..color = const Color(0xFFF9B795)
          ..strokeWidth = 3,
      );
      canvas.drawLine(
        Offset(x + 8, -24),
        Offset(x + 2, 24),
        Paint()
          ..color = const Color(0xAA9C4522)
          ..strokeWidth = 3.4,
      );
    }
    canvas.restore();

    // Avocado slices.
    for (var i = 0; i < 3; i++) {
      canvas.save();
      canvas.translate(52.0 + i * 4, 121.0 + i * 13);
      canvas.rotate(0.5);
      canvas.drawOval(const Rect.fromLTWH(-17, -7, 34, 14), Paint()..color = const Color(0xFF5D7C34));
      canvas.drawOval(const Rect.fromLTWH(-15, -5.6, 30, 10.4), Paint()..color = const Color(0xFFCFDC85));
      canvas.restore();
    }
    canvas.restore();

    // Viewfinder corners.
    final frame = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    const m = 14.0, l = 24.0;
    final w = size.width, h = size.height;
    for (final (x, y, dx, dy) in [(m, m, l, l), (w - m, m, -l, l), (m, h - m, l, -l)]) {
      canvas.drawPath(
        Path()
          ..moveTo(x + dx, y)
          ..lineTo(x, y)
          ..lineTo(x, y + dy),
        frame,
      );
    }
  }

  @override
  bool shouldRepaint(_PlatePainter old) => false;
}
