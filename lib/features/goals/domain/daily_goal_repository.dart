import '../../../shared/models/models.dart';

/// The user's own goals: one-off ones per day, and recurring ones.
abstract class DailyGoalRepository {
  /// Daily rows from [start] to [end], both days included.
  Future<List<DailyGoal>> getBetween(String userId, DateTime start, DateTime end);
  Future<void> add(DailyGoal goal);
  Future<void> setDone(DailyGoal goal, bool done);
  Future<void> remove(DailyGoal goal);

  /// Every recurring goal, stopped ones included (they still count for the
  /// days they were on).
  Future<List<RecurringGoal>> getRecurring(String userId);
  Future<void> addRecurring(RecurringGoal goal);

  /// Stops [goal] from today on.
  Future<void> stopRecurring(RecurringGoal goal, DateTime at);
}
