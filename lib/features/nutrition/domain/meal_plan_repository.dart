import '../../../shared/models/models.dart';

/// Meal plans and the daily record of which planned meals were eaten.
abstract class MealPlanRepository {
  /// Every plan the user keeps, newest first.
  Future<List<MealPlan>> getPlans(String userId);

  /// Stores a new plan; with [activate] it replaces the active one (which
  /// stays in the library).
  Future<void> addPlan(MealPlan plan, {bool activate = true});
  Future<void> updatePlan(MealPlan plan);
  Future<void> activatePlan(String userId, String planId);
  Future<void> deletePlan(String userId, String planId);

  /// Saved logs from [start] to [end], both included. Days nothing was
  /// ticked have none.
  Future<List<MealPlanLog>> getLogs(String userId, DateTime start, DateTime end);
  Future<void> saveLog(String userId, MealPlanLog log);
}
