import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

import 'harness.dart';

/// A phone around an app screen, with the status bar a real one would show.
class PhoneFrame extends StatelessWidget {
  final ui.Image image;
  final double width;
  final double height;
  const PhoneFrame({super.key, required this.image, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    final scale = width / phoneSize.width;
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
              width: phoneSize.width,
              height: phoneSize.height,
              child: Stack(
                children: [
                  Positioned.fill(child: RawImage(image: image, fit: BoxFit.fill, filterQuality: FilterQuality.high)),
                  const Positioned(left: 0, right: 0, top: 0, height: 62, child: _StatusBar()),
                  Positioned(
                    bottom: 8,
                    left: phoneSize.width / 2 - 70,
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
          left: phoneSize.width / 2 - 62,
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
