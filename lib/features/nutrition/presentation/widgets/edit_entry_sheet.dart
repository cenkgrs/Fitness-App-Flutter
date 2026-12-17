import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/models/models.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../controllers/nutrition_providers.dart';
import '../../../../core/utils/number_input.dart';

/// Change a logged food after the fact: its amount (nutrients scale with
/// it), which meal it belongs to, its name, or remove it. Entries without a
/// weight (quick adds) edit their nutrients directly.
Future<void> showEditEntrySheet(BuildContext context, {required Meal meal, required MealEntry entry}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.surface1,
    builder: (_) => _EditEntrySheet(meal: meal, entry: entry),
  );
}

/// [entry] rescaled to [grams]: same food, nutrients in proportion.
MealEntry scaleEntry(MealEntry entry, double grams) {
  if (entry.quantityGrams <= 0) return entry;
  final f = grams / entry.quantityGrams;
  return MealEntry(
    id: entry.id,
    foodId: entry.foodId,
    name: entry.name,
    quantityGrams: grams,
    calories: entry.calories * f,
    proteinG: entry.proteinG * f,
    carbsG: entry.carbsG * f,
    fatG: entry.fatG * f,
    isQuickAdd: entry.isQuickAdd,
  );
}

/// Saves [updated] (replacing [original] in [meal]), moving it to [target]
/// meal of the same day if that differs.
Future<void> saveEditedEntry(
  WidgetRef ref, {
  required Meal meal,
  required MealEntry original,
  required MealEntry updated,
  required MealType target,
}) async {
  final repo = ref.read(nutritionRepositoryProvider);
  if (target == meal.type) {
    await repo.saveMeal(meal.copyWith(entries: [for (final e in meal.entries) e.id == original.id ? updated : e]));
  } else {
    final userId = ref.read(authStateProvider).valueOrNull?.id ?? meal.userId;
    final dayMeals = await repo.getMealsForDate(userId, meal.date);
    final destination = dayMeals.where((m) => m.type == target).firstOrNull;
    await repo.saveMeal(destination?.copyWith(entries: [...destination.entries, updated]) ??
        Meal(id: const Uuid().v4(), userId: meal.userId, date: meal.date, type: target, entries: [updated]));
    await repo.saveMeal(meal.copyWith(entries: [
      for (final e in meal.entries)
        if (e.id != original.id) e
    ]));
  }
  ref.invalidate(dailyNutritionProvider);
}

class _EditEntrySheet extends ConsumerStatefulWidget {
  final Meal meal;
  final MealEntry entry;
  const _EditEntrySheet({required this.meal, required this.entry});

  @override
  ConsumerState<_EditEntrySheet> createState() => _EditEntrySheetState();
}

class _EditEntrySheetState extends ConsumerState<_EditEntrySheet> {
  late final _name = TextEditingController(text: widget.entry.name);
  late final _grams = TextEditingController(text: _fmt(widget.entry.quantityGrams));
  late final _kcal = TextEditingController(text: _fmt(widget.entry.calories));
  late final _protein = TextEditingController(text: _fmt(widget.entry.proteinG));
  late final _carbs = TextEditingController(text: _fmt(widget.entry.carbsG));
  late final _fat = TextEditingController(text: _fmt(widget.entry.fatG));
  late MealType _type = widget.meal.type;
  bool _saving = false;

  bool get _byWeight => widget.entry.quantityGrams > 0;

  static String _fmt(double v) => v == v.roundToDouble() ? '${v.round()}' : v.toStringAsFixed(1);
  static double? _parse(TextEditingController c) => parseDecimal(c.text);

  @override
  void dispose() {
    for (final c in [_name, _grams, _kcal, _protein, _carbs, _fat]) {
      c.dispose();
    }
    super.dispose();
  }

  /// The entry as the form currently describes it.
  MealEntry get _edited {
    final e = widget.entry;
    final name = _name.text.trim().isEmpty ? e.name : _name.text.trim();
    if (_byWeight) {
      final grams = _parse(_grams);
      final scaled = grams == null || grams <= 0 ? e : scaleEntry(e, grams);
      return MealEntry(
        id: e.id,
        foodId: e.foodId,
        name: name,
        quantityGrams: scaled.quantityGrams,
        calories: scaled.calories,
        proteinG: scaled.proteinG,
        carbsG: scaled.carbsG,
        fatG: scaled.fatG,
        isQuickAdd: e.isQuickAdd,
      );
    }
    return MealEntry(
      id: e.id,
      foodId: e.foodId,
      name: name,
      quantityGrams: 0,
      calories: _parse(_kcal) ?? e.calories,
      proteinG: _parse(_protein) ?? e.proteinG,
      carbsG: _parse(_carbs) ?? e.carbsG,
      fatG: _parse(_fat) ?? e.fatG,
      isQuickAdd: e.isQuickAdd,
    );
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await saveEditedEntry(ref, meal: widget.meal, original: widget.entry, updated: _edited, target: _type);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.genericError('$e'))));
    }
  }

  Future<void> _delete() async {
    setState(() => _saving = true);
    await ref.read(nutritionRepositoryProvider).removeEntry(widget.meal.id, widget.entry.id);
    ref.invalidate(dailyNutritionProvider);
    if (mounted) Navigator.pop(context);
  }

  String _mealLabel(AppLocalizations l10n, MealType t) => switch (t) {
        MealType.breakfast => l10n.mealTypeBreakfast,
        MealType.lunch => l10n.mealTypeLunch,
        MealType.dinner => l10n.mealTypeDinner,
        MealType.snack => l10n.mealTypeSnack,
      };

  Widget _number(TextEditingController c, String label) => TextField(
        controller: c,
        decoration: InputDecoration(labelText: label),
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
        onChanged: (_) => setState(() {}),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final preview = _edited;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        MediaQuery.viewInsetsOf(context).bottom + AppSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.editEntryTitle, style: AppTypography.headingMd),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _name,
              decoration: InputDecoration(labelText: l10n.editEntryName),
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: AppSpacing.md),
            if (_byWeight) ...[
              _number(_grams, l10n.editEntryAmount),
              const SizedBox(height: AppSpacing.sm),
              Text(
                '${preview.calories.round()} kcal · ${l10n.macroProtein} ${preview.proteinG.round()} g · '
                '${l10n.macroCarbs} ${preview.carbsG.round()} g · ${l10n.macroFat} ${preview.fatG.round()} g',
                style: AppTypography.caption,
              ),
            ] else ...[
              _number(_kcal, l10n.quickAddCaloriesLabel),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(child: _number(_protein, l10n.quickAddProteinLabel)),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: _number(_carbs, l10n.quickAddCarbsLabel)),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: _number(_fat, l10n.quickAddFatLabel)),
                ],
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            Text(l10n.editEntryMeal, style: AppTypography.caption),
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                for (final t in MealType.values)
                  ChoiceChip(
                    label: Text(_mealLabel(l10n, t)),
                    selected: _type == t,
                    onSelected: (_) => setState(() => _type = t),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            PrimaryButton(label: l10n.commonSave, isLoading: _saving, onPressed: _save),
            const SizedBox(height: AppSpacing.sm),
            TextButton.icon(
              onPressed: _saving ? null : _delete,
              icon: const Icon(AppIcons.trash, size: 18, color: AppColors.error),
              label: Text(l10n.editEntryDelete, style: const TextStyle(color: AppColors.error)),
            ),
          ],
        ),
      ),
    );
  }
}
