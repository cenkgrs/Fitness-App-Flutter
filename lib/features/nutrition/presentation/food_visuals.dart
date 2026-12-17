import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_icons.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/models/models.dart';
import '../data/dish_catalog.dart';

/// Broad kinds of food, to colour the list and filter it.
enum FoodGroup { grains, protein, dairy, vegetables, fruit, meals, sweets, drinks }

Color foodGroupColor(FoodGroup group) => switch (group) {
      FoodGroup.grains => AppColors.amber,
      FoodGroup.protein => AppColors.terracotta,
      FoodGroup.dairy => AppColors.sky,
      FoodGroup.vegetables => AppColors.olive,
      FoodGroup.fruit => AppColors.rose,
      FoodGroup.meals => AppColors.teal,
      FoodGroup.sweets => AppColors.plum,
      FoodGroup.drinks => AppColors.slate,
    };

IconData foodGroupIcon(FoodGroup group) => switch (group) {
      FoodGroup.grains => AppIcons.bread,
      FoodGroup.protein => AppIcons.cow,
      FoodGroup.dairy => AppIcons.cheese,
      FoodGroup.vegetables => AppIcons.carrot,
      FoodGroup.fruit => AppIcons.orangeSlice,
      FoodGroup.meals => AppIcons.bowlFood,
      FoodGroup.sweets => AppIcons.cookie,
      FoodGroup.drinks => AppIcons.pintGlass,
    };

String foodGroupLabel(AppLocalizations l10n, FoodGroup group) => switch (group) {
      FoodGroup.grains => l10n.foodGroupGrains,
      FoodGroup.protein => l10n.foodGroupProtein,
      FoodGroup.dairy => l10n.foodGroupDairy,
      FoodGroup.vegetables => l10n.foodGroupVegetables,
      FoodGroup.fruit => l10n.foodGroupFruit,
      FoodGroup.meals => l10n.foodGroupMeals,
      FoodGroup.sweets => l10n.foodGroupSweets,
      FoodGroup.drinks => l10n.foodGroupDrinks,
    };

