import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../l10n/app_localizations.dart';
import '../theme/app_icons.dart';
import '../widgets/notched_nav_bar.dart';

/// Bottom navigation shell wrapping the 5 primary tabs. The selected tab
/// rises out of the bar as a filled circle (see [NotchedNavBar]).
class MainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      // The selected tab's circle rises above the bar; as a bottom inset,
      // SafeAreas and bottom action bars in the tabs keep clear of it.
      body: Builder(
        builder: (context) {
          final media = MediaQuery.of(context);
          return MediaQuery(
            data: media.copyWith(padding: media.padding.copyWith(bottom: NotchedNavBar.overhang)),
            child: navigationShell,
          );
        },
      ),
      bottomNavigationBar: NotchedNavBar(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        items: [
          NavBarItem(icon: AppIcons.house, activeIcon: AppIcons.houseFill, label: l10n.navHome),
          NavBarItem(icon: AppIcons.barbell, activeIcon: AppIcons.barbellFill, label: l10n.navWorkouts),
          NavBarItem(icon: AppIcons.forkKnife, activeIcon: AppIcons.forkKnifeFill, label: l10n.navNutrition),
          NavBarItem(icon: AppIcons.chartLineUp, activeIcon: AppIcons.chartLineUpFill, label: l10n.navProgress),
          NavBarItem(icon: AppIcons.user, activeIcon: AppIcons.userFill, label: l10n.navProfile),
        ],
      ),
    );
  }
}
