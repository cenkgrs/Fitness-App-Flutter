import 'package:supabase_flutter/supabase_flutter.dart' as sb;
import 'package:uuid/uuid.dart';
import '../../features/nutrition/domain/training_fuel.dart';
import '../models/models.dart';

/// What the user asked for when creating a plan with AI.
class MealPlanRequest {
  final int mealsPerDay;

  /// Foods to leave out: allergies, dislikes.
  final String avoid;

  /// Anything else ("quick breakfasts", "cook once for two days").
  final String wishes;

  const MealPlanRequest({required this.mealsPerDay, this.avoid = '', this.wishes = ''});
}

class MealPlanDraft {
  final String name;
  final List<MealPlanDay> days;
  const MealPlanDraft(this.name, this.days);
}

abstract class AIMealPlanner {
  /// A week of meals; [targets] holds each day's goals, Monday first.
  Future<MealPlanDraft> generate({
    required MealPlanRequest request,
    required List<DayFuel> targets,
    required NutritionPreference preference,
    required String locale,
    String country = '',
  });
}

class SupabaseAIMealPlanner implements AIMealPlanner {
  final sb.SupabaseClient _client;
  static const _uuid = Uuid();
  SupabaseAIMealPlanner(this._client);

  @override
  Future<MealPlanDraft> generate({
    required MealPlanRequest request,
    required List<DayFuel> targets,
    required NutritionPreference preference,
    required String locale,
    String country = '',
  }) async {
    final response = await _client.functions.invoke('ai-coach', body: {
      'action': 'generate_meal_plan',
      'locale': locale,
      'country': country,
      'preference': preference.name,
      'mealsPerDay': request.mealsPerDay,
      'avoid': request.avoid.trim(),
      'wishes': request.wishes.trim(),
      'targets': [
        for (final (i, t) in targets.indexed)
          {
            'dayOfWeek': i + 1,
            'trainingDay': t.type != FuelDayType.rest,
            'calories': t.calories,
            'proteinG': t.proteinG,
            'carbsG': t.carbsG,
            'fatG': t.fatG,
          },
      ],
    });
    return parse(Map<String, dynamic>.from(response.data as Map));
  }

  static MealPlanDraft parse(Map<String, dynamic> json) {
    double number(Object? v) => v is num && v > 0 ? v.toDouble() : 0;
    return MealPlanDraft(
      json['name'] as String? ?? '',
      [
        for (final rawDay in json['days'] as List<dynamic>? ?? const [])
          MealPlanDay(
            dayOfWeek: (rawDay['dayOfWeek'] as num).toInt(),
            meals: [
              for (final rawMeal in rawDay['meals'] as List<dynamic>? ?? const [])
                PlannedMeal(
                  id: _uuid.v4(),
                  type: enumFromString(MealType.values, rawMeal['type'] as String?, MealType.snack),
                  name: (rawMeal['name'] as String? ?? '').trim(),
                  items: [
                    for (final item in rawMeal['items'] as List<dynamic>? ?? const [])
                      MealEntry(
                        id: _uuid.v4(),
                        name: item['name'] as String? ?? '',
                        quantityGrams: number(item['quantityGrams']),
                        calories: number(item['calories']),
                        proteinG: number(item['proteinG']),
                        carbsG: number(item['carbsG']),
                        fatG: number(item['fatG']),
                      ),
                  ],
                ),
            ],
          ),
      ],
    );
  }
}
