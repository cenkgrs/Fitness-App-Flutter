import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../shared/models/models.dart';
import '../../auth/presentation/controllers/auth_controller.dart';
import '../../goals/presentation/controllers/goal_providers.dart';
import '../../nutrition/presentation/controllers/nutrition_providers.dart';
import '../../profile/presentation/controllers/profile_providers.dart';
import '../../workouts/presentation/controllers/workout_providers.dart';
import '../domain/weekly_checkin.dart';

const _lastCheckInKey = 'weekly_checkin_last';

final weeklyCheckInProvider = FutureProvider.autoDispose<CheckInResult?>((ref) async {
  final goal = await ref.watch(activeGoalProvider.future);
  if (goal == null) return null;
  final profile = await ref.watch(userProfileProvider.future);
  final weights = await ref.watch(weightEntriesProvider.future);
  final sessions = await ref.watch(workoutSessionsProvider.future);

  final userId = ref.watch(authStateProvider).valueOrNull?.id ?? 'local';
  final repo = ref.watch(nutritionRepositoryProvider);
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final days = [for (var d = 0; d < 14; d++) today.subtract(Duration(days: d))];
  final meals = await Future.wait(days.map((d) => repo.getMealsForDate(userId, d)));
  final intake = {
    for (var i = 0; i < days.length; i++) days[i]: meals[i].fold(0.0, (s, m) => s + m.totalCalories),
  };

  return WeeklyCheckIn.compute(
    now: now,
    goal: goal,
    gender: profile?.gender ?? Gender.unspecified,
    weights: weights,
    dailyIntake: intake,
    sessions: sessions,
  );
});

/// True once a week (and from the first week of use) until the user opens
/// the check-in and acts on it.
final checkInDueProvider = FutureProvider<bool>((ref) async {
  final sessions = await ref.watch(workoutSessionsProvider.future);
  final weights = await ref.watch(weightEntriesProvider.future);
  final prefs = await SharedPreferences.getInstance();
  final last = prefs.getInt(_lastCheckInKey);
  final now = DateTime.now();
  if (last == null) {
    // Nothing to review until there's a week of history.
    final firstSession = sessions.map((s) => s.startedAt).fold<DateTime?>(null, (a, b) => a == null || b.isBefore(a) ? b : a);
    final firstWeight = weights.map((w) => w.date).fold<DateTime?>(null, (a, b) => a == null || b.isBefore(a) ? b : a);
    final first = [firstSession, firstWeight].whereType<DateTime>().fold<DateTime?>(null, (a, b) => a == null || b.isBefore(a) ? b : a);
    return first != null && now.difference(first).inDays >= 7;
  }
  return now.difference(DateTime.fromMillisecondsSinceEpoch(last)).inDays >= 7;
});

Future<void> markCheckInDone(WidgetRef ref) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt(_lastCheckInKey, DateTime.now().millisecondsSinceEpoch);
  ref.invalidate(checkInDueProvider);
}

/// Applies the suggested calories; carbs carry the difference.
Future<void> applyCheckIn(WidgetRef ref, CheckInResult result) async {
  final goal = await ref.read(activeGoalProvider.future);
  if (goal == null || result.suggestedCalories == null || result.suggestedCarbs == null) return;
  await ref.read(goalRepositoryProvider).saveGoal(goal.copyWith(
        dailyCalorieTarget: result.suggestedCalories,
        dailyCarbsTarget: result.suggestedCarbs,
      ));
  ref.invalidate(activeGoalProvider);
  await markCheckInDone(ref);
}
