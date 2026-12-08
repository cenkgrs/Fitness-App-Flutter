import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/features/nutrition/data/dish_catalog.dart';
import 'package:repwise/features/nutrition/data/international_dishes.dart';
import 'package:repwise/features/nutrition/data/turkish_dishes.dart';

void main() {
  test('search ignores case and Turkish diacritics', () {
    expect(searchDishes('MERCİMEK').map((d) => d.id), containsAll(['tr_mercimek_corbasi', 'tr_mercimek_koftesi']));
    expect(searchDishes('corba').length, greaterThanOrEqualTo(7));
    expect(searchDishes('iskender').single.id, 'tr_iskender');
  });

  test('search ignores European accents', () {
    expect(searchDishes('rührei').single.id, 'intl_scrambled_eggs');
    expect(searchDishes('ruhrei').single.id, 'intl_scrambled_eggs');
    expect(searchDishes('oeufs brouilles').single.id, 'intl_scrambled_eggs');
    expect(searchDishes('lasana').single.id, 'intl_lasagna');
  });

  test('search matches names in any language and needs every word', () {
    expect(searchDishes('lentil soup').single.id, 'tr_mercimek_corbasi');
    expect(searchDishes('tavuk döner').map((d) => d.id), ['tr_tavuk_doner', 'tr_tavuk_durum']);
    expect(searchDishes('tavuk pilav').single.id, 'intl_teriyaki_chicken');
    expect(searchDishes('lahmacun pizza'), isEmpty);
    expect(searchDishes('pizza').map((d) => d.id), containsAll(['intl_pizza_margherita', 'intl_pizza_pepperoni']));
    expect(searchDishes('Kartoffelsalat').single.id, 'intl_potato_salad');
  });

  test("the user's own cuisine ranks first", () {
    // "tavuk" hits both Turkish dishes and international chicken dishes.
    final tr = searchDishes('tavuk', languageCode: 'tr');
    expect(tr.first.isTurkish, isTrue);
    final en = searchDishes('chicken', languageCode: 'en');
    expect(en.first.isTurkish, isFalse);
  });

  test('browse shows the local cuisine', () {
    expect(browseDishes('tr'), same(turkishDishes));
    expect(browseDishes('de'), same(internationalDishes));
  });

  test('foods are named for the locale', () {
    final soup = dishById('tr_mercimek_corbasi')!;
    expect(soup.toFood('tr').name, 'Mercimek çorbası');
    expect(soup.toFood('en').name, 'Lentil soup (Mercimek çorbası)');
    expect(dishById('tr_lahmacun')!.toFood('de').name, 'Lahmacun');

    final eggs = dishById('intl_scrambled_eggs')!;
    expect(eggs.toFood('en').name, 'Scrambled eggs');
    expect(eggs.toFood('tr').name, 'Çırpılmış yumurta');
    expect(eggs.toFood('de').name, 'Rührei');
    expect(eggs.toFood('es').name, 'Huevos revueltos');
    expect(eggs.toFood('fr').name, 'Œufs brouillés');
  });

  test('every dish has a portion, every language and sane macros', () {
    final ids = <String>{};
    for (final d in allDishes) {
      expect(ids.add(d.id), isTrue, reason: 'duplicate ${d.id}');
      expect(d.portions, isNotEmpty, reason: d.id);
      if (!d.isTurkish) {
        expect(d.localNames.keys, containsAll(['de', 'es', 'fr']), reason: d.id);
      }
      // Energy from macros should land near the stated calories.
      final fromMacros = d.protein * 4 + d.carbs * 4 + d.fat * 9;
      expect((fromMacros - d.kcal).abs(), lessThan(d.kcal * 0.2 + 12), reason: d.id);
    }
    expect(internationalDishes.length, greaterThanOrEqualTo(100));
  });
}
