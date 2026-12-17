import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/models/models.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../workouts/presentation/program_actions.dart' show confirmDestructive;
import '../../../workouts/presentation/workout_names.dart' show weekdayName;
import '../../domain/meal_plan_logic.dart';
import '../../domain/training_fuel.dart';
import '../controllers/meal_plan_providers.dart';
import '../meal_type_visuals.dart';
import '../widgets/edit_entry_sheet.dart' show scaleEntry;
import 'food_logger_screen.dart';
import '../../../../core/utils/number_input.dart';

const _uuid = Uuid();

/// Builds a new meal plan ([planId] null) or shows and edits a saved one,
/// a weekday at a time.
class MealPlanEditorScreen extends ConsumerStatefulWidget {
  final String? planId;
  const MealPlanEditorScreen({super.key, this.planId});

  @override
  ConsumerState<MealPlanEditorScreen> createState() => _MealPlanEditorScreenState();
}

class _MealPlanEditorScreenState extends ConsumerState<MealPlanEditorScreen> {
  MealPlan? _draft;
  final _name = TextEditingController();
  int _weekday = DateTime.now().weekday;
  bool _dirty = false;
  bool _saving = false;

  bool get _isNew => widget.planId == null;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _initDraft(AppLocalizations l10n) {
    if (_draft != null) return;
    if (_isNew) {
      _draft = MealPlan(
        id: _uuid.v4(),
        userId: ref.read(authStateProvider).valueOrNull?.id ?? 'local',
        name: l10n.mealPlanDefaultName,
        days: fullMealWeek(const []),
        source: ProgramSource.custom,
        createdAt: DateTime.now(),
      );
    } else {
      _draft = ref.read(mealPlansProvider).valueOrNull?.where((p) => p.id == widget.planId).firstOrNull;
      if (_draft == null) return;
    }
    _name.text = _draft!.name;
  }

  MealPlanDay get _day => _draft!.days[_weekday - 1];

  void _setMeals(List<PlannedMeal> meals, {Iterable<int>? weekdays}) {
    final targets = weekdays?.toSet() ?? {_weekday};
    setState(() {
      _dirty = true;
      _draft = _draft!.copyWith(days: [
        for (final d in _draft!.days)
          !targets.contains(d.dayOfWeek) ? d : d.copyWith(meals: weekdays == null ? meals : copyMeals(meals)),
      ]);
    });
  }

  void _updateMeal(PlannedMeal meal) => _setMeals([for (final m in _day.meals) m.id == meal.id ? meal : m]);

  Future<List<MealEntry>?> _pickFoods(MealType type) => Navigator.of(context).push<List<MealEntry>>(
        MaterialPageRoute(builder: (_) => FoodLoggerScreen(mealType: type.name, pickOnly: true)),
      );

