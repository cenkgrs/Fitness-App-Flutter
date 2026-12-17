import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/services/ad_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/ai/ai_providers.dart';
import '../../../../shared/ai/ai_consent.dart';
import '../../../../shared/models/models.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../../../subscription/presentation/controllers/subscription_gate.dart';
import '../../../subscription/presentation/controllers/subscription_providers.dart';
import '../../../subscription/presentation/widgets/reward_or_premium_sheet.dart';
import '../../data/dish_catalog.dart';
import '../controllers/nutrition_providers.dart';
import '../portion_labels.dart';
import '../food_visuals.dart';
import '../widgets/food_card.dart';
import '../widgets/meal_review_sheet.dart';
import 'barcode_scanner_screen.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/utils/number_input.dart';

class FoodLoggerScreen extends ConsumerStatefulWidget {
  final String mealType;

  /// Returns the chosen foods (as `List<MealEntry>`) to whoever opened the
  /// screen instead of logging them, e.g. to fill a meal plan.
  final bool pickOnly;
  const FoodLoggerScreen({super.key, required this.mealType, this.pickOnly = false});

  @override
  ConsumerState<FoodLoggerScreen> createState() => _FoodLoggerScreenState();
}

class _FoodLoggerScreenState extends ConsumerState<FoodLoggerScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabController = TabController(length: 2, vsync: this);
  final _searchController = TextEditingController();
  List<Food> _results = const [];
  Timer? _debounce;

  MealType get _type => MealType.values.firstWhere((t) => t.name == widget.mealType);

  @override
  void initState() {
    super.initState();
    // Needs the locale, which isn't available until after the first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) => _search(''));
    _lookForVideo();
  }

  /// Today's free photo is used up: have a video ready to offer for another.
  Future<void> _lookForVideo() async {
    try {
      if (await ref.read(freePhotosLeftProvider.future) == 0 && mounted) {
        await ref.read(adServiceProvider).loadRewarded();
      }
    } catch (_) {
      // Only a head start; the offer checks again.
    }
  }

  /// Debounced: search now hits a live external API (Open Food Facts), not
  /// just local Hive, so firing on every keystroke would spam it.
  void _onSearchChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () => _search(query));
  }

  Future<void> _search(String query) async {
    final country = ref.read(settingsControllerProvider).foodSearchCountry;
    final lang = Localizations.localeOf(context).languageCode;
    // Bundled dishes come first: they're what people actually eat and what
    // barcode databases miss. With no query, browse the user's own cuisine.
    final turkish = prefersTurkishCuisine(country: country, languageCode: lang);
    final dishes = query.trim().isEmpty
        ? browseDishes(turkish: turkish)
        : searchDishes(query, languageCode: lang, turkishFirst: turkish);
    final dishFoods = [for (final d in dishes) d.toFood(lang)];
    if (mounted && dishFoods.isNotEmpty) setState(() => _results = dishFoods);
    List<Food> results = const [];
    try {
      results = await ref.read(nutritionRepositoryProvider).searchFoods(query, country: country);
    } catch (_) {
      // Offline: the bundled dishes above still work.
    }
    if (mounted) setState(() => _results = [...dishFoods, ...results]);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _addEntry(MealEntry entry) => _addEntries([entry]);

  /// Batch add so an AI-parsed free-text meal (which can produce several
  /// entries at once, e.g. "3 eggs, 100g rice, salad") is saved as one meal
  /// update instead of racing multiple read-modify-write calls.
  Future<void> _addEntries(List<MealEntry> entries) async {
    if (widget.pickOnly) {
      if (mounted) Navigator.of(context).pop(entries);
      return;
    }
    final userId = ref.read(authStateProvider).valueOrNull?.id ?? 'local';
    final date = ref.read(selectedNutritionDateProvider);
    final repo = ref.read(nutritionRepositoryProvider);
    final existingMeals = await repo.getMealsForDate(userId, date);
    Meal? existing;
    for (final m in existingMeals) {
      if (m.type == _type) existing = m;
    }
    final meal = existing?.copyWith(entries: [...existing.entries, ...entries]) ??
        Meal(id: const Uuid().v4(), userId: userId, date: date, type: _type, entries: entries);
    await repo.saveMeal(meal);
    ref.invalidate(dailyNutritionProvider);
    if (mounted) context.pop();
  }

  String _mealTypeLabel(AppLocalizations l10n, MealType type) => switch (type) {
        MealType.breakfast => l10n.mealTypeBreakfast,
        MealType.lunch => l10n.mealTypeLunch,
        MealType.dinner => l10n.mealTypeDinner,
        MealType.snack => l10n.mealTypeSnack,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.foodLoggerTitle(_mealTypeLabel(l10n, _type))),
        actions: [
          if (ref.watch(aiFoodParserProvider) != null)
            IconButton(
              icon: const Icon(AppIcons.camera),
              tooltip: l10n.photoLogButton,
              onPressed: _logFromPhoto,
            ),
          IconButton(
            icon: const Icon(AppIcons.barcode),
            tooltip: l10n.barcodeScannerTitle,
            onPressed: _scanBarcode,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [Tab(text: l10n.foodLoggerSearchTab), Tab(text: l10n.foodLoggerQuickAddTab)],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _SearchTab(
            searchController: _searchController,
            results: _results,
            onSearch: _onSearchChanged,
            onSelectFood: (food) => _showQuantitySheet(food),
            onPhoto: ref.watch(aiFoodParserProvider) == null ? null : _logFromPhoto,
            freePhotosLeft: ref.watch(freePhotosLeftProvider).valueOrNull,
          ),
          _QuickAddTab(onSave: _addEntries),
        ],
      ),
    );
  }

  Future<void> _logFromPhoto() async {
    final l10n = AppLocalizations.of(context)!;
    final parser = ref.read(aiFoodParserProvider);
    if (parser == null) return;
    // Free users get a photo a day before the paywall.
    var freeLeft = await ref.refresh(freePhotosLeftProvider.future);
    if (!mounted) return;
    if (freeLeft == 0) {
      switch (await _unlockPhoto()) {
        case UnlockChoice.watchVideo:
          freeLeft = 1;
        case UnlockChoice.seePremium:
          freeLeft = null;
        case null:
          return;
      }
    }
    if (!mounted || !await ensureAiConsent(context, ref)) return;
    if (!mounted) return;

    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(AppIcons.camera),
              title: Text(l10n.photoSourceCamera),
              onTap: () => Navigator.pop(ctx, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(AppIcons.image),
              title: Text(l10n.photoSourceGallery),
              onTap: () => Navigator.pop(ctx, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;

    // Downscaled on device: plenty for recognition, and keeps the upload
    // (and the Edge Function payload) small.
    final picked = await ImagePicker().pickImage(source: source, maxWidth: 1024, maxHeight: 1024, imageQuality: 70);
    if (picked == null || !mounted) return;
    final bytes = await picked.readAsBytes();
    if (!mounted) return;

    final locale = Localizations.localeOf(context).languageCode;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: AppColors.primary),
            const SizedBox(height: AppSpacing.lg),
            Text(l10n.photoAnalyzing, style: AppTypography.bodyLg.copyWith(color: AppColors.textPrimary)),
          ],
        ),
      ),
    );
    List<MealEntry> entries;
    try {
      entries = await parser.parseMealPhoto(bytes, locale: locale);
    } catch (e) {
      if (!mounted) return;
      Navigator.of(context, rootNavigator: true).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.foodLoggerAiParseFailedSnackbar(e.toString()))),
      );
      return;
    }
    if (!mounted) return;
    Navigator.of(context, rootNavigator: true).pop(); // close loading dialog

    if (entries.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.photoNoFood)));
      return;
    }
    // Only photos that found something use up a free try.
    if (freeLeft != null && freeLeft > 0) await countFreePhoto(ref);
    if (!mounted) return;
    final kept = await showMealReviewSheet(context, entries);
    if (kept != null && kept.isNotEmpty) await _addEntries(kept);
  }

  /// Out of free photo meals: a rewarded video buys one more (a few times
  /// a day), or Premium unlocks them all. Says which one worked, or null.
  Future<UnlockChoice?> _unlockPhoto() async {
    final l10n = AppLocalizations.of(context)!;
    final ads = ref.read(adServiceProvider);
    // Only offer a video that's there to watch. It was looked for when the
    // screen opened, so this rarely waits.
    final videoReady = await photoAdRewardsLeft(ref) > 0 &&
        await ads.loadRewarded().timeout(const Duration(seconds: 3), onTimeout: () => false);
    if (!mounted) return null;
    if (videoReady) {
      final choice = await showRewardOrPremiumSheet(
        context,
        title: l10n.photoFreeUsedUp,
        videoLabel: l10n.photoWatchAdForOne,
      );
      if (!mounted || choice == null) return null;
      if (choice == UnlockChoice.watchVideo) {
        final result = await ads.showRewarded();
        if (!mounted) return null;
        if (result == RewardedResult.unavailable) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.rewardedAdUnavailable)));
        }
        if (result != RewardedResult.earned) return null;
        await grantPhotoForAd(ref);
        return UnlockChoice.watchVideo;
      }
    }
    if (!mounted) return null;
    return await requirePremium(context, ref) ? UnlockChoice.seePremium : null;
  }

  Future<void> _scanBarcode() async {
    final l10n = AppLocalizations.of(context)!;
    final barcode = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const BarcodeScannerScreen()),
    );
    if (barcode == null || !mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
    );
    final food = await ref.read(nutritionRepositoryProvider).getFoodByBarcode(barcode);
    if (!mounted) return;
    Navigator.of(context, rootNavigator: true).pop(); // close loading dialog

    if (food == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.barcodeScannerNotFound)),
      );
      return;
    }
    _showQuantitySheet(food);
  }

  void _showQuantitySheet(Food food) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface1,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => _QuantitySheet(
        food: food,
        onConfirm: (entry) {
          Navigator.pop(ctx);
          _addEntry(entry);
        },
      ),
    );
  }
}

