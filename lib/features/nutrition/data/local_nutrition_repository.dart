import 'package:uuid/uuid.dart';
import '../../../shared/models/models.dart';
import '../../../shared/services/local_storage_service.dart';
import '../domain/nutrition_repository.dart';
import 'food_seed_data.dart';
import 'open_food_facts_client.dart';

class LocalNutritionRepository implements NutritionRepository {
  final LocalStorageService _storage;

  LocalNutritionRepository(this._storage) {
    if (_storage.foodsBox.isEmpty) {
      for (final food in seedFoods) {
        _storage.foodsBox.put(food.id, food.toJson());
      }
    }
  }

  String _mealKey(String userId, DateTime date, MealType type) =>
      '$userId:${date.year}-${date.month}-${date.day}:${type.name}';

  @override
  Future<List<Meal>> getMealsForDate(String userId, DateTime date) async {
    final meals = <Meal>[];
    for (final type in MealType.values) {
      final raw = _storage.mealsBox.get(_mealKey(userId, date, type));
      if (raw != null) {
        meals.add(Meal.fromJson(Map<String, dynamic>.from(raw as Map)));
      }
    }
    return meals;
  }

  @override
  Future<void> saveMeal(Meal meal) async {
    await _storage.mealsBox.put(_mealKey(meal.userId, meal.date, meal.type), meal.toJson());
  }

  @override
  Future<void> removeEntry(String mealId, String entryId) async {
    for (final key in _storage.mealsBox.keys) {
      final raw = _storage.mealsBox.get(key);
      if (raw == null) continue;
      final meal = Meal.fromJson(Map<String, dynamic>.from(raw as Map));
      if (meal.id == mealId) {
        final updated = meal.copyWith(entries: meal.entries.where((e) => e.id != entryId).toList());
        await _storage.mealsBox.put(key, updated.toJson());
        return;
      }
    }
  }

  @override
  Future<List<Food>> searchFoods(String query, {String country = ''}) async {
    final all = _storage.foodsBox.values.map((raw) => Food.fromJson(Map<String, dynamic>.from(raw as Map))).toList();
    if (query.trim().isEmpty) return all;
    final lower = query.toLowerCase();
    return all.where((f) => f.name.toLowerCase().contains(lower)).toList();
  }

  @override
  Future<Food?> getFoodByBarcode(String barcode) async {
    final trimmed = barcode.trim();
    if (trimmed.isEmpty) return null;
    for (final raw in _storage.foodsBox.values) {
      final food = Food.fromJson(Map<String, dynamic>.from(raw as Map));
      if (food.id == trimmed) return food;
    }
    final client = OpenFoodFactsClient();
    final found = await client.getByBarcode(trimmed);
    if (found != null) await _storage.foodsBox.put(found.id, found.toJson());
    return found;
  }

  @override
  Future<void> addCustomFood(Food food) async {
    await _storage.foodsBox.put(food.id, food.toJson());
  }

  @override
  Future<List<WeightEntry>> getWeightEntries(String userId) async {
    return _storage.weightBox.values
        .map((raw) => WeightEntry.fromJson(Map<String, dynamic>.from(raw as Map)))
        .where((w) => w.userId == userId)
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));
  }

  @override
  Future<void> addWeightEntry(WeightEntry entry) async {
    for (final old in await getWeightEntries(entry.userId)) {
      final d = old.date;
      if (d.year == entry.date.year && d.month == entry.date.month && d.day == entry.date.day) {
        await _storage.weightBox.delete(old.id);
      }
    }
    await _storage.weightBox.put(entry.id, entry.toJson());
  }

  String _waterKey(String userId, DateTime date) => '$userId:${date.year}-${date.month}-${date.day}';

  @override
  Future<int> getWaterIntake(String userId, DateTime date) async {
    return _storage.waterIntakeBox.get(_waterKey(userId, date)) as int? ?? 0;
  }

  static Iterable<DateTime> _days(DateTime start, DateTime end) sync* {
    for (var d = DateTime(start.year, start.month, start.day);
        !d.isAfter(end);
        d = DateTime(d.year, d.month, d.day + 1)) {
      yield d;
    }
  }

  @override
  Future<List<Meal>> getMealsBetween(String userId, DateTime start, DateTime end) async => [
        for (final day in _days(start, end)) ...await getMealsForDate(userId, day),
      ];

  @override
  Future<Map<DateTime, int>> getWaterBetween(String userId, DateTime start, DateTime end) async => {
        for (final day in _days(start, end))
          if (_storage.waterIntakeBox.get(_waterKey(userId, day)) case final int ml when ml > 0) day: ml,
      };

  @override
  Future<void> addWater(String userId, DateTime date, int amountMl) async {
    final key = _waterKey(userId, date);
    final current = _storage.waterIntakeBox.get(key) as int? ?? 0;
    await _storage.waterIntakeBox.put(key, current + amountMl);
  }
}

// Re-export a fresh id helper for callers building new entries.
String newId() => const Uuid().v4();