/// First match wins, so the specific comes before the general: "milk
/// chocolate" is a sweet, "rice cake" isn't a cake. Matched against the
/// English name of bundled dishes, and against whatever a package says.
final List<(RegExp, FoodGroup, IconData)> _rules = [
  for (final (words, group, icon) in const [
    ('rice cakes?', FoodGroup.grains, AppIcons.grains),
    ('tuna in water', FoodGroup.protein, AppIcons.fish),
    ('eggplant|imam bayildi|begendi|moussaka', FoodGroup.vegetables, AppIcons.carrot),
    ('ice cream|gelato|dondurma', FoodGroup.sweets, AppIcons.iceCream),
    ('cheesecake|tiramisu|brownie|cake|kek', FoodGroup.sweets, AppIcons.cake),
    (
      'chocolate|cookies?|doughnut|baklava|pudding|kunefe|delight|halva|ashure|honey|jam|molasses|'
          'cr[eê]pe|waffles?|pancakes?|candy|biscuits?|cikolata|biskuvi|schokolade|chocolat|galletas?',
      FoodGroup.sweets,
      AppIcons.cookie
    ),
    ('latte|cappuccino|espresso|coffee|kahve|kaffee|cafe', FoodGroup.drinks, AppIcons.coffee),
    ('pizza|lahmacun|pide', FoodGroup.meals, AppIcons.pizza),
    (
      'soup|corba|ramen|pho|gazpacho|chowder|stew|chili|minestrone|dal|curry|masala',
      FoodGroup.meals,
      AppIcons.bowlSteam
    ),
    (
      'burger|cheeseburger|hot dog|sandwich|wrap|burrito|taco|quesadilla|nachos|fries|nuggets|croque',
      FoodGroup.meals,
      AppIcons.hamburger
    ),
    ('oatmeal|oats|granola|muesli|cornflakes|quinoa|bulgur|yulaf', FoodGroup.grains, AppIcons.grains),
    (
      'salmon nigiri|california roll|paella|poke bowl|pad thai|fried rice|bibimbap|teriyaki|kung pao|'
          'sweet and sour|spring roll|caesar|dumplings|quiche|schnitzel|falafel|mac and cheese',
      FoodGroup.meals,
      AppIcons.bowlFood
    ),
    ('shake|juice|cola|smoothie|ayran|soda|tea|water|suyu|saft|jus', FoodGroup.drinks, AppIcons.pintGlass),
    ('salmon|tuna|fish|bass|anchovies|mussels|shrimps?|balik|ton', FoodGroup.protein, AppIcons.fish),
    ('avocado|guacamole', FoodGroup.vegetables, AppIcons.avocado),
    ('eggs?|omelette|menemen|yumurta', FoodGroup.protein, AppIcons.egg),
    ('peanut|almonds?|hazelnuts?|walnuts?|tahini|chickpeas?|findik|fistik', FoodGroup.protein, AppIcons.acorn),
    ('pasta|spaghetti|lasagna|risotto|gozleme|boregi', FoodGroup.meals, AppIcons.bowlFood),
    (
      'bread|bagel|baguette|croissant|naan|pretzel|simit|pogaca|acma|bazlama|lavash|toast|ekmek|brot|pain',
      FoodGroup.grains,
      AppIcons.bread
    ),
    ('salad|salata', FoodGroup.vegetables, AppIcons.carrot),
    ('chicken|turkey|tavuk', FoodGroup.protein, AppIcons.bird),
    (
      'beef|steak|ham|bacon|kebab|doner|meatballs|sucuk|bratwurst|currywurst|sausage|tofu|protein|dana|kofte',
      FoodGroup.protein,
      AppIcons.cow
    ),
    (
      'yogh?urt|yogurt|cheese|mozzarella|cheddar|milk|kefir|cacik|butter|peynir|sut|kase|milch|queso|fromage',
      FoodGroup.dairy,
      AppIcons.cheese
    ),
    (
      'banana|apple|orange|strawberries|blueberries|grapes|mango|watermelon|apricot|fig|dates|elma|muz',
      FoodGroup.fruit,
      AppIcons.orangeSlice
    ),
    (
      'broccoli|tomato|cucumber|olives?|vegetables?|beans?|ratatouille|hummus|lentil|vine leaves|tomaten?',
      FoodGroup.vegetables,
      AppIcons.carrot
    ),
    ('rice|pilaf|potatoe?s?|pirinc|reis|arroz|riz', FoodGroup.grains, AppIcons.grains),
  ])
    (RegExp('\\b(?:$words)\\b'), group, icon),
];

/// What kind of food this is, and an icon for it. Names that say nothing
/// fall back on what the food is mostly made of.
(FoodGroup, IconData) foodLook(Food food) {
  final name = foldText(dishById(food.id)?.nameEn ?? food.name).replaceAll('ı', 'i');
  for (final (pattern, group, icon) in _rules) {
    if (pattern.hasMatch(name)) return (group, icon);
  }
  final protein = food.proteinPer100g * 4, carbs = food.carbsPer100g * 4, fat = food.fatPer100g * 9;
  if (protein >= carbs && protein >= fat) return (FoodGroup.protein, AppIcons.package);
  return carbs >= fat ? (FoodGroup.grains, AppIcons.package) : (FoodGroup.dairy, AppIcons.package);
}

/// [foods] with neighbouring kinds mixed, keeping each kind's own order, so
/// browsing doesn't open on a wall of the same thing.
List<Food> mixedByGroup(List<Food> foods) {
  final queues = <FoodGroup, List<Food>>{};
  for (final f in foods) {
    (queues[foodLook(f).$1] ??= []).add(f);
  }
  return [
    for (var i = 0; queues.values.any((q) => i < q.length); i++)
      for (final q in queues.values)
        if (i < q.length) q[i],
  ];
}