class _SearchTab extends StatefulWidget {
  final TextEditingController searchController;
  final List<Food> results;
  final ValueChanged<String> onSearch;
  final ValueChanged<Food> onSelectFood;
  final VoidCallback? onPhoto;

  /// Free photo tries left; null when photos aren't limited.
  final int? freePhotosLeft;

  const _SearchTab({
    required this.searchController,
    required this.results,
    required this.onSearch,
    required this.onSelectFood,
    this.onPhoto,
    this.freePhotosLeft,
  });

  @override
  State<_SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<_SearchTab> {
  /// Kind of food shown; null for all.
  FoodGroup? _group;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final browsing = widget.searchController.text.trim().isEmpty;
    final present = {for (final f in widget.results) foodLook(f).$1};
    final group = present.contains(_group) ? _group : null;
    final foods = group != null
        ? [for (final f in widget.results) if (foodLook(f).$1 == group) f]
        : browsing
            ? mixedByGroup(widget.results)
            : widget.results;

    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenMargin,
              AppSpacing.lg,
              AppSpacing.screenMargin,
              AppSpacing.md,
            ),
            child: TextField(
              controller: widget.searchController,
              onChanged: widget.onSearch,
              decoration: InputDecoration(
                hintText: l10n.foodLoggerSearchHint,
                prefixIcon: const Icon(AppIcons.magnifyingGlass, color: AppColors.textTertiary),
              ),
            ),
          ),
        ),
        if (widget.onPhoto != null && browsing)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.screenMargin, 0, AppSpacing.screenMargin, AppSpacing.md),
              child: _PhotoCard(onTap: widget.onPhoto!, freeLeft: widget.freePhotosLeft),
            ),
          ),
        if (present.length > 1)
          SliverToBoxAdapter(
            child: SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenMargin),
                children: [
                  _GroupChip(
                    label: l10n.exercisePickerAll,
                    icon: AppIcons.forkKnife,
                    color: AppColors.primary,
                    selected: group == null,
                    onTap: () => setState(() => _group = null),
                  ),
                  for (final g in FoodGroup.values)
                    if (present.contains(g))
                      _GroupChip(
                        label: foodGroupLabel(l10n, g),
                        icon: foodGroupIcon(g),
                        color: foodGroupColor(g),
                        selected: group == g,
                        onTap: () => setState(() => _group = g),
                      ),
                ],
              ),
            ),
          ),
        if (foods.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyState(
              icon: AppIcons.magnifyingGlass,
              title: l10n.foodLoggerNoResultsTitle,
              message: l10n.foodLoggerNoResultsMessage,
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenMargin,
              AppSpacing.md,
              AppSpacing.screenMargin,
              AppSpacing.xxl,
            ),
            sliver: SliverList.separated(
              itemCount: foods.length,
              separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (_, i) => FoodCard(food: foods[i], onTap: () => widget.onSelectFood(foods[i])),
            ),
          ),
      ],
    );
  }
}

