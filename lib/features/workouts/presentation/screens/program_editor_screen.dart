import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/muscle_group_visuals.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/utils/text_case.dart';
import '../../../profile/presentation/controllers/profile_providers.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../controllers/workout_providers.dart';
import '../program_actions.dart';
import '../widgets/exercise_sheets.dart';
import '../workout_names.dart';

const _uuid = Uuid();

/// Builds a new program ([programId] null) or edits a saved one: its name
/// and, for each weekday, whether it's a rest day and which exercises it has.
class ProgramEditorScreen extends ConsumerStatefulWidget {
  final String? programId;
  const ProgramEditorScreen({super.key, this.programId});

  @override
  ConsumerState<ProgramEditorScreen> createState() => _ProgramEditorScreenState();
}

class _ProgramEditorScreenState extends ConsumerState<ProgramEditorScreen> {
  WorkoutProgram? _draft;
  final _name = TextEditingController();
  bool _dirty = false;
  bool _saving = false;

  bool get _isNew => widget.programId == null;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  /// A fresh week: three empty sessions (Mon/Wed/Fri), the rest off.
  WorkoutProgram _blankProgram(AppLocalizations l10n, UserProfile? profile) {
    final minutes = profile?.workoutDurationMinutes ?? 60;
    const letters = {1: 'A', 3: 'B', 5: 'C'};
    return WorkoutProgram(
      id: _uuid.v4(),
      userId: profile?.userId ?? 'local',
      name: l10n.programEditorDefaultName,
      createdAt: DateTime.now(),
      source: ProgramSource.custom,
      days: completeWeek(
        [
          for (final MapEntry(key: weekday, value: letter) in letters.entries)
            WorkoutDay(
              id: _uuid.v4(),
              name: '${l10n.dayEditorDefaultName} $letter',
              dayOfWeek: weekday,
              exercises: const [],
              estimatedDuration: Duration(minutes: minutes),
            ),
        ],
        restDayId: (_) => _uuid.v4(),
      ),
    );
  }

  void _initDraft(AppLocalizations l10n) {
    if (_draft != null) return;
    if (_isNew) {
      _draft = _blankProgram(l10n, ref.read(userProfileProvider).valueOrNull);
    } else {
      final programs = ref.read(programLibraryProvider).valueOrNull;
      final program = programs?.where((p) => p.id == widget.programId).firstOrNull;
      if (program == null) return;
      _draft = program.copyWith(days: completeWeek(program.days, restDayId: (_) => _uuid.v4()));
    }
    _name.text = workoutProgramName(l10n, _draft!.name);
  }

