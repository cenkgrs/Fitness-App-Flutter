import '../../../shared/models/models.dart';

abstract class NutritionRepository {
  Future<List<Meal>> getMealsForDate(String userId, DateTime date);

  /// Every meal from [start] to [end], both days included.
  Future<List<Meal>> getMealsBetween(String userId, DateTime start, DateTime end);
  Future<void> saveMeal(Meal meal);
  Future<void> removeEntry(String mealId, String entryId);

  /// [country] is an Open Food Facts country tag used to restrict results
  /// (e.g. 'Turkey'); empty means no filter.
  Future<List<Food>> searchFoods(String query, {String country = ''});
  Future<Food?> getFoodByBarcode(String barcode);
  Future<void> addCustomFood(Food food);

  Future<List<WeightEntry>> getWeightEntries(String userId);
  Future<void> addWeightEntry(WeightEntry entry);

  /// Running total for the day, in ml. 0 if nothing logged yet.
  Future<int> getWaterIntake(String userId, DateTime date);

  /// Water per day (ml) from [start] to [end], both included; days with
  /// nothing logged are left out.
  Future<Map<DateTime, int>> getWaterBetween(String userId, DateTime start, DateTime end);

  /// Adds [amountMl] to the day's running total (not a replace).
  Future<void> addWater(String userId, DateTime date, int amountMl);
}
