import '../../../shared/models/models.dart';

/// Household measures a dish is usually eaten in.
enum PortionUnit { serving, bowl, ladle, slice, piece, glass, tbsp, handful, skewer, wrap }

class Portion {
  final PortionUnit unit;
  final double grams;
  const Portion(this.unit, this.grams);
}

/// A home-style Turkish dish with typical portions. Macros are per 100 g,
/// approximate values for the usual home/restaurant recipe.
class Dish {
  final String id;
  final String nameTr;
  final String nameEn;
  final double kcal;
  final double protein;
  final double carbs;
  final double fat;
  final List<Portion> portions;

  const Dish(this.id, this.nameTr, this.nameEn, this.kcal, this.protein, this.carbs, this.fat, this.portions);

  /// Turkish users see the Turkish name; everyone else gets the English
  /// one with the Turkish name alongside, since many dishes are known by it.
  Food toFood(String languageCode) => Food(
        id: id,
        name: languageCode == 'tr' || nameEn == nameTr ? nameTr : '$nameEn ($nameTr)',
        caloriesPer100g: kcal,
        proteinPer100g: protein,
        carbsPer100g: carbs,
        fatPer100g: fat,
      );
}

const _serving = PortionUnit.serving;
const _bowl = PortionUnit.bowl;
const _ladle = PortionUnit.ladle;
const _slice = PortionUnit.slice;
const _piece = PortionUnit.piece;
const _glass = PortionUnit.glass;
const _tbsp = PortionUnit.tbsp;
const _handful = PortionUnit.handful;
const _skewer = PortionUnit.skewer;
const _wrap = PortionUnit.wrap;

