import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/services/health_service.dart';

/// Null if Health Connect/HealthKit isn't available, not permitted, or the
/// platform doesn't support it — the Home screen card hides itself in that
/// case rather than showing a broken/empty state.
///
/// Everything that shows steps (home card, daily goals, Activity charts)
/// depends on this, so refreshing it refreshes all of them together.
final dailyHealthStatsProvider = FutureProvider<DailyHealthStats?>((ref) {
  return HealthService.getTodayStats();
});

/// Keeps step counts current: re-reads Apple Health whenever the app comes
/// back to the foreground and every few minutes while it's open. Without
/// this the numbers were whatever they were at launch. Watched once at the
/// app root.
final healthRefreshProvider = Provider<void>((ref) {
  void refresh() => ref.invalidate(dailyHealthStatsProvider);
  Timer? timer;
  void startTimer() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(minutes: 5), (_) => refresh());
  }

  final listener = AppLifecycleListener(
    onResume: () {
      refresh();
      startTimer();
    },
    onPause: () => timer?.cancel(),
  );
  startTimer();
  ref.onDispose(() {
    timer?.cancel();
    listener.dispose();
  });
});
