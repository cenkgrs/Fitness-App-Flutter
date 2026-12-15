import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/core/theme/app_icons.dart';
import 'package:repwise/core/widgets/notched_nav_bar.dart';

const _labels = ['Start', 'Training', 'Ernährung', 'Fortschritt', 'Profil'];

Future<List<int>> _pump(WidgetTester tester, {required int selected, double width = 375}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = Size(width, 700);
  tester.view.padding = const FakeViewPadding(bottom: 34);
  addTearDown(tester.view.reset);
  final taps = <int>[];
  await tester.pumpWidget(MaterialApp(
    home: StatefulBuilder(
      builder: (context, setState) => Scaffold(
        body: const SizedBox.expand(),
        bottomNavigationBar: NotchedNavBar(
          currentIndex: selected,
          onTap: (i) => setState(() {
            taps.add(i);
            selected = i;
          }),
          items: [
            for (final label in _labels) NavBarItem(icon: AppIcons.house, activeIcon: AppIcons.houseFill, label: label),
          ],
        ),
      ),
    ),
  ));
  await tester.pumpAndSettle();
  return taps;
}

double _circleCenterX(WidgetTester tester) {
  final circle = find.byWidgetPredicate(
    (w) => w is Container && w.decoration is BoxDecoration && (w.decoration as BoxDecoration).shape == BoxShape.circle,
  );
  return tester.getCenter(circle).dx;
}

void main() {
  testWidgets('tapping a tab selects it and the circle follows', (tester) async {
    final taps = await _pump(tester, selected: 0);
    expect(_circleCenterX(tester), closeTo(375 / 10, 0.5));

    await tester.tap(find.text('Ernährung'));
    await tester.pumpAndSettle();
    expect(taps, [2]);
    expect(_circleCenterX(tester), closeTo(375 / 2, 0.5));
    expect(tester.getSemantics(find.bySemanticsLabel('Ernährung')),
        isSemantics(label: 'Ernährung', isButton: true, isSelected: true));
  });

  testWidgets('long labels fit a narrow phone', (tester) async {
    await _pump(tester, selected: 4, width: 320);
    expect(tester.takeException(), isNull);
    for (final label in _labels) {
      expect(find.text(label), findsOneWidget);
    }
  });

  testWidgets('the bar leaves the screen above it its full height', (tester) async {
    await _pump(tester, selected: 1);
    // Bar plus the part of the home-indicator inset it doesn't overlap.
    expect(tester.getSize(find.byType(NotchedNavBar)).height, NotchedNavBar.barHeight + 34 - 12);
  });
}
