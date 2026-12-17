import 'package:uuid/uuid.dart';
import '../../../shared/models/models.dart';

const _uuid = Uuid();

/// Diary entries logged by ticking [mealId] carry this id prefix, so
/// unticking finds them even if they were moved to another meal.
String planEntryPrefix(String mealId) => 'plan:$mealId:';

/// [meal]'s foods as diary entries.
List<MealEntry> diaryEntriesFor(PlannedMeal meal) => [
      for (final (i, e) in meal.items.indexed)
        MealEntry(
          id: '${planEntryPrefix(meal.id)}$i',
          foodId: e.foodId,
          name: e.name,
          quantityGrams: e.quantityGrams,
          calories: e.calories,
          proteinG: e.proteinG,
          carbsG: e.carbsG,
          fatG: e.fatG,
          isQuickAdd: e.isQuickAdd,
        ),
    ];

/// The day's plan record: the saved log if there is one, otherwise what the
/// active plan asks for on [date]. Null when no plan covered that day.
///
/// Past days keep the plan as it was. On [today] edits to the plan show at
/// once, next to whatever was already eaten from the earlier version.
MealPlanLog? planLogFor(DateTime date, MealPlan? active, MealPlanLog? saved, {required DateTime today}) {
  final day = DateTime(date.year, date.month, date.day);
  if (saved != null && saved.planned.isNotEmpty) {
    if (active == null || day != DateTime(today.year, today.month, today.day)) return saved;
    final current = active.dayFor(day).meals.where((m) => m.items.isNotEmpty).toList();
    final ids = {for (final m in current) m.id};
    final planned = [
      for (final m in saved.planned)
        if (saved.eaten.contains(m.id) && !ids.contains(m.id)) m,
      ...current,
    ];
    return planned.isEmpty ? null : MealPlanLog(date: day, planned: planned, eaten: saved.eaten);
  }
  if (active == null) return null;
  final since = active.activatedAt ?? active.createdAt;
  if (day.isBefore(DateTime(since.year, since.month, since.day))) return null;
  final planned = active.dayFor(day).meals.where((m) => m.items.isNotEmpty).toList();
  return planned.isEmpty ? null : MealPlanLog(date: day, planned: planned);
}

/// Portions of an AI-written day nudged so its calories meet [target]: the
/// model gets the foods right but rarely the sums. Capped so no portion
/// turns silly, and rounded to 5 g.
MealPlanDay fitDayToCalories(MealPlanDay day, int target) {
  if (day.calories <= 0 || target <= 0) return day;
  final factor = (target / day.calories).clamp(0.6, 1.6);
  MealEntry scale(MealEntry e) {
    if (e.quantityGrams <= 0) return e;
    final grams = ((e.quantityGrams * factor) / 5).round().clamp(1, 1000) * 5.0;
    final f = grams / e.quantityGrams;
    return MealEntry(
      id: e.id,
      foodId: e.foodId,
      name: e.name,
      quantityGrams: grams,
      calories: e.calories * f,
      proteinG: e.proteinG * f,
      carbsG: e.carbsG * f,
      fatG: e.fatG * f,
      isQuickAdd: e.isQuickAdd,
    );
  }

  return day.copyWith(meals: [for (final m in day.meals) m.copyWith(items: m.items.map(scale).toList())]);
}

/// [meals] copied with ids of their own, so ticking one day's copy never
/// touches another's.
List<PlannedMeal> copyMeals(List<PlannedMeal> meals) => [for (final m in meals) m.copyWith(id: _uuid.v4())];