class _PhotoCard extends StatelessWidget {
  final VoidCallback onTap;
  final int? freeLeft;
  const _PhotoCard({required this.onTap, required this.freeLeft});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final soft = AppColors.onPrimary.withValues(alpha: 0.78);
    return Material(
      borderRadius: BorderRadius.circular(AppRadius.lg + 4),
      clipBehavior: Clip.antiAlias,
      child: Ink(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.primaryDark],
          ),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(color: AppColors.amber, shape: BoxShape.circle),
                  child: const Icon(AppIcons.camera, color: Colors.white, size: 26),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.photoLogButton, style: AppTypography.headingSm.copyWith(color: AppColors.onPrimary)),
                      Text(l10n.photoLogHint, style: AppTypography.caption.copyWith(color: soft)),
                      if (freeLeft != null)
                        Text(
                          l10n.photoFreeLeft(freeLeft!),
                          style: AppTypography.caption.copyWith(
                            color: AppColors.onPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                    ],
                  ),
                ),
                Icon(AppIcons.caretRight, color: soft),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GroupChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _GroupChip({
    required this.label,
    required this.icon,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.sm),
      child: Semantics(
        button: true,
        selected: selected,
        child: Material(
          color: selected ? color : color.withValues(alpha: 0.13),
          borderRadius: BorderRadius.circular(AppRadius.full),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.full),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                children: [
                  Icon(icon, size: 18, color: selected ? Colors.white : color),
                  const SizedBox(width: 6),
                  Text(
                    label,
                    style: AppTypography.bodyMd.copyWith(
                      color: selected ? Colors.white : AppColors.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _QuantitySheet extends StatefulWidget {
  final Food food;
  final ValueChanged<MealEntry> onConfirm;
  const _QuantitySheet({required this.food, required this.onConfirm});

  @override
  State<_QuantitySheet> createState() => _QuantitySheetState();
}

class _QuantitySheetState extends State<_QuantitySheet> {
  late final Dish? _dish = dishById(widget.food.id);
  late Portion? _portion = _dish?.portions.first;
  double _count = 1;
  late double _grams = _portion?.grams ?? 100;
  late final _gramsController = TextEditingController(text: _fmt(_grams));

  static String _fmt(double v) => v == v.roundToDouble() ? '${v.round()}' : v.toStringAsFixed(1);

  void _setPortion(Portion portion, double count) {
    setState(() {
      _portion = portion;
      _count = count;
      _grams = portion.grams * count;
      _gramsController.text = _fmt(_grams);
    });
  }

  @override
  void dispose() {
    _gramsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final f = widget.food;
    final ratio = _grams / 100;
    final calories = f.caloriesPer100g * ratio;
    final protein = f.proteinPer100g * ratio;
    final carbs = f.carbsPer100g * ratio;
    final fat = f.fatPer100g * ratio;

    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.xl,
        right: AppSpacing.xl,
        top: AppSpacing.xl,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(f.name, style: AppTypography.headingMd),
          const SizedBox(height: AppSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 140,
                child: TextField(
                  controller: _gramsController,
                  textAlign: TextAlign.center,
                  style: AppTypography.displayMd,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                      suffixText: 'g',
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none),
                  onChanged: (v) {
                    final g = parseDecimal(v);
                    if (g != null) setState(() => _grams = g);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          if (_dish != null) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(AppIcons.minus),
                  onPressed: _portion == null || _count <= 0.5 ? null : () => _setPortion(_portion!, _count - 0.5),
                ),
                SizedBox(
                  width: 56,
                  child: Text(_fmt(_count), textAlign: TextAlign.center, style: AppTypography.headingMd),
                ),
                IconButton(
                  icon: const Icon(AppIcons.plus),
                  onPressed: _portion == null ? null : () => _setPortion(_portion!, _count + 0.5),
                ),
              ],
            ),
            Wrap(
              spacing: AppSpacing.sm,
              alignment: WrapAlignment.center,
              children: [
                for (final p in _dish.portions)
                  ChoiceChip(
                    label: Text('${portionLabel(l10n, p.unit)} · ${_fmt(p.grams)} g'),
                    selected: _portion == p && _grams == p.grams * _count,
                    onSelected: (_) => _setPortion(p, _count),
                  ),
              ],
            ),
          ] else
            Wrap(
              spacing: AppSpacing.sm,
              children: [50, 100, 150, 200].map((g) {
                return ChoiceChip(
                  label: Text('${g}g'),
                  selected: _grams == g,
                  onSelected: (_) => setState(() {
                    _grams = g.toDouble();
                    _gramsController.text = '$g';
                  }),
                );
              }).toList(),
            ),
          const SizedBox(height: AppSpacing.lg),
          Text(
              l10n.foodLoggerQuantitySummary(calories.round().toString(), protein.round().toString(),
                  carbs.round().toString(), fat.round().toString()),
              style: AppTypography.bodyMd),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            label: l10n.commonAdd,
            onPressed: () => widget.onConfirm(MealEntry(
              id: const Uuid().v4(),
              foodId: f.id,
              name: f.name,
              quantityGrams: _grams,
              calories: calories,
              proteinG: protein,
              carbsG: carbs,
              fatG: fat,
            )),
          ),
        ],
      ),
    );
  }
}

