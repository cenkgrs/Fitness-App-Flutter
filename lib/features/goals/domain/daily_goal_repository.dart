import '../../../shared/models/models.dart';

/// The user's own daily goals.
abstract class DailyGoalRepository {
  /// Goals from [start] to [end], both days included.
  Future<List<DailyGoal>> getBetween(String userId, DateTime start, DateTime end);
  Future<void> add(DailyGoal goal);
  Future<void> setDone(DailyGoal goal, bool done);
  Future<void> remove(DailyGoal goal);
}
