import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/features/nutrition/data/turkish_dishes.dart';

void main() {
  test('search ignores case and Turkish diacritics', () {
    expect(searchDishes('MERCİMEK').map((d) => d.id), containsAll(['tr_mercimek_corbasi', 'tr_mercimek_koftesi']));
    expect(searchDishes('corba').length, greaterThanOrEqualTo(7));
    expect(searchDishes('iskender').single.id, 'tr_iskender');
  });

  test('search matches English names and needs every word', () {
    expect(searchDishes('lentil soup').single.id, 'tr_mercimek_corbasi');
    expect(searchDishes('tavuk döner').map((d) => d.id), ['tr_tavuk_doner', 'tr_tavuk_durum']);
    expect(searchDishes('tavuk pilav'), isEmpty);
  });

  test('foods are named for the locale', () {
    final dish = dishById('tr_mercimek_corbasi')!;
    expect(dish.toFood('tr').name, 'Mercimek çorbası');
    expect(dish.toFood('en').name, 'Lentil soup (Mercimek çorbası)');
    expect(dishById('tr_lahmacun')!.toFood('de').name, 'Lahmacun');
  });

  test('every dish has a portion and sane macros', () {
    final ids = <String>{};
    for (final d in turkishDishes) {
      expect(ids.add(d.id), isTrue, reason: 'duplicate ${d.id}');
      expect(d.portions, isNotEmpty, reason: d.id);
      // Energy from macros should land near the stated calories.
      final fromMacros = d.protein * 4 + d.carbs * 4 + d.fat * 9;
      expect((fromMacros - d.kcal).abs(), lessThan(d.kcal * 0.2 + 12), reason: d.id);
    }
  });
}