class _QuickAddTab extends ConsumerStatefulWidget {
  final Future<void> Function(List<MealEntry> entries) onSave;
  const _QuickAddTab({required this.onSave});

  @override
  ConsumerState<_QuickAddTab> createState() => _QuickAddTabState();
}

class _QuickAddTabState extends ConsumerState<_QuickAddTab> {
  final _calories = TextEditingController();
  final _protein = TextEditingController();
  final _carbs = TextEditingController();
  final _fat = TextEditingController();
  final _aiText = TextEditingController();
  bool _aiLoading = false;

  @override
  void dispose() {
    _calories.dispose();
    _protein.dispose();
    _carbs.dispose();
    _fat.dispose();
    _aiText.dispose();
    super.dispose();
  }

  Future<void> _fillWithAI() async {
    final l10n = AppLocalizations.of(context)!;
    final parser = ref.read(aiFoodParserProvider);
    if (parser == null || _aiText.text.trim().isEmpty) return;
    final locale = Localizations.localeOf(context).languageCode;
    if (!await requirePremium(context, ref)) return;
    if (!mounted || !await ensureAiConsent(context, ref)) return;
    if (!mounted) return;
    setState(() => _aiLoading = true);
    try {
      final entries = await parser.parseMealText(_aiText.text.trim(), locale: locale);
      if (entries.isEmpty || !mounted) return;
      final kept = await showMealReviewSheet(context, entries);
      if (kept != null && kept.isNotEmpty) await widget.onSave(kept);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.foodLoggerAiParseFailedSnackbar(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _aiLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final aiAvailable = ref.watch(aiFoodParserProvider) != null;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.screenMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (aiAvailable) ...[
            TextField(
              controller: _aiText,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: l10n.foodLoggerAiHint,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            SecondaryButton(
              label: _aiLoading ? l10n.foodLoggerAiParsing : l10n.foodLoggerAiFillButton,
              icon: AppIcons.sparkle,
              onPressed: _aiLoading ? null : _fillWithAI,
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                const Expanded(child: Divider()),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: Text(l10n.foodLoggerOrManualEntry, style: AppTypography.caption),
                ),
                const Expanded(child: Divider()),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
          _numberField(l10n.quickAddCaloriesLabel, _calories),
          const SizedBox(height: AppSpacing.md),
          _numberField(l10n.quickAddProteinLabel, _protein),
          const SizedBox(height: AppSpacing.md),
          _numberField(l10n.quickAddCarbsLabel, _carbs),
          const SizedBox(height: AppSpacing.md),
          _numberField(l10n.quickAddFatLabel, _fat),
          const SizedBox(height: AppSpacing.xl),
          PrimaryButton(
            label: l10n.commonAdd,
            onPressed: () {
              final calories = parseDecimal(_calories.text) ?? 0;
              if (calories <= 0) return;
              widget.onSave([
                MealEntry(
                  id: const Uuid().v4(),
                  name: l10n.quickAddEntryDefaultName,
                  quantityGrams: 0,
                  calories: calories,
                  proteinG: parseDecimal(_protein.text) ?? 0,
                  carbsG: parseDecimal(_carbs.text) ?? 0,
                  fatG: parseDecimal(_fat.text) ?? 0,
                  isQuickAdd: true,
                ),
              ]);
            },
          ),
        ],
      ),
    );
  }

  Widget _numberField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(labelText: label),
    );
  }
}
