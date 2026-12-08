import 'dart:typed_data';
import '../models/models.dart';

/// AI-assisted meal logging: free text (e.g. "3 eggs, 100g rice") or a
/// photo of the plate → structured entries. Kept separate from
/// [AIWorkoutCoach] — a nutrition-domain concern, not a workout one.
abstract class AIFoodParser {
  Future<List<MealEntry>> parseMealText(String text, {required String locale});

  /// [jpeg] should already be downscaled (~1024px); [note] is optional
  /// context from the user ("half portion", "no oil").
  Future<List<MealEntry>> parseMealPhoto(Uint8List jpeg, {required String locale, String? note});
}