const List<Dish> turkishDishes = [
  // Çorbalar
  Dish('tr_mercimek_corbasi', 'Mercimek çorbası', 'Lentil soup', 56, 3.2, 8.5, 1.2, [Portion(_bowl, 300), Portion(_ladle, 150)]),
  Dish('tr_ezogelin', 'Ezogelin çorbası', 'Ezogelin soup', 60, 2.8, 9.5, 1.4, [Portion(_bowl, 300), Portion(_ladle, 150)]),
  Dish('tr_yayla_corbasi', 'Yayla çorbası', 'Yogurt rice soup', 58, 2.6, 7, 2.2, [Portion(_bowl, 300), Portion(_ladle, 150)]),
  Dish('tr_domates_corbasi', 'Domates çorbası', 'Tomato soup', 45, 1.2, 6.5, 1.8, [Portion(_bowl, 300), Portion(_ladle, 150)]),
  Dish('tr_tavuk_corbasi', 'Tavuk çorbası', 'Chicken noodle soup', 40, 2.8, 5, 1, [Portion(_bowl, 300), Portion(_ladle, 150)]),
  Dish('tr_iskembe', 'İşkembe çorbası', 'Tripe soup', 70, 6, 2.5, 4, [Portion(_bowl, 300)]),
  Dish('tr_tarhana', 'Tarhana çorbası', 'Tarhana soup', 55, 2, 8, 1.6, [Portion(_bowl, 300), Portion(_ladle, 150)]),

  // Ana yemekler
  Dish('tr_kuru_fasulye', 'Kuru fasulye', 'White bean stew', 120, 7, 13, 4.5, [Portion(_serving, 250), Portion(_ladle, 150)]),
  Dish('tr_nohut', 'Nohut yemeği', 'Chickpea stew', 125, 6.5, 15, 4.5, [Portion(_serving, 250), Portion(_ladle, 150)]),
  Dish('tr_taze_fasulye', 'Zeytinyağlı taze fasulye', 'Green beans in olive oil', 70, 1.8, 7, 4, [Portion(_serving, 200)]),
  Dish('tr_karniyarik', 'Karnıyarık', 'Stuffed eggplant', 130, 6, 7, 9, [Portion(_piece, 250)]),
  Dish('tr_imam_bayildi', 'İmam bayıldı', 'Imam bayildi', 110, 1.5, 8, 8.5, [Portion(_piece, 250)]),
  Dish('tr_musakka', 'Patlıcan musakka', 'Eggplant moussaka', 125, 6.5, 6, 8.5, [Portion(_serving, 250)]),
  Dish('tr_turlu', 'Türlü', 'Vegetable stew', 75, 2.5, 7, 4.2, [Portion(_serving, 250)]),
  Dish('tr_izgara_kofte', 'Izgara köfte', 'Grilled meatballs', 240, 17, 5, 17, [Portion(_piece, 30), Portion(_serving, 150)]),
  Dish('tr_kadinbudu', 'Kadınbudu köfte', 'Kadinbudu meatballs', 230, 14, 10, 15, [Portion(_piece, 70)]),
  Dish('tr_izmir_kofte', 'İzmir köfte', 'Izmir meatballs', 140, 8, 8, 8.5, [Portion(_serving, 300)]),
  Dish('tr_tavuk_sis', 'Tavuk şiş', 'Chicken shish', 150, 24, 2, 5, [Portion(_skewer, 120), Portion(_serving, 200)]),
  Dish('tr_adana', 'Adana kebap', 'Adana kebab', 260, 17, 2, 21, [Portion(_skewer, 120), Portion(_serving, 200)]),
  Dish('tr_et_doner', 'Et döner', 'Beef doner', 215, 18, 3, 14.5, [Portion(_serving, 150)]),
  Dish('tr_tavuk_doner', 'Tavuk döner', 'Chicken doner', 175, 20, 3, 9, [Portion(_serving, 150)]),
  Dish('tr_tavuk_durum', 'Tavuk dürüm', 'Chicken doner wrap', 230, 12, 25, 9, [Portion(_wrap, 300)]),
  Dish('tr_et_durum', 'Et dürüm', 'Beef doner wrap', 250, 12, 24, 12, [Portion(_wrap, 300)]),
  Dish('tr_iskender', 'İskender', 'Iskender kebab', 190, 11, 12, 11, [Portion(_serving, 350)]),
  Dish('tr_lahmacun', 'Lahmacun', 'Lahmacun', 235, 10, 33, 7, [Portion(_piece, 120)]),
  Dish('tr_kiymali_pide', 'Kıymalı pide', 'Minced meat pide', 250, 11, 33, 8, [Portion(_slice, 100), Portion(_serving, 300)]),
  Dish('tr_kasarli_pide', 'Kaşarlı pide', 'Cheese pide', 270, 12, 32, 10.5, [Portion(_slice, 100), Portion(_serving, 300)]),
  Dish('tr_manti', 'Mantı', 'Turkish dumplings', 165, 7, 21, 6, [Portion(_serving, 300)]),
  Dish('tr_tavuk_sote', 'Tavuk sote', 'Chicken saute', 135, 15, 4, 6.5, [Portion(_serving, 250)]),
  Dish('tr_tavuk_but', 'Fırın tavuk but', 'Roast chicken thigh', 190, 25, 0, 10, [Portion(_piece, 120)]),
  Dish('tr_hunkar', 'Hünkar beğendi', 'Hunkar begendi', 170, 9, 8, 11.5, [Portion(_serving, 300)]),
  Dish('tr_menemen', 'Menemen', 'Menemen', 95, 5, 5, 6.5, [Portion(_serving, 250)]),
  Dish('tr_sucuklu_yumurta', 'Sucuklu yumurta', 'Eggs with sucuk', 230, 13, 1.5, 19, [Portion(_serving, 150)]),
  Dish('tr_kiyma', 'Dana kıyma (pişmiş)', 'Cooked ground beef', 250, 26, 0, 16, [Portion(_serving, 100), Portion(_tbsp, 20)]),
  Dish('tr_levrek', 'Izgara levrek', 'Grilled sea bass', 125, 24, 0, 3, [Portion(_serving, 200)]),
  Dish('tr_hamsi', 'Hamsi tava', 'Fried anchovies', 240, 18, 7, 15.5, [Portion(_serving, 200)]),
  Dish('tr_ton', 'Ton balığı (suda)', 'Tuna in water', 116, 26, 0, 1, [Portion(_serving, 120)]),

  // Pilav, makarna, hamur işi
  Dish('tr_pirinc_pilavi', 'Tereyağlı pirinç pilavı', 'Buttered rice pilaf', 160, 3, 28, 4, [Portion(_serving, 200), Portion(_tbsp, 25)]),
  Dish('tr_bulgur_pilavi', 'Bulgur pilavı', 'Bulgur pilaf', 150, 4, 26, 3.5, [Portion(_serving, 200), Portion(_tbsp, 25)]),
  Dish('tr_makarna', 'Makarna (haşlanmış)', 'Pasta, boiled', 158, 5.8, 31, 0.9, [Portion(_serving, 200)]),
  Dish('tr_simit', 'Simit', 'Simit', 300, 9.5, 52, 6, [Portion(_piece, 120)]),
  Dish('tr_pogaca', 'Poğaça', 'Pogaca', 360, 8, 40, 18, [Portion(_piece, 80)]),
  Dish('tr_acma', 'Açma', 'Acma', 380, 8, 42, 20, [Portion(_piece, 90)]),
  Dish('tr_beyaz_ekmek', 'Beyaz ekmek', 'White bread', 265, 9, 50, 3, [Portion(_slice, 30)]),
  Dish('tr_bazlama', 'Bazlama', 'Bazlama flatbread', 270, 8, 52, 3, [Portion(_piece, 150)]),
  Dish('tr_lavas', 'Lavaş', 'Lavash', 275, 9, 55, 1.5, [Portion(_piece, 60)]),
  Dish('tr_su_boregi', 'Su böreği', 'Su boregi', 260, 9, 25, 14, [Portion(_slice, 120)]),
  Dish('tr_sigara_boregi', 'Sigara böreği', 'Cheese rolls', 300, 8, 28, 17, [Portion(_piece, 25)]),
  Dish('tr_gozleme', 'Peynirli gözleme', 'Cheese gozleme', 235, 9, 30, 8.5, [Portion(_piece, 200)]),

  // Kahvaltılık
  Dish('tr_beyaz_peynir', 'Beyaz peynir', 'White cheese', 260, 17, 1.5, 21, [Portion(_slice, 30)]),
  Dish('tr_kasar', 'Kaşar peyniri', 'Kashar cheese', 360, 26, 1.5, 28, [Portion(_slice, 20)]),
  Dish('tr_lor', 'Lor peyniri', 'Lor cheese', 98, 12, 3, 4, [Portion(_tbsp, 20)]),
  Dish('tr_siyah_zeytin', 'Siyah zeytin', 'Black olives', 230, 1.8, 6, 22, [Portion(_piece, 4), Portion(_handful, 30)]),
  Dish('tr_yesil_zeytin', 'Yeşil zeytin', 'Green olives', 145, 1, 3.8, 15, [Portion(_piece, 4), Portion(_handful, 30)]),
  Dish('tr_bal', 'Bal', 'Honey', 304, 0.3, 82, 0, [Portion(_tbsp, 20)]),
  Dish('tr_tahin', 'Tahin', 'Tahini', 595, 17, 21, 53.5, [Portion(_tbsp, 15)]),
  Dish('tr_pekmez', 'Pekmez', 'Grape molasses', 290, 0.5, 72, 0.2, [Portion(_tbsp, 20)]),
  Dish('tr_sucuk', 'Sucuk', 'Sucuk', 450, 20, 2, 40, [Portion(_slice, 10)]),
  Dish('tr_tereyagi', 'Tereyağı', 'Butter', 717, 0.9, 0.1, 81, [Portion(_tbsp, 14)]),
  Dish('tr_domates', 'Domates', 'Tomato', 18, 0.9, 3.9, 0.2, [Portion(_piece, 120)]),
  Dish('tr_salatalik', 'Salatalık', 'Cucumber', 15, 0.7, 3.6, 0.1, [Portion(_piece, 150)]),
  Dish('tr_hindi_fume', 'Hindi füme', 'Smoked turkey', 110, 18, 2, 3, [Portion(_slice, 15)]),

  // Süt ürünleri ve içecekler
  Dish('tr_yogurt', 'Yoğurt (tam yağlı)', 'Whole yogurt', 61, 3.5, 4.7, 3.3, [Portion(_bowl, 200), Portion(_tbsp, 20)]),
  Dish('tr_suzme_yogurt', 'Süzme yoğurt', 'Strained yogurt', 110, 8.5, 4, 7, [Portion(_bowl, 150), Portion(_tbsp, 30)]),
  Dish('tr_ayran', 'Ayran', 'Ayran', 36, 1.8, 2.6, 2, [Portion(_glass, 250)]),
  Dish('tr_sut', 'Süt (yarım yağlı)', 'Semi-skimmed milk', 46, 3.3, 4.8, 1.5, [Portion(_glass, 250)]),
  Dish('tr_kefir', 'Kefir', 'Kefir', 55, 3.3, 4.5, 2.5, [Portion(_glass, 250)]),

  // Salata ve meze
  Dish('tr_coban_salata', 'Çoban salatası', 'Shepherd salad', 60, 1, 4.5, 4.3, [Portion(_serving, 150)]),
  Dish('tr_cacik', 'Cacık', 'Cacik', 45, 2.5, 3.5, 2.3, [Portion(_bowl, 200)]),
  Dish('tr_humus', 'Humus', 'Hummus', 170, 7, 14, 10, [Portion(_tbsp, 30)]),
  Dish('tr_yaprak_sarma', 'Zeytinyağlı yaprak sarma', 'Stuffed vine leaves', 165, 2.5, 22, 7.5, [Portion(_piece, 25)]),
  Dish('tr_mercimek_koftesi', 'Mercimek köftesi', 'Lentil patties', 150, 6, 25, 3.5, [Portion(_piece, 30)]),
  Dish('tr_ezme', 'Ezme', 'Spicy tomato dip', 75, 1.5, 6, 5, [Portion(_tbsp, 20)]),
  Dish('tr_kisir', 'Kısır', 'Bulgur salad', 150, 3, 22, 6, [Portion(_serving, 150)]),
  Dish('tr_cig_kofte', 'Çiğ köfte', 'Cig kofte', 160, 4.5, 30, 2.5, [Portion(_piece, 30), Portion(_wrap, 250)]),
  Dish('tr_midye_dolma', 'Midye dolma', 'Stuffed mussels', 170, 7, 22, 6, [Portion(_piece, 25)]),

  // Tatlılar
  Dish('tr_baklava', 'Fıstıklı baklava', 'Pistachio baklava', 430, 7, 50, 23, [Portion(_piece, 40)]),
  Dish('tr_sutlac', 'Sütlaç', 'Rice pudding', 120, 3.5, 20, 3, [Portion(_bowl, 200)]),
  Dish('tr_kunefe', 'Künefe', 'Kunefe', 330, 8, 40, 15.5, [Portion(_serving, 150)]),
  Dish('tr_lokum', 'Lokum', 'Turkish delight', 360, 0.2, 90, 0.2, [Portion(_piece, 12)]),
  Dish('tr_helva', 'Tahin helvası', 'Tahini halva', 520, 13, 55, 28, [Portion(_slice, 30)]),
  Dish('tr_asure', 'Aşure', 'Ashure', 130, 2.8, 26, 2, [Portion(_bowl, 200)]),

  // Atıştırmalık ve meyve
  Dish('tr_leblebi', 'Leblebi', 'Roasted chickpeas', 360, 21, 58, 5.5, [Portion(_handful, 30)]),
  Dish('tr_findik', 'Fındık', 'Hazelnuts', 628, 15, 17, 61, [Portion(_handful, 30)]),
  Dish('tr_ceviz', 'Ceviz', 'Walnuts', 654, 15, 14, 65, [Portion(_handful, 30)]),
  Dish('tr_kuru_kayisi', 'Kuru kayısı', 'Dried apricot', 241, 3.4, 63, 0.5, [Portion(_piece, 8)]),
  Dish('tr_kuru_incir', 'Kuru incir', 'Dried fig', 249, 3.3, 64, 0.9, [Portion(_piece, 20)]),
  Dish('tr_hurma', 'Hurma', 'Dates', 282, 2.5, 75, 0.4, [Portion(_piece, 8)]),
  Dish('tr_elma', 'Elma', 'Apple', 52, 0.3, 14, 0.2, [Portion(_piece, 180)]),
  Dish('tr_portakal', 'Portakal', 'Orange', 47, 0.9, 12, 0.1, [Portion(_piece, 180)]),
  Dish('tr_karpuz', 'Karpuz', 'Watermelon', 30, 0.6, 7.6, 0.2, [Portion(_slice, 300)]),
];

final Map<String, Dish> _byId = {for (final d in turkishDishes) d.id: d};

Dish? dishById(String id) => _byId[id];

/// Lowercases with Turkish rules and drops diacritics, so "mercimek",
/// "MERCİMEK" and "Mercimek" all match, and "corba" finds "çorba".
String foldTurkish(String s) {
  const map = {'ç': 'c', 'ğ': 'g', 'ı': 'i', 'ö': 'o', 'ş': 's', 'ü': 'u', 'â': 'a', 'î': 'i', 'û': 'u'};
  final lower = s.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();
  final buf = StringBuffer();
  for (final ch in lower.split('')) {
    buf.write(map[ch] ?? ch);
  }
  return buf.toString();
}

/// Dishes whose Turkish or English name contains every word of [query].
List<Dish> searchDishes(String query) {
  final words = foldTurkish(query).split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
  if (words.isEmpty) return const [];
  return turkishDishes.where((d) {
    final hay = '${foldTurkish(d.nameTr)} ${foldTurkish(d.nameEn)}';
    return words.every(hay.contains);
  }).toList();
}
