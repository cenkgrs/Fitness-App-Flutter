import '../../../shared/models/models.dart';
import 'international_dishes.dart';
import 'turkish_dishes.dart';

/// Household measures a dish is usually eaten in.
enum PortionUnit { serving, bowl, ladle, slice, piece, glass, cup, tbsp, scoop, handful, skewer, wrap }

class Portion {
  final PortionUnit unit;
  final double grams;
  const Portion(this.unit, this.grams);
}

/// A dish with typical portions, bundled with the app so it works offline
/// and covers home cooking that barcode databases miss. Macros are per
/// 100 g, approximate values for the usual recipe.
class Dish {
  final String id;
  final String nameTr;
  final String nameEn;

  /// Names in the other app languages (de, es, fr) for dishes that have one.
  final Map<String, String> localNames;

  /// Turkish home cooking (shown first to Turkish users) versus the
  /// international catalogue (shown first to everyone else).
  final bool isTurkish;

  final double kcal;
  final double protein;
  final double carbs;
  final double fat;
  final List<Portion> portions;

  /// A Turkish dish: known abroad by its Turkish name, so other languages
  /// see "English (Türkçe)".
  const Dish(this.id, this.nameTr, this.nameEn, this.kcal, this.protein, this.carbs, this.fat, this.portions)
      : localNames = const {},
        isTurkish = true;

  /// An international dish, named in each app language.
  const Dish.intl(
    this.id,
    this.nameEn,
    this.nameTr,
    this.localNames,
    this.kcal,
    this.protein,
    this.carbs,
    this.fat,
    this.portions,
  ) : isTurkish = false;

  String nameFor(String languageCode) {
    if (isTurkish) {
      return languageCode == 'tr' || nameEn == nameTr ? nameTr : '$nameEn ($nameTr)';
    }
    return switch (languageCode) {
      'tr' => nameTr,
      'en' => nameEn,
      _ => localNames[languageCode] ?? nameEn,
    };
  }

  Iterable<String> get allNames => [nameTr, nameEn, ...localNames.values];

  Food toFood(String languageCode) => Food(
        id: id,
        name: nameFor(languageCode),
        caloriesPer100g: kcal,
        proteinPer100g: protein,
        carbsPer100g: carbs,
        fatPer100g: fat,
      );
}

const List<Dish> allDishes = [...turkishDishes, ...internationalDishes];

final Map<String, Dish> _byId = {for (final d in allDishes) d.id: d};

Dish? dishById(String id) => _byId[id];

/// The dishes to browse before typing anything: the user's own cuisine.
List<Dish> browseDishes(String languageCode) => languageCode == 'tr' ? turkishDishes : internationalDishes;

const _plain = {
  'ç': 'c', 'ğ': 'g', 'ı': 'i', 'ö': 'o', 'ş': 's', 'ü': 'u', //
  'à': 'a', 'á': 'a', 'â': 'a', 'ä': 'a', 'ã': 'a', 'å': 'a',
  'è': 'e', 'é': 'e', 'ê': 'e', 'ë': 'e',
  'ì': 'i', 'í': 'i', 'î': 'i', 'ï': 'i',
  'ò': 'o', 'ó': 'o', 'ô': 'o', 'õ': 'o',
  'ù': 'u', 'ú': 'u', 'û': 'u',
  'ñ': 'n', 'ß': 'ss', 'œ': 'oe', 'æ': 'ae',
};

/// Lowercases (with Turkish dotted/dotless i handled) and drops accents, so
/// "MERCİMEK", "corba", "creme brulee" and "Kase" all match what people mean.
String foldText(String s) {
  final lower = s.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();
  final buf = StringBuffer();
  for (final ch in lower.split('')) {
    buf.write(_plain[ch] ?? ch);
  }
  return buf.toString();
}

final Map<String, String> _haystack = {
  for (final d in allDishes) d.id: d.allNames.map(foldText).join(' '),
};

/// Dishes whose name in any language contains every word of [query]. The
/// user's own cuisine comes first, and names that start with the query
/// rank above ones that only contain it.
List<Dish> searchDishes(String query, {String languageCode = 'en'}) {
  final words = foldText(query).split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
  if (words.isEmpty) return const [];
  final first = foldText(query.trim());
  final hits = allDishes.where((d) => words.every(_haystack[d.id]!.contains)).toList();
  int rank(Dish d) {
    final native = (languageCode == 'tr') == d.isTurkish ? 0 : 2;
    final prefix = foldText(d.nameFor(languageCode)).startsWith(first) ? 0 : 1;
    return native + prefix;
  }

  hits.sort((a, b) => rank(a).compareTo(rank(b)));
  return hits;
}
