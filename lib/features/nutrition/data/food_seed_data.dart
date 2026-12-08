import '../../../shared/models/models.dart';

/// Small built-in food database standing in for a real nutrition API.
const List<Food> seedFoods = [
  Food(
      id: 'f1',
      name: 'Tavuk Göğsü (Pişmiş)',
      caloriesPer100g: 165,
      proteinPer100g: 31,
      carbsPer100g: 0,
      fatPer100g: 3.6),
  Food(id: 'f2', name: 'Pirinç Pilavı', caloriesPer100g: 130, proteinPer100g: 2.7, carbsPer100g: 28, fatPer100g: 0.3),
  Food(id: 'f3', name: 'Yulaf Ezmesi', caloriesPer100g: 389, proteinPer100g: 16.9, carbsPer100g: 66, fatPer100g: 6.9),
  Food(id: 'f4', name: 'Muz', caloriesPer100g: 89, proteinPer100g: 1.1, carbsPer100g: 23, fatPer100g: 0.3),
  Food(
      id: 'f5',
      name: 'Whey Protein Tozu',
      brand: 'Generic',
      caloriesPer100g: 380,
      proteinPer100g: 75,
      carbsPer100g: 8,
      fatPer100g: 6),
  Food(id: 'f6', name: 'Yumurta', caloriesPer100g: 155, proteinPer100g: 13, carbsPer100g: 1.1, fatPer100g: 11),
  Food(id: 'f7', name: 'Badem', caloriesPer100g: 579, proteinPer100g: 21, carbsPer100g: 22, fatPer100g: 50),
  Food(id: 'f8', name: 'Zeytinyağı', caloriesPer100g: 884, proteinPer100g: 0, carbsPer100g: 0, fatPer100g: 100),
  Food(id: 'f9', name: 'Somon', caloriesPer100g: 208, proteinPer100g: 20, carbsPer100g: 0, fatPer100g: 13),
  Food(
      id: 'f10',
      name: 'Tam Buğday Ekmeği',
      caloriesPer100g: 247,
      proteinPer100g: 13,
      carbsPer100g: 41,
      fatPer100g: 3.4),
];
