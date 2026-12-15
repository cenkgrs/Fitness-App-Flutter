import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

class NavBarItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  const NavBarItem({required this.icon, required this.activeIcon, required this.label});
}

/// Bottom navigation anchored to the bottom edge, where the selected tab
/// rises out of the bar as a solid circle sitting in a smooth notch. The
/// circle and notch slide to the tab you pick.
///
/// Only the bar itself takes layout space; the circle overhangs the content
/// above it, so screens keep their full height.
class NotchedNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<NavBarItem> items;

  const NotchedNavBar({super.key, required this.currentIndex, required this.onTap, required this.items});

  static const barHeight = 62.0;
  static const circleSize = 54.0;

  /// How far the circle's centre sits above the bar's top edge.
  static const _lift = 10.0;

  /// Space between the circle and the notch around it.
  static const _gap = 5.0;

  static const _duration = Duration(milliseconds: 380);

  /// How far the circle rises above the bar. Screens above the bar treat
  /// it as a bottom inset, so bottom buttons stay clear of the circle.
  static const overhang = _lift + circleSize / 2 + 4;

  @override
  Widget build(BuildContext context) {
    // The labels may sit a little into the home-indicator area; a full
    // inset under them reads as dead space.
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return SizedBox(
      height: barHeight + (bottomInset - 12).clamp(0, double.infinity),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final slot = constraints.maxWidth / items.length;
          return TweenAnimationBuilder<double>(
            tween: Tween(end: slot * (currentIndex + 0.5)),
            duration: _duration,
            curve: Curves.easeOutCubic,
            builder: (context, centerX, _) => Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(child: CustomPaint(painter: _BarPainter(centerX: centerX))),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var i = 0; i < items.length; i++)
                      Expanded(
                        child: _Tab(item: items[i], selected: i == currentIndex, onTap: () => onTap(i)),
                      ),
                  ],
                ),
                Positioned(
                  left: centerX - circleSize / 2,
                  top: -_lift - circleSize / 2,
                  child: IgnorePointer(child: _Bubble(icon: items[currentIndex].activeIcon)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  final NavBarItem item;
  final bool selected;
  final VoidCallback onTap;

  const _Tab({required this.item, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          height: NotchedNavBar.barHeight,
          child: Column(
            children: [
              const SizedBox(height: 10),
              // The selected tab's icon lives in the circle above.
              AnimatedOpacity(
                opacity: selected ? 0 : 1,
                duration: const Duration(milliseconds: 180),
                child: Icon(item.icon, size: 24, color: AppColors.textTertiary),
              ),
              const SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 11,
                    fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                    color: selected ? AppColors.textPrimary : AppColors.textTertiary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  final IconData icon;
  const _Bubble({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: NotchedNavBar.circleSize,
      height: NotchedNavBar.circleSize,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Color(0x40343F23), blurRadius: 14, offset: Offset(0, 6))],
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        transitionBuilder: (child, animation) => ScaleTransition(scale: animation, child: child),
        child: Icon(icon, key: ValueKey(icon), size: 24, color: AppColors.onPrimary),
      ),
    );
  }
}

class _BarPainter extends CustomPainter {
  final double centerX;
  _BarPainter({required this.centerX});

  static const _cornerRadius = 26.0;

  @override
  void paint(Canvas canvas, Size size) {
    final host = Rect.fromLTWH(0, 0, size.width, size.height);
    const notchRadius = NotchedNavBar.circleSize / 2 + NotchedNavBar._gap;
    final guest = Rect.fromCircle(center: Offset(centerX, -NotchedNavBar._lift), radius: notchRadius);
    final notched = const CircularNotchedRectangle().getOuterPath(host, guest);
    final rounded = Path()
      ..addRRect(RRect.fromRectAndCorners(
        host,
        topLeft: const Radius.circular(_cornerRadius),
        topRight: const Radius.circular(_cornerRadius),
      ));
    final bar = Path.combine(PathOperation.intersect, notched, rounded);

    canvas.drawPath(
      bar.shift(const Offset(0, -2)),
      Paint()
        ..color = const Color(0x1F222718)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
    );
    canvas.drawPath(bar, Paint()..color = AppColors.surface1);
    canvas.drawPath(
      bar,
      Paint()
        ..color = AppColors.surfaceBorder
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(_BarPainter old) => old.centerX != centerX;
}