  Future<void> _addMeal() async {
    final l10n = AppLocalizations.of(context)!;
    final type = await showModalBottomSheet<MealType>(
      context: context,
      backgroundColor: AppColors.surface1,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final t in MealType.values)
              ListTile(
                leading: Icon(AppIcons.forkKnife, color: mealTypeColor(t)),
                title: Text(mealTypeLabel(l10n, t)),
                onTap: () => Navigator.pop(ctx, t),
              ),
          ],
        ),
      ),
    );
    if (type == null || !mounted) return;
    final foods = await _pickFoods(type);
    if (foods == null || foods.isEmpty || !mounted) return;
    final meals = [..._day.meals, PlannedMeal(id: _uuid.v4(), type: type, name: '', items: foods)];
    // Breakfast, lunch, snack, dinner is how a day runs, whatever order
    // they were added in; meals of one kind keep theirs.
    const order = {MealType.breakfast: 0, MealType.lunch: 1, MealType.snack: 2, MealType.dinner: 3};
    final sorted = [
      for (final t in order.keys) ...meals.where((m) => m.type == t),
    ];
    _setMeals(sorted);
  }

  Future<void> _editAmount(PlannedMeal meal, MealEntry item) async {
    if (item.quantityGrams <= 0) return;
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: '${item.quantityGrams.round()}');
    final grams = await showDialog<double>(
      context: context,
      builder: (ctx) {
        void submit() => Navigator.pop(ctx, parseDecimal(controller.text));
        return AlertDialog(
          title: Text(item.name),
          content: TextField(
            controller: controller,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
            decoration: InputDecoration(labelText: l10n.editEntryAmount),
            onSubmitted: (_) => submit(),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.commonCancel)),
            TextButton(onPressed: submit, child: Text(l10n.commonSave)),
          ],
        );
      },
    );
    if (grams == null || grams <= 0 || !mounted) return;
    _updateMeal(meal.copyWith(items: [for (final e in meal.items) e.id == item.id ? scaleEntry(e, grams) : e]));
  }

  Future<void> _copyDay() async {
    final l10n = AppLocalizations.of(context)!;
    final picked = await showModalBottomSheet<Set<int>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface1,
      builder: (_) => _CopyDaySheet(from: _weekday),
    );
    if (picked == null || picked.isEmpty || !mounted) return;
    _setMeals(_day.meals, weekdays: picked);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.mealPlanCopied(picked.length))));
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    if (_draft!.isEmpty) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.mealPlanNeedsMeals)));
      return;
    }
    setState(() => _saving = true);
    final name = _name.text.trim();
    final ok = await ref
        .read(mealPlanControllerProvider.notifier)
        .save(_draft!.copyWith(name: name.isEmpty ? null : name), isNew: _isNew);
    // Today's checklist follows the edit.
    ref.invalidate(mealPlanMonthProvider);
    if (!mounted) return;
    setState(() => _saving = false);
    messenger.showSnackBar(SnackBar(content: Text(ok ? l10n.mealPlanSaved : l10n.mealPlanSaveFailed)));
    if (!ok) return;
    _dirty = false;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final plans = ref.watch(mealPlansProvider);
    if (!_isNew && plans.isLoading && _draft == null) {
      return Scaffold(appBar: AppBar(), body: const Center(child: CircularProgressIndicator(color: AppColors.primary)));
    }
    _initDraft(l10n);
    if (_draft == null) {
      return Scaffold(appBar: AppBar(), body: Center(child: Text(l10n.mealPlanNotFound)));
    }
    final fuel = ref.watch(weekFuelProvider).valueOrNull?[_weekday - 1];

    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final leave = await confirmDestructive(
          context,
          title: l10n.programEditorUnsavedTitle,
          confirmLabel: l10n.programEditorLeave,
          cancelLabel: l10n.programEditorKeepEditing,
        );
        if (leave && context.mounted) {
          _dirty = false;
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_isNew ? l10n.mealPlanNewTitle : l10n.mealPlanTitle),
          actions: [
            TextButton(
              onPressed: _saving || !(_dirty || _isNew) ? null : _save,
              child: _saving
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : Text(l10n.commonSave),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.only(top: AppSpacing.sm, bottom: AppSpacing.xxl),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenMargin),
              child: TextField(
                controller: _name,
                maxLength: 60,
                decoration: InputDecoration(labelText: l10n.mealPlanName, counterText: ''),
                textCapitalization: TextCapitalization.sentences,
                onChanged: (_) => setState(() => _dirty = true),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            _WeekStrip(
              days: _draft!.days,
              selected: _weekday,
              onSelect: (d) => setState(() => _weekday = d),
            ),
            const SizedBox(height: AppSpacing.lg),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenMargin),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _DaySummary(day: _day, fuel: fuel),
                  const SizedBox(height: AppSpacing.md),
                  for (final meal in _day.meals) ...[
                    _MealEditorCard(
                      meal: meal,
                      onRemove: () => _setMeals([
                        for (final m in _day.meals)
                          if (m.id != meal.id) m,
                      ]),
                      onRemoveItem: (item) {
                        final items = [
                          for (final e in meal.items)
                            if (e.id != item.id) e,
                        ];
                        items.isEmpty
                            ? _setMeals([
                                for (final m in _day.meals)
                                  if (m.id != meal.id) m,
                              ])
                            : _updateMeal(meal.copyWith(items: items));
                      },
                      onEditItem: (item) => _editAmount(meal, item),
                      onAddFood: () async {
                        final foods = await _pickFoods(meal.type);
                        if (foods == null || foods.isEmpty || !mounted) return;
                        _updateMeal(meal.copyWith(items: [...meal.items, ...foods]));
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                  SecondaryButton(label: l10n.mealPlanAddMeal, icon: AppIcons.plus, onPressed: _addMeal),
                  if (_day.meals.isNotEmpty)
                    TextButton.icon(
                      onPressed: _copyDay,
                      icon: const Icon(AppIcons.copy, size: 18),
                      label: Text(l10n.mealPlanCopyDay),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeekStrip extends StatelessWidget {
  final List<MealPlanDay> days;
  final int selected;
  final ValueChanged<int> onSelect;
  const _WeekStrip({required this.days, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenMargin - 3),
      child: Row(
        children: [
          for (final day in days)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Material(
                  color: day.dayOfWeek == selected ? AppColors.primary : AppColors.surface1,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(
                      color: day.dayOfWeek == selected ? AppColors.primary : AppColors.surfaceBorder,
                    ),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => onSelect(day.dayOfWeek),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Column(
                        children: [
                          Text(
                            // 2024-01-01 was a Monday.
                            DateFormat.E(locale).format(DateTime(2024, 1, day.dayOfWeek)),
                            maxLines: 1,
                            overflow: TextOverflow.clip,
                            softWrap: false,
                            style: AppTypography.caption.copyWith(
                              fontWeight: FontWeight.w700,
                              color: day.dayOfWeek == selected ? AppColors.onPrimary : AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: day.meals.isEmpty ? Colors.transparent : AppColors.amber,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _DaySummary extends StatelessWidget {
  final MealPlanDay day;
  final DayFuel? fuel;
  const _DaySummary({required this.day, required this.fuel});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final number = NumberFormat.decimalPattern(Localizations.localeOf(context).toString());
    Widget macro(String label, double value, int? goal, Color color) => Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTypography.caption.copyWith(color: color, fontWeight: FontWeight.w700)),
              Text(goal == null ? '${value.round()} g' : '${value.round()}/$goal g', style: AppTypography.bodyMd),
            ],
          ),
        );
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(weekdayName(l10n, day.dayOfWeek), style: AppTypography.bodyMd),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(number.format(day.calories.round()), style: AppTypography.headingLg),
              const SizedBox(width: AppSpacing.xs),
              Text(
                fuel == null ? 'kcal' : '/ ${number.format(fuel!.calories)} kcal',
                style: AppTypography.bodyMd,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              macro(l10n.macroProtein, day.proteinG, fuel?.proteinG, AppColors.protein),
              macro(l10n.macroCarbs, day.carbsG, fuel?.carbsG, AppColors.carbs),
              macro(l10n.macroFat, day.fatG, fuel?.fatG, AppColors.fat),
            ],
          ),
        ],
      ),
    );
  }
}

class _MealEditorCard extends StatelessWidget {
  final PlannedMeal meal;
  final VoidCallback onRemove;
  final ValueChanged<MealEntry> onRemoveItem;
  final ValueChanged<MealEntry> onEditItem;
  final VoidCallback onAddFood;

  const _MealEditorCard({
    required this.meal,
    required this.onRemove,
    required this.onRemoveItem,
    required this.onEditItem,
    required this.onAddFood,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppCard(
      padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.sm, AppSpacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      mealTypeLabel(l10n, meal.type),
                      style: AppTypography.caption.copyWith(
                        color: mealTypeColor(meal.type),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (meal.name.isNotEmpty) Text(meal.name, style: AppTypography.headingSm),
                    Text(
                      l10n.mealPlanMealMacros(meal.calories.round(), meal.proteinG.round()),
                      style: AppTypography.caption,
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(AppIcons.trash, size: 18, color: AppColors.textTertiary),
                tooltip: l10n.programsDelete,
                onPressed: onRemove,
              ),
            ],
          ),
          const Divider(height: AppSpacing.lg),
          for (final item in meal.items)
            InkWell(
              onTap: () => onEditItem(item),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.name, style: AppTypography.bodyLg),
                          Text(
                            [
                              if (item.quantityGrams > 0) '${item.quantityGrams.round()} g',
                              '${item.calories.round()} kcal',
                            ].join(' · '),
                            style: AppTypography.caption,
                          ),
                        ],
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(AppIcons.x, size: 16, color: AppColors.textTertiary),
                    onPressed: () => onRemoveItem(item),
                  ),
                ],
              ),
            ),
          TextButton.icon(
            style: TextButton.styleFrom(padding: EdgeInsets.zero),
            onPressed: onAddFood,
            icon: const Icon(AppIcons.plus, size: 16),
            label: Text(l10n.mealCardAddFood),
          ),
        ],
      ),
    );
  }
}

class _CopyDaySheet extends StatefulWidget {
  final int from;
  const _CopyDaySheet({required this.from});

  @override
  State<_CopyDaySheet> createState() => _CopyDaySheetState();
}

class _CopyDaySheetState extends State<_CopyDaySheet> {
  late final Set<int> _picked = {
    for (var d = 1; d <= 7; d++)
      if (d != widget.from) d,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.mealPlanCopyTitle(weekdayName(l10n, widget.from)), style: AppTypography.headingMd),
            const SizedBox(height: AppSpacing.xs),
            Text(l10n.mealPlanCopyBody, style: AppTypography.bodyMd),
            const SizedBox(height: AppSpacing.lg),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                for (var d = 1; d <= 7; d++)
                  if (d != widget.from)
                    FilterChip(
                      label: Text(weekdayName(l10n, d)),
                      selected: _picked.contains(d),
                      onSelected: (on) => setState(() => on ? _picked.add(d) : _picked.remove(d)),
                    ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            PrimaryButton(
              label: l10n.mealPlanCopyAction,
              onPressed: _picked.isEmpty ? null : () => Navigator.pop(context, _picked),
            ),
          ],
        ),
      ),
    );
  }
}