  void _updateDay(WorkoutDay day) {
    setState(() {
      _draft = _draft!.copyWith(days: [for (final d in _draft!.days) d.id == day.id ? day : d]);
      _dirty = true;
    });
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final draft = _draft!;
    // A training day left without exercises is saved as a rest day.
    final days = [
      for (final d in draft.days)
        d.isRestDay || d.exercises.isNotEmpty ? d : d.copyWith(isRestDay: true, exercises: const []),
    ];
    if (days.every((d) => d.isRestDay)) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.programEditorNeedsTraining)));
      return;
    }
    final typed = _name.text.trim();
    final program = draft.copyWith(
      // Keep the stored (translatable) name if the user didn't change it.
      name: typed.isEmpty || typed == workoutProgramName(l10n, draft.name) ? draft.name : typed,
      days: days,
      source: _isNew ? ProgramSource.custom : null,
    );

    setState(() => _saving = true);
    final ok = await ref.read(programLibraryControllerProvider.notifier).save(program, isNew: _isNew, activate: _isNew);
    if (!mounted) return;
    setState(() => _saving = false);
    final messenger = ScaffoldMessenger.of(context);
    if (!ok) {
      final error = ref.read(programLibraryControllerProvider).error;
      messenger.showSnackBar(SnackBar(content: Text(l10n.programsActionFailed('$error'))));
      return;
    }
    messenger.showSnackBar(SnackBar(
      content: Text(_isNew ? l10n.programsSwitched(workoutProgramName(l10n, program.name)) : l10n.programEditorSaved),
    ));
    _dirty = false;
    Navigator.of(context).pop();
  }

  Future<bool> _confirmLeave() async {
    final l10n = AppLocalizations.of(context)!;
    return confirmDestructive(
      context,
      title: l10n.programEditorUnsavedTitle,
      confirmLabel: l10n.programEditorLeave,
      cancelLabel: l10n.programEditorKeepEditing,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // Wait for the library when editing, so the draft starts from it.
    final library = ref.watch(programLibraryProvider);
    if (!_isNew && library.isLoading && _draft == null) {
      return Scaffold(appBar: AppBar(), body: const Center(child: CircularProgressIndicator(color: AppColors.primary)));
    }
    _initDraft(l10n);
    final draft = _draft;
    if (draft == null) {
      return Scaffold(appBar: AppBar(), body: Center(child: Text(l10n.workoutDetailNotFound)));
    }
    final lang = Localizations.localeOf(context).languageCode;

    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (await _confirmLeave() && context.mounted) {
          _dirty = false;
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_isNew ? l10n.programEditorNewTitle : l10n.programEditorEditTitle),
          actions: [
            TextButton(
              onPressed: _saving ? null : _save,
              child: _saving
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : Text(l10n.commonSave),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenMargin, AppSpacing.sm, AppSpacing.screenMargin, AppSpacing.xxl),
          children: [
            TextField(
              controller: _name,
              decoration: InputDecoration(labelText: l10n.programEditorName),
              textCapitalization: TextCapitalization.sentences,
              // Rebuild so PopScope starts guarding the back gesture.
              onChanged: (_) => setState(() => _dirty = true),
            ),
            const SizedBox(height: AppSpacing.lg),
            for (final day in draft.days) ...[
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.md, bottom: AppSpacing.sm),
                child: Text(upperForLocale(weekdayName(l10n, day.dayOfWeek), lang), style: AppTypography.overline),
              ),
              AppCard(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
                onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                  builder: (_) => DayEditorScreen(day: day, onChanged: _updateDay),
                )),
                child: Row(
                  children: [
                    Icon(
                      day.isRestDay ? AppIcons.moon : AppIcons.barbell,
                      color: day.isRestDay ? AppColors.textTertiary : AppColors.primary,
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            day.isRestDay ? l10n.programEditorRestDay : workoutDayName(l10n, day.name),
                            style: day.isRestDay
                                ? AppTypography.bodyLg.copyWith(color: AppColors.textSecondary)
                                : AppTypography.bodyLg,
                          ),
                          if (!day.isRestDay)
                            Text(l10n.programEditorExercises(day.exercises.length), style: AppTypography.caption),
                        ],
                      ),
                    ),
                    const Icon(AppIcons.caretRight, color: AppColors.textTertiary),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// One weekday of a program being edited. Changes go straight back to the
/// program editor through [onChanged]; nothing is saved until it is.
class DayEditorScreen extends ConsumerStatefulWidget {
  final WorkoutDay day;
  final ValueChanged<WorkoutDay> onChanged;

  const DayEditorScreen({super.key, required this.day, required this.onChanged});

  @override
  ConsumerState<DayEditorScreen> createState() => _DayEditorScreenState();
}

class _DayEditorScreenState extends ConsumerState<DayEditorScreen> {
  late WorkoutDay _day = widget.day;
  late final _name = TextEditingController();
  bool _nameReady = false;

  /// The day before it was switched to rest, so flipping the switch back
  /// brings its exercises back too.
  WorkoutDay? _beforeRest;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _set(WorkoutDay day) {
    setState(() => _day = day);
    widget.onChanged(day);
  }

  void _setRestDay(bool rest, AppLocalizations l10n) {
    if (rest) {
      _beforeRest = _day;
      _set(_day.copyWith(isRestDay: true, exercises: const [], name: 'Rest & Recovery', estimatedDuration: Duration.zero));
      return;
    }
    final before = _beforeRest;
    if (before != null) {
      _set(before);
      return;
    }
    final minutes = ref.read(userProfileProvider).valueOrNull?.workoutDurationMinutes ?? 60;
    _name.text = l10n.dayEditorDefaultName;
    _set(_day.copyWith(
      isRestDay: false,
      name: l10n.dayEditorDefaultName,
      estimatedDuration: Duration(minutes: minutes),
    ));
  }

  Future<void> _addExercise() async {
    final picked = await showExercisePicker(context, taken: {for (final e in _day.exercises) e.id});
    if (picked == null || !mounted) return;
    _set(_day.copyWith(exercises: [..._day.exercises, picked]));
    // Straight on to sets/reps/weight for the new exercise.
    await _editExercise(_day.exercises.length - 1);
  }

  Future<void> _editExercise(int index) async {
    final result = await showExerciseEditor(context, _day.exercises[index]);
    if (!mounted) return;
    final exercises = [..._day.exercises];
    switch (result) {
      case ExerciseUpdated(:final exercise):
        exercises[index] = exercise;
      case ExerciseRemoved():
        exercises.removeAt(index);
      case null:
        return;
    }
    _set(_day.copyWith(exercises: exercises));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final formatter = ref.watch(weightFormatterProvider);
    if (!_nameReady) {
      _name.text = _day.isRestDay ? '' : workoutDayName(l10n, _day.name);
      _nameReady = true;
    }
    final minutes = _day.estimatedDuration.inMinutes;

    return Scaffold(
      appBar: AppBar(title: Text(weekdayName(l10n, _day.dayOfWeek))),
      body: ReorderableListView.builder(
        padding:
            const EdgeInsets.fromLTRB(AppSpacing.screenMargin, AppSpacing.sm, AppSpacing.screenMargin, AppSpacing.xxl),
        buildDefaultDragHandles: false,
        header: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.programEditorRestDay, style: AppTypography.bodyLg),
              value: _day.isRestDay,
              onChanged: (v) => _setRestDay(v, l10n),
            ),
            if (!_day.isRestDay) ...[
              TextField(
                controller: _name,
                decoration: InputDecoration(labelText: l10n.dayEditorName),
                textCapitalization: TextCapitalization.sentences,
                onChanged: (v) {
                  final typed = v.trim();
                  if (typed.isNotEmpty) _set(_day.copyWith(name: typed));
                },
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(child: Text(l10n.dayEditorDuration, style: AppTypography.bodyLg)),
                  IconButton(
                    icon: const Icon(AppIcons.minus),
                    onPressed: minutes > 15
                        ? () => _set(_day.copyWith(estimatedDuration: Duration(minutes: minutes - 5)))
                        : null,
                  ),
                  Text(l10n.onboardingDurationMinutes(minutes), style: AppTypography.headingSm),
                  IconButton(
                    icon: const Icon(AppIcons.plus),
                    onPressed: minutes < 180
                        ? () => _set(_day.copyWith(estimatedDuration: Duration(minutes: minutes + 5)))
                        : null,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              if (_day.exercises.length > 1)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Text(l10n.dayEditorReorderHint, style: AppTypography.caption),
                ),
            ],
          ],
        ),
        footer: _day.isRestDay
            ? null
            : Padding(
                padding: const EdgeInsets.only(top: AppSpacing.md),
                child: SecondaryButton(label: l10n.dayEditorAddExercise, icon: AppIcons.plus, onPressed: _addExercise),
              ),
        itemCount: _day.exercises.length,
        onReorderItem: (from, to) {
          final exercises = [..._day.exercises];
          exercises.insert(to, exercises.removeAt(from));
          _set(_day.copyWith(exercises: exercises));
        },
        itemBuilder: (context, i) {
          final exercise = _day.exercises[i];
          final working = exercise.sets.where((s) => !s.isWarmup).toList();
          final reps = working.isEmpty ? 0 : working.first.targetReps;
          final weight = working.isEmpty ? 0.0 : working.first.targetWeightKg;
          final detail = [
            l10n.exerciseCardSetsReps(working.length, reps),
            if (weight > 0) formatter.format(weight),
            muscleGroupLabel(l10n, exercise.muscleGroup),
          ].join(' · ');
          return Padding(
            // A program may list the same exercise twice in a day, so the id
            // alone isn't a unique key.
            key: ValueKey((exercise.id, _day.exercises.take(i).where((e) => e.id == exercise.id).length)),
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: AppCard(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.sm, AppSpacing.md),
              onTap: () => _editExercise(i),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(exerciseName(l10n, exercise.name), style: AppTypography.bodyLg),
                        Text(detail, style: AppTypography.caption),
                      ],
                    ),
                  ),
                  ReorderableDragStartListener(
                    index: i,
                    child: const Padding(
                      padding: EdgeInsets.all(AppSpacing.sm),
                      child: Icon(AppIcons.dotsSixVertical, color: AppColors.textTertiary),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
