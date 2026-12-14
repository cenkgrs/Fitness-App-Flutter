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

/// The user's recurring goals, stopped ones included.
final recurringGoalsProvider = FutureProvider<List<RecurringGoal>>((ref) async {
  final userId = (await ref.watch(authStateProvider.future))?.id ?? 'local';
  return ref.watch(dailyGoalRepositoryProvider).getRecurring(userId);
});

/// The user's own daily rows over the last [goalHistoryDays] days.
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

/// One of the user's own goals on a given day: a one-off goal, or a
/// recurring one (with that day's tick row once it has been ticked).
class OwnGoal {
  final String title;
  final bool done;

  /// The day's saved row; null for a recurring goal not yet ticked that day.
  final DailyGoal? row;
  final RecurringGoal? recurring;

  const OwnGoal({required this.title, required this.done, this.row, this.recurring});

  bool get isRecurring => recurring != null;

  /// Stable across reloads: the recurring goal's id, or the row's.
  String get key => recurring != null ? 'r:${recurring!.id}' : row!.id;

  OwnGoal withDone(bool value) => OwnGoal(title: title, done: value, row: row, recurring: recurring);
}

/// The user's own goals on [day]: recurring ones active that day first,
/// then that day's one-offs.
List<OwnGoal> ownGoalsOn(DateTime day, List<RecurringGoal> recurring, List<DailyGoal> rowsOfDay) {
  final byRecurring = {
    for (final r in rowsOfDay)
      if (r.recurringGoalId != null) r.recurringGoalId!: r
  };
  return [
    for (final g in recurring)
      if (g.isActiveOn(day))
        OwnGoal(title: g.title, done: byRecurring[g.id]?.done ?? false, row: byRecurring[g.id], recurring: g),
    for (final r in rowsOfDay)
      if (r.recurringGoalId == null) OwnGoal(title: r.title, done: r.done, row: r),
  ];
}

class TodayGoals {
  final List<AutoGoal> auto;
  final List<OwnGoal> custom;
  final int streak;

  /// Ask for today's own goals: no one-off goal added yet and not put off.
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
  bool get hasRecurring => custom.any((g) => g.isRecurring);
}

final todayGoalsProvider = FutureProvider<TodayGoals>((ref) async {
  final history = await ref.watch(dailyHistoryProvider(goalHistoryDays).future);
  final rows = await ref.watch(customGoalsProvider.future);
  final recurring = await ref.watch(recurringGoalsProvider.future);
  final answered = await ref.watch(goalsAnsweredTodayProvider.future);
  final goal = await ref.watch(activeGoalProvider.future);
  final program = await ref.watch(activeProgramProvider.future).catchError((_) => null);
  final trainingWeekdays = {
    for (final d in program?.days ?? const <WorkoutDay>[])
      if (!d.isRestDay) d.dayOfWeek
  };

  DateTime dayOf(DateTime d) => DateTime(d.year, d.month, d.day);
  final rowsByDay = <DateTime, List<DailyGoal>>{};
  for (final g in rows) {
    rowsByDay.putIfAbsent(dayOf(g.date), () => []).add(g);
  }
  List<AutoGoal> autosFor(int i) => autoGoalsFor(
        history[i],
        isTrainingDay: trainingWeekdays.contains(history[i].date.weekday),
        proteinTarget: goal?.dailyProteinTarget ?? 0,
        waterGoalMl: waterGoalMl,
      );
  List<OwnGoal> ownFor(DateTime day) => ownGoalsOn(day, recurring, rowsByDay[day] ?? const []);

  final perDay = <(int, int)>[
    for (var i = 0; i < history.length; i++)
      () {
        final autos = autosFor(i);
        final own = ownFor(history[i].date);
        return (autos.where((g) => g.done).length + own.where((g) => g.done).length, autos.length + own.length);
      }(),
  ];

  final today = _today();
  final todayOwn = ownFor(today);
  final taken = {for (final g in todayOwn) g.title.toLowerCase()};
  final suggestions = <String>[];
  for (final g in rows.reversed) {
    if (dayOf(g.date) == today || g.recurringGoalId != null) continue;
    if (taken.add(g.title.toLowerCase())) suggestions.add(g.title);
    if (suggestions.length == 6) break;
  }

  return TodayGoals(
    auto: autosFor(history.length - 1),
    custom: todayOwn,
    streak: goalStreak(perDay),
    ask: !todayOwn.any((g) => !g.isRecurring) && !answered,
    suggestions: suggestions,
  );
});

/// Adding, ticking off and removing the user's own goals.
class DailyGoalsController {
  final Ref _ref;
  DailyGoalsController(this._ref);

  DailyGoalRepository get _repo => _ref.read(dailyGoalRepositoryProvider);

  Future<String> _userId() async => (await _ref.read(authStateProvider.future))?.id ?? 'local';

  static String _clean(String title) {
    final trimmed = title.trim();
    return trimmed.length > 80 ? trimmed.substring(0, 80) : trimmed;
  }

  /// Adds a goal for today only, or (with [everyDay]) one that comes back
  /// every day from today on.
  Future<void> add(String title, {bool everyDay = false}) async {
    final clean = _clean(title);
    if (clean.isEmpty) return;
    if (everyDay) {
      await _repo.addRecurring(RecurringGoal(
        id: const Uuid().v4(),
        userId: await _userId(),
        title: clean,
        createdAt: DateTime.now(),
      ));
      _ref.invalidate(recurringGoalsProvider);
      return;
    }
    await _repo.add(DailyGoal(id: const Uuid().v4(), userId: await _userId(), date: _today(), title: clean));
    _ref.invalidate(customGoalsProvider);
  }

  Future<void> setDone(OwnGoal goal, bool done) async {
    final row = goal.row;
    if (row != null) {
      await _repo.setDone(row, done);
    } else {
      // A recurring goal's first tick of the day creates that day's row.
      await _repo.add(DailyGoal(
        id: const Uuid().v4(),
        userId: await _userId(),
        date: _today(),
        title: goal.title,
        done: done,
        recurringGoalId: goal.recurring!.id,
      ));
    }
    _ref.invalidate(customGoalsProvider);
  }

  /// Removes a one-off goal, or stops a recurring one from today on (the
  /// days it was on keep counting).
  Future<void> remove(OwnGoal goal) async {
    if (goal.recurring != null) {
      await _repo.stopRecurring(goal.recurring!, DateTime.now());
      _ref.invalidate(recurringGoalsProvider);
    } else {
      await _repo.remove(goal.row!);
      _ref.invalidate(customGoalsProvider);
    }
  }

  /// Stop asking for today's goals until tomorrow.
  Future<void> skipToday() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_answeredKey(await _userId(), _today()), true);
    _ref.invalidate(goalsAnsweredTodayProvider);
  }
}

final dailyGoalsControllerProvider = Provider<DailyGoalsController>(DailyGoalsController.new);
