import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;
import '../../../shared/models/models.dart';
import '../domain/daily_goal_repository.dart';

String _dateOnly(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

class SupabaseDailyGoalRepository implements DailyGoalRepository {
  final sb.SupabaseClient _client;
  SupabaseDailyGoalRepository(this._client);

  @override
  Future<List<DailyGoal>> getBetween(String userId, DateTime start, DateTime end) async {
    final rows = await _client
        .from('daily_goals')
        .select()
        .eq('user_id', userId)
        .gte('date', _dateOnly(start))
        .lte('date', _dateOnly(end))
        .order('created_at');
    return [
      for (final row in (rows as List).cast<Map<String, dynamic>>())
        DailyGoal(
          id: row['id'] as String,
          userId: row['user_id'] as String,
          date: DateTime.parse(row['date'] as String),
          title: row['title'] as String,
          done: row['done'] as bool? ?? false,
          recurringGoalId: row['recurring_goal_id'] as String?,
        ),
    ];
  }

  @override
  Future<void> add(DailyGoal goal) => _client.from('daily_goals').insert({
        'id': goal.id,
        'user_id': goal.userId,
        'date': _dateOnly(goal.date),
        'title': goal.title,
        'done': goal.done,
        'recurring_goal_id': goal.recurringGoalId,
      });

  @override
  Future<void> setDone(DailyGoal goal, bool done) =>
      _client.from('daily_goals').update({'done': done}).eq('id', goal.id);

  @override
  Future<void> remove(DailyGoal goal) => _client.from('daily_goals').delete().eq('id', goal.id);

  @override
  Future<List<RecurringGoal>> getRecurring(String userId) async {
    final rows = await _client.from('recurring_goals').select().eq('user_id', userId).order('created_at');
    return [
      for (final row in (rows as List).cast<Map<String, dynamic>>())
        RecurringGoal(
          id: row['id'] as String,
          userId: row['user_id'] as String,
          title: row['title'] as String,
          createdAt: DateTime.parse(row['created_at'] as String).toLocal(),
          archivedAt: row['archived_at'] == null ? null : DateTime.parse(row['archived_at'] as String).toLocal(),
        ),
    ];
  }

  @override
  Future<void> addRecurring(RecurringGoal goal) => _client.from('recurring_goals').insert({
        'id': goal.id,
        'user_id': goal.userId,
        'title': goal.title,
        'created_at': goal.createdAt.toUtc().toIso8601String(),
      });

  @override
  Future<void> stopRecurring(RecurringGoal goal, DateTime at) =>
      _client.from('recurring_goals').update({'archived_at': at.toUtc().toIso8601String()}).eq('id', goal.id);
}

/// Offline/dev storage: all goals as one JSON list.
class LocalDailyGoalRepository implements DailyGoalRepository {
  static const _key = 'daily_goals_v1';
  static const _recurringKey = 'recurring_goals_v1';

  Future<List<RecurringGoal>> _allRecurring() async {
    final raw = (await SharedPreferences.getInstance()).getString(_recurringKey);
    if (raw == null) return [];
    return [for (final g in jsonDecode(raw) as List) RecurringGoal.fromJson(Map<String, dynamic>.from(g as Map))];
  }

  Future<void> _saveRecurring(List<RecurringGoal> goals) async =>
      (await SharedPreferences.getInstance()).setString(_recurringKey, jsonEncode([for (final g in goals) g.toJson()]));

  @override
  Future<List<RecurringGoal>> getRecurring(String userId) async =>
      (await _allRecurring()).where((g) => g.userId == userId).toList();

  @override
  Future<void> addRecurring(RecurringGoal goal) async => _saveRecurring([...await _allRecurring(), goal]);

  @override
  Future<void> stopRecurring(RecurringGoal goal, DateTime at) async =>
      _saveRecurring([for (final g in await _allRecurring()) g.id == goal.id ? g.archived(at) : g]);

  Future<List<DailyGoal>> _all() async {
    final raw = (await SharedPreferences.getInstance()).getString(_key);
    if (raw == null) return [];
    return [for (final g in jsonDecode(raw) as List) DailyGoal.fromJson(Map<String, dynamic>.from(g as Map))];
  }

  Future<void> _save(List<DailyGoal> goals) async =>
      (await SharedPreferences.getInstance()).setString(_key, jsonEncode([for (final g in goals) g.toJson()]));

  @override
  Future<List<DailyGoal>> getBetween(String userId, DateTime start, DateTime end) async {
    final from = DateTime(start.year, start.month, start.day);
    final to = DateTime(end.year, end.month, end.day);
    return (await _all()).where((g) => g.userId == userId && !g.date.isBefore(from) && !g.date.isAfter(to)).toList();
  }

  @override
  Future<void> add(DailyGoal goal) async => _save([...await _all(), goal]);

  @override
  Future<void> setDone(DailyGoal goal, bool done) async =>
      _save([for (final g in await _all()) g.id == goal.id ? g.copyWith(done: done) : g]);

  @override
  Future<void> remove(DailyGoal goal) async => _save([
        for (final g in await _all())
          if (g.id != goal.id) g
      ]);
}
