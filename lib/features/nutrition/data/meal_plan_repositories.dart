import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;
import '../../../shared/models/models.dart';
import '../domain/meal_plan_repository.dart';

String _dateOnly(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

class SupabaseMealPlanRepository implements MealPlanRepository {
  final sb.SupabaseClient _client;
  SupabaseMealPlanRepository(this._client);

  @override
  Future<List<MealPlan>> getPlans(String userId) async {
    final rows = await _client.from('meal_plans').select().eq('user_id', userId).order('created_at', ascending: false);
    return [
      for (final row in (rows as List).cast<Map<String, dynamic>>())
        MealPlan(
          id: row['id'] as String,
          userId: row['user_id'] as String,
          name: row['name'] as String,
          days: mealPlanDaysFromJson(row['days']),
          source: enumFromString(ProgramSource.values, row['source'] as String?, ProgramSource.custom),
          isActive: row['is_active'] as bool? ?? false,
          activatedAt: row['activated_at'] == null ? null : DateTime.parse(row['activated_at'] as String).toLocal(),
          createdAt: DateTime.parse(row['created_at'] as String).toLocal(),
        ),
    ];
  }

  @override
  Future<void> addPlan(MealPlan plan, {bool activate = true}) async {
    await _client.from('meal_plans').insert({
      'id': plan.id,
      'user_id': plan.userId,
      'name': plan.name,
      'days': plan.days.map((d) => d.toJson()).toList(),
      'source': plan.source.name,
    });
    if (activate) await activatePlan(plan.userId, plan.id);
  }

  @override
  Future<void> updatePlan(MealPlan plan) => _client.from('meal_plans').update({
        'name': plan.name,
        'days': plan.days.map((d) => d.toJson()).toList(),
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      }).eq('id', plan.id);

  @override
  Future<void> activatePlan(String userId, String planId) async {
    await _client.rpc('activate_meal_plan', params: {'plan_id': planId});
  }

  @override
  Future<void> deletePlan(String userId, String planId) => _client.from('meal_plans').delete().eq('id', planId);

  @override
  Future<List<MealPlanLog>> getLogs(String userId, DateTime start, DateTime end) async {
    final rows = await _client
        .from('meal_plan_logs')
        .select('date, planned, eaten')
        .eq('user_id', userId)
        .gte('date', _dateOnly(start))
        .lte('date', _dateOnly(end));
    return [for (final row in (rows as List).cast<Map<String, dynamic>>()) MealPlanLog.fromJson(row)];
  }

  @override
  Future<void> saveLog(String userId, MealPlanLog log) => _client.from('meal_plan_logs').upsert({
        'user_id': userId,
        'date': _dateOnly(log.date),
        'planned': log.planned.map((m) => m.toJson()).toList(),
        'eaten': log.eaten.toList(),
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      }, onConflict: 'user_id,date');
}

/// Offline/dev storage: plans and logs as JSON in SharedPreferences.
class LocalMealPlanRepository implements MealPlanRepository {
  static const _plansKey = 'meal_plans_v1';
  static String _logsKey(String userId) => 'meal_plan_logs_v1_$userId';

  Future<List<MealPlan>> _plans() async {
    final raw = (await SharedPreferences.getInstance()).getString(_plansKey);
    if (raw == null) return [];
    return [for (final p in jsonDecode(raw) as List) MealPlan.fromJson(Map<String, dynamic>.from(p as Map))];
  }

  Future<void> _savePlans(List<MealPlan> plans) async =>
      (await SharedPreferences.getInstance()).setString(_plansKey, jsonEncode([for (final p in plans) p.toJson()]));

  @override
  Future<List<MealPlan>> getPlans(String userId) async =>
      (await _plans()).where((p) => p.userId == userId).toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  @override
  Future<void> addPlan(MealPlan plan, {bool activate = true}) async {
    await _savePlans([...await _plans(), plan.copyWith(isActive: false)]);
    if (activate) await activatePlan(plan.userId, plan.id);
  }

  @override
  Future<void> updatePlan(MealPlan plan) async => _savePlans([
        for (final p in await _plans()) p.id == plan.id ? p.copyWith(name: plan.name, days: plan.days) : p,
      ]);

  @override
  Future<void> activatePlan(String userId, String planId) async => _savePlans([
        for (final p in await _plans())
          if (p.userId != userId || (p.id == planId && p.isActive))
            p
          else
            p.copyWith(isActive: p.id == planId, activatedAt: p.id == planId ? DateTime.now() : null),
      ]);

  @override
  Future<void> deletePlan(String userId, String planId) async => _savePlans([
        for (final p in await _plans())
          if (p.id != planId) p,
      ]);

  Future<Map<String, dynamic>> _logs(String userId) async {
    final raw = (await SharedPreferences.getInstance()).getString(_logsKey(userId));
    return raw == null ? {} : Map<String, dynamic>.from(jsonDecode(raw) as Map);
  }

  @override
  Future<List<MealPlanLog>> getLogs(String userId, DateTime start, DateTime end) async {
    final from = _dateOnly(start), to = _dateOnly(end);
    return [
      for (final MapEntry(:key, :value) in (await _logs(userId)).entries)
        if (key.compareTo(from) >= 0 && key.compareTo(to) <= 0)
          MealPlanLog.fromJson(Map<String, dynamic>.from(value as Map)),
    ];
  }

  @override
  Future<void> saveLog(String userId, MealPlanLog log) async {
    final logs = await _logs(userId);
    logs[_dateOnly(log.date)] = log.toJson();
    await (await SharedPreferences.getInstance()).setString(_logsKey(userId), jsonEncode(logs));
  }
}
