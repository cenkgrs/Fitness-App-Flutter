import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/features/nutrition/presentation/widgets/edit_entry_sheet.dart';
import 'package:repwise/shared/models/models.dart';

void main() {
  test('changing the amount scales every nutrient', () {
    const entry = MealEntry(
      id: 'e',
      foodId: 'f',
      name: 'Rice',
      quantityGrams: 200,
      calories: 260,
      proteinG: 5,
      carbsG: 56,
      fatG: 0.6,
    );
    final scaled = scaleEntry(entry, 150);
    expect(scaled.quantityGrams, 150);
    expect(scaled.calories, closeTo(195, 0.001));
    expect(scaled.proteinG, closeTo(3.75, 0.001));
    expect(scaled.carbsG, closeTo(42, 0.001));
    expect(scaled.fatG, closeTo(0.45, 0.001));
    expect(scaled.id, 'e');
    expect(scaled.foodId, 'f');
  });

  test('entries without a weight are left as they are', () {
    const quickAdd = MealEntry(
      id: 'q',
      name: 'Quick add',
      quantityGrams: 0,
      calories: 300,
      proteinG: 20,
      carbsG: 30,
      fatG: 10,
      isQuickAdd: true,
    );
    expect(scaleEntry(quickAdd, 100), same(quickAdd));
  });
}
