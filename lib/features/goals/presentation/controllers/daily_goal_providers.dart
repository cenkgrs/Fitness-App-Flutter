import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/config/supabase_config.dart';
import '../../../../shared/models/models.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../nutrition/presentation/controllers/nutrition_providers.dart';
import '../../../progress/domain/day_goals.dart';
import '../../../progress/presentation/controllers/progress_providers.dart';
import '../../../workouts/presentation/controllers/workout_providers.dart';
import '../../data/daily_goal_repositories.dart';
import '../../domain/daily_goal_repository.dart';
import 'goal_providers.dart';

final dailyGoalRepositoryProvider = Provider<DailyGoalRepository>((ref) {
  if (SupabaseConfig.isConfigured) return SupabaseDailyGoalRepository(Supabase.instance.client);
  return LocalDailyGoalRepository();
});

/// How far back goals are read: enough for the streak and suggestions.
const goalHistoryDays = 30;

DateTime _today() {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
}

String _dayKey(DateTime d) => '${d.year}-${d.month}-${d.day}';

/// The user's own goals over the last [goalHistoryDays] days.
final customGoalsProvider = FutureProvider<List<DailyGoal>>((ref) async {
  final userId = (await ref.watch(authStateProvider.future))?.id ?? 'local';
  final today = _today();
  final start = DateTime(today.year, today.month, today.day - (goalHistoryDays - 1));
  return ref.watch(dailyGoalRepositoryProvider).getBetween(userId, start, today);
});

String _answeredKey(String? userId, DateTime day) => 'daily_goals_answered_${userId ?? 'local'}_${_dayKey(day)}';

/// Whether today's "what's your goal?" question has been answered or put off.
final goalsAnsweredTodayProvider = FutureProvider<bool>((ref) async {
  final user = await ref.watch(authStateProvider.future);
  return (await SharedPreferences.getInstance()).getBool(_answeredKey(user?.id, _today())) ?? false;
});

class TodayGoals {
  final List<AutoGoal> auto;
  final List<DailyGoal> custom;
  final int streak;

  /// Ask for today's own goals: none set yet and not put off.
  final bool ask;

  /// Recent goal titles not on today's list, newest first.
  final List<String> suggestions;

  const TodayGoals({
    required this.auto,
    required this.custom,
    required this.streak,
    required this.ask,
    required this.suggestions,
  });

  int get total => auto.length + custom.length;
  int get done => auto.where((g) => g.done).length + custom.where((g) => g.done).length;
  bool get allDone => total > 0 && done == total;
}

final todayGoalsProvider = FutureProvider<TodayGoals>((ref) async {
  final history = await ref.watch(dailyHistoryProvider(goalHistoryDays).future);
  final customs = await ref.watch(customGoalsProvider.future);
  final answered = await ref.watch(goalsAnsweredTodayProvider.future);
  final goal = await ref.watch(activeGoalProvider.future);
  final program = await ref.watch(activeProgramProvider.future).catchError((_) => null);
  final trainingWeekdays = {
    for (final d in program?.days ?? const <WorkoutDay>[])
      if (!d.isRestDay) d.dayOfWeek
  };

  DateTime dayOf(DateTime d) => DateTime(d.year, d.month, d.day);
  final customsByDay = <DateTime, List<DailyGoal>>{};
  for (final g in customs) {
    customsByDay.putIfAbsent(dayOf(g.date), () => []).add(g);
  }
  List<AutoGoal> autosFor(DateTime date, int i) => autoGoalsFor(
        history[i],
        isTrainingDay: trainingWeekdays.contains(date.weekday),
        proteinTarget: goal?.dailyProteinTarget ?? 0,
        waterGoalMl: waterGoalMl,
      );

  final perDay = <(int, int)>[
    for (var i = 0; i < history.length; i++)
      () {
        final autos = autosFor(history[i].date, i);
        final own = customsByDay[history[i].date] ?? const <DailyGoal>[];
        return (autos.where((g) => g.done).length + own.where((g) => g.done).length, autos.length + own.length);
      }(),
  ];

  final today = _today();
  final todayCustom = customsByDay[today] ?? const <DailyGoal>[];
  final taken = {for (final g in todayCustom) g.title.toLowerCase()};
  final suggestions = <String>[];
  for (final g in customs.reversed) {
    if (dayOf(g.date) == today) continue;
    if (taken.add(g.title.toLowerCase())) suggestions.add(g.title);
    if (suggestions.length == 6) break;
  }

  return TodayGoals(
    auto: autosFor(today, history.length - 1),
    custom: todayCustom,
    streak: goalStreak(perDay),
    ask: todayCustom.isEmpty && !answered,
    suggestions: suggestions,
  );
});

/// Adding, ticking off and removing the user's own goals.
class DailyGoalsController {
  final Ref _ref;
  DailyGoalsController(this._ref);

  DailyGoalRepository get _repo => _ref.read(dailyGoalRepositoryProvider);

  Future<String> _userId() async => (await _ref.read(authStateProvider.future))?.id ?? 'local';

  Future<void> add(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;
    await _repo.add(DailyGoal(
      id: const Uuid().v4(),
      userId: await _userId(),
      date: _today(),
      title: trimmed.length > 80 ? trimmed.substring(0, 80) : trimmed,
    ));
    _ref.invalidate(customGoalsProvider);
  }

  Future<void> setDone(DailyGoal goal, bool done) async {
    await _repo.setDone(goal, done);
    _ref.invalidate(customGoalsProvider);
  }

  Future<void> remove(DailyGoal goal) async {
    await _repo.remove(goal);
    _ref.invalidate(customGoalsProvider);
  }

  /// Stop asking for today's goals until tomorrow.
  Future<void> skipToday() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_answeredKey(await _userId(), _today()), true);
    _ref.invalidate(goalsAnsweredTodayProvider);
  }
}

final dailyGoalsControllerProvider = Provider<DailyGoalsController>(DailyGoalsController.new);
