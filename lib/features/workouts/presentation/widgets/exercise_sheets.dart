import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/muscle_group_visuals.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/models/models.dart';
import '../../../nutrition/data/dish_catalog.dart' show foldText;
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../../data/exercise_library.dart';
import '../workout_names.dart';

/// Picks an exercise from the library (searchable in every app language,
/// filterable by muscle) or adds one under a custom name. Exercises already
/// in the day ([taken], by id) can't be added twice. [group] opens it on
/// that muscle, e.g. to find a stand-in for a chest exercise.
Future<Exercise?> showExercisePicker(
  BuildContext context, {
  required Set<String> taken,
  MuscleGroup? group,
  String? title,
}) {
  return showModalBottomSheet<Exercise>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.surface1,
    builder: (_) => _ExercisePicker(taken: taken, group: group, title: title),
  );
}

class _ExercisePicker extends StatefulWidget {
  final Set<String> taken;
  final MuscleGroup? group;
  final String? title;
  const _ExercisePicker({required this.taken, this.group, this.title});

  @override
  State<_ExercisePicker> createState() => _ExercisePickerState();
}

class _ExercisePickerState extends State<_ExercisePicker> {
  String _query = '';
  late MuscleGroup? _group = widget.group;

  static final Map<String, String> _haystack = {
    for (final e in exerciseLibrary) e.name: foldText([e.name, ...e.localNames.values].join(' ')),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final words = foldText(_query).split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    final matches = exerciseLibrary
        .where((e) => _group == null || e.muscleGroup == _group)
        .where((e) => words.every(_haystack[e.name]!.contains))
        .toList();
    final groups = [
      for (final g in MuscleGroup.values)
        if (exerciseLibrary.any((e) => e.muscleGroup == g)) g
    ];
    final custom = _query.trim();
    final showCustom = custom.isNotEmpty && !widget.taken.contains(exerciseIdFor(custom));

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.85,
        child: Column(
          children: [
            if (widget.title != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, 0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(widget.title!, style: AppTypography.headingMd),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.sm),
              child: TextField(
                autofocus: false,
                decoration: InputDecoration(
                  hintText: l10n.exercisePickerSearch,
                  prefixIcon: const Icon(AppIcons.magnifyingGlass),
                ),
                textInputAction: TextInputAction.search,
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                children: [
                  _chip(l10n.exercisePickerAll, _group == null, () => setState(() => _group = null)),
                  for (final g in groups)
                    _chip(muscleGroupLabel(l10n, g), _group == g, () => setState(() => _group = g)),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: AppSpacing.xl),
                children: [
                  if (showCustom)
                    ListTile(
                      leading: const Icon(AppIcons.plus, color: AppColors.primary),
                      title: Text(l10n.exercisePickerCustom(custom)),
                      onTap: () => Navigator.pop(
                        context,
                        Exercise(
                          id: exerciseIdFor(custom),
                          name: custom,
                          muscleGroup: _group ?? MuscleGroup.fullBody,
                          equipment: const [],
                          instructions: '',
                          sets: [
                            for (var i = 1; i <= 3; i++) ExerciseSet(setNumber: i, targetReps: 10, targetWeightKg: 0)
                          ],
                          restDuration: const Duration(seconds: 90),
                        ),
                      ),
                    ),
                  for (final e in matches)
                    Builder(builder: (context) {
                      final added = widget.taken.contains(exerciseIdFor(e.name));
                      return ListTile(
                        enabled: !added,
                        title: Text(exerciseName(l10n, e.name)),
                        subtitle: Text(muscleGroupLabel(l10n, e.muscleGroup), style: AppTypography.caption),
                        trailing: added
                            ? const Icon(AppIcons.checkBold, color: AppColors.textTertiary, size: 18)
                            : const Icon(AppIcons.plus, color: AppColors.primary),
                        onTap: () => Navigator.pop(context, e.toExercise()),
                      );
                    }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, bool selected, VoidCallback onTap) => Padding(
        padding: const EdgeInsets.only(right: AppSpacing.sm),
        child: ChoiceChip(label: Text(label), selected: selected, onSelected: (_) => onTap()),
      );
}

/// What the edit sheet ended with: an updated exercise, or removal.
sealed class ExerciseEditResult {}

class ExerciseUpdated extends ExerciseEditResult {
  final Exercise exercise;
  ExerciseUpdated(this.exercise);
}

class ExerciseRemoved extends ExerciseEditResult {}

/// Sets, reps (or seconds for timed holds), weight and rest for one
/// exercise. Every working set gets the same target; progression then moves
/// them from session to session.
Future<ExerciseEditResult?> showExerciseEditor(BuildContext context, Exercise exercise) {
  return showModalBottomSheet<ExerciseEditResult>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.surface1,
    builder: (_) => _ExerciseEditor(exercise: exercise),
  );
}

class _ExerciseEditor extends ConsumerStatefulWidget {
  final Exercise exercise;
  const _ExerciseEditor({required this.exercise});

  @override
  ConsumerState<_ExerciseEditor> createState() => _ExerciseEditorState();
}

class _ExerciseEditorState extends ConsumerState<_ExerciseEditor> {
  late int _sets;
  late int _reps;
  late double _weightKg;
  late int _restSeconds;
  late final bool _timed = libraryExercise(widget.exercise.name)?.isTimed ?? false;

  @override
  void initState() {
    super.initState();
    final working = widget.exercise.sets.where((s) => !s.isWarmup).toList();
    final first = working.isNotEmpty ? working.first : null;
    _sets = working.isEmpty ? 3 : working.length;
    _reps = first?.targetReps ?? 10;
    _weightKg = first?.targetWeightKg ?? 0;
    _restSeconds = widget.exercise.restDuration.inSeconds;
  }

  /// Only what the user changed is applied, so sets that differ from each
  /// other (a pyramid, say) survive an edit of the rest time.
  Exercise _result() {
    final warmups = widget.exercise.sets.where((s) => s.isWarmup).toList();
    final working = widget.exercise.sets.where((s) => !s.isWarmup).toList();
    final repsChanged = working.isEmpty || _reps != working.first.targetReps;
    final weightChanged = working.isEmpty || _weightKg != working.first.targetWeightKg;
    return widget.exercise.copyWith(
      sets: [
        for (var i = 0; i < warmups.length; i++) warmups[i].copyWith(setNumber: i + 1),
        for (var i = 0; i < _sets; i++)
          ExerciseSet(
            setNumber: warmups.length + i + 1,
            targetReps: repsChanged ? _reps : working[i.clamp(0, working.length - 1)].targetReps,
            targetWeightKg: weightChanged ? _weightKg : working[i.clamp(0, working.length - 1)].targetWeightKg,
          ),
      ],
      restDuration: Duration(seconds: _restSeconds),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final formatter = ref.watch(weightFormatterProvider);
    final step = formatter.toKg(formatter.suffix == 'lb' ? 5 : 2.5);

    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(exerciseName(l10n, widget.exercise.name), style: AppTypography.headingMd),
          const SizedBox(height: AppSpacing.lg),
          _StepperRow(
            label: l10n.exerciseEditorSets,
            value: '$_sets',
            onMinus: _sets > 1 ? () => setState(() => _sets--) : null,
            onPlus: _sets < 10 ? () => setState(() => _sets++) : null,
          ),
          _StepperRow(
            label: _timed ? l10n.exerciseEditorSeconds : l10n.exerciseEditorReps,
            value: '$_reps',
            onMinus: _reps > (_timed ? 5 : 1) ? () => setState(() => _reps -= _timed ? 5 : 1) : null,
            onPlus: _reps < (_timed ? 600 : 50) ? () => setState(() => _reps += _timed ? 5 : 1) : null,
          ),
          if (!_timed)
            _StepperRow(
              label: l10n.exerciseEditorWeight,
              value: _weightKg <= 0 ? '—' : formatter.format(_weightKg),
              onMinus: _weightKg > 0 ? () => setState(() => _weightKg = (_weightKg - step).clamp(0, 1000)) : null,
              onPlus: () => setState(() => _weightKg += step),
            ),
          _StepperRow(
            label: l10n.exerciseEditorRest,
            value: l10n.exerciseEditorRestValue(_restSeconds),
            onMinus: _restSeconds > 15 ? () => setState(() => _restSeconds -= 15) : null,
            onPlus: _restSeconds < 600 ? () => setState(() => _restSeconds += 15) : null,
          ),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            label: l10n.commonSave,
            onPressed: () => Navigator.pop(context, ExerciseUpdated(_result())),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextButton.icon(
            onPressed: () => Navigator.pop(context, ExerciseRemoved()),
            icon: const Icon(AppIcons.trash, color: AppColors.error, size: 18),
            label: Text(l10n.exerciseEditorRemove, style: const TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}

class _StepperRow extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback? onMinus;
  final VoidCallback? onPlus;

  const _StepperRow({required this.label, required this.value, required this.onMinus, required this.onPlus});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Expanded(child: Text(label, style: AppTypography.bodyLg)),
          _RoundButton(icon: AppIcons.minus, onTap: onMinus),
          SizedBox(
            width: 88,
            child: Text(value, textAlign: TextAlign.center, style: AppTypography.headingSm),
          ),
          _RoundButton(icon: AppIcons.plus, onTap: onPlus),
        ],
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  const _RoundButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface2,
      borderRadius: BorderRadius.circular(AppRadius.full),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.full),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, size: 18, color: onTap == null ? AppColors.textTertiary : AppColors.textPrimary),
        ),
      ),
    );
  }
}
