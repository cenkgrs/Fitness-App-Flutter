import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import '../../../../core/services/live_activity_service.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/utils/haptics_helper.dart';
import '../../../../core/utils/locale_resolver.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/models/models.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../data/exercise_library.dart';
import '../../domain/personal_record_detector.dart';
import '../../domain/progression_planner.dart';
import '../../domain/workout_runner_logic.dart';
import '../../domain/workout_runner_state.dart';
import '../workout_names.dart';
import 'workout_providers.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';

class WorkoutRunnerNotifier extends StateNotifier<WorkoutRunnerState> {
  final Ref _ref;
  Timer? _ticker;
  late final AppLifecycleListener _lifecycle;
  static const _tickInterval = Duration(seconds: 1);

  /// Wall-clock time of the last tick: timers stop while iOS suspends the
  /// app, so each tick advances by the real time that passed.
  DateTime _lastTick = DateTime.now();

  /// When the current rest ends, fixed once so the Live Activity and the
  /// background notification don't drift with every tick.
  DateTime? _restEndsAt;
  String? _lastLiveSignature;

  WorkoutRunnerNotifier(this._ref, WorkoutDay day, String userId)
      : super(WorkoutRunnerState.initial(
          day,
          WorkoutSession(
            id: const Uuid().v4(),
            userId: userId,
            workoutDayId: day.id,
            workoutDayName: day.name,
            status: WorkoutSessionStatus.inProgress,
            startedAt: DateTime.now(),
            sets: const [],
            planned: [
              if (day.id != freeWorkoutDayId)
                for (final e in day.exercises)
                  PlannedExercise(id: e.id, name: e.name, muscleGroup: e.muscleGroup, sets: e.sets.length),
            ],
          ),
        )) {
    WakelockPlus.enable();
    _ticker = Timer.periodic(_tickInterval, (_) => _onTick());
    _lifecycle = AppLifecycleListener(onHide: _onBackground, onShow: _onForeground);
    _syncLiveActivity(start: true);
  }

  @override
  set state(WorkoutRunnerState value) {
    super.state = value;
    _syncLiveActivity();
  }

  void _onTick() {
    final now = DateTime.now();
    final delta = now.difference(_lastTick);
    _lastTick = now;
    final wasResting = state.phase == WorkoutRunnerPhase.resting;
    final secondsLeft = state.restRemaining.inSeconds;
    state = WorkoutRunnerLogic.tick(state, delta);
    if (wasResting && state.phase == WorkoutRunnerPhase.resting) {
      if (secondsLeft <= 3 && secondsLeft > 0) {
        HapticsHelper.restTimerTick();
      }
    } else if (wasResting && state.phase == WorkoutRunnerPhase.exercising) {
      HapticsHelper.restTimerFinished();
    }
  }

  void completeSet({required double actualWeight, required int actualReps, int? rpe}) {
    state = WorkoutRunnerLogic.completeSet(state, actualWeight: actualWeight, actualReps: actualReps, rpe: rpe);
    if (state.phase == WorkoutRunnerPhase.resting) {
      // The rest length the user picked in Settings applies to every set.
      final rest = _ref.read(settingsControllerProvider).defaultRestTime;
      state = state.copyWith(restRemaining: rest, restTotal: rest);
    }
    HapticsHelper.setCompleted();
    if (state.phase == WorkoutRunnerPhase.finished) {
      _finish();
    }
  }

  void skipRest() => state = WorkoutRunnerLogic.skipRest(state);

  void addRest(Duration delta) {
    _restEndsAt = null;
    state = WorkoutRunnerLogic.adjustRest(state, delta);
  }

  void togglePause() => state = WorkoutRunnerLogic.togglePause(state);

  void updateDraftWeight(double weight) => state = WorkoutRunnerLogic.updateDraft(state, weight: weight);

  void updateDraftReps(int reps) => state = WorkoutRunnerLogic.updateDraft(state, reps: reps);

  /// Ends the current exercise (keeping any sets done) and moves on.
  void endExercise() {
    state = WorkoutRunnerLogic.endExercise(state);
    if (state.phase == WorkoutRunnerPhase.finished) {
      _finish();
    }
  }

  void addExtraSet() => state = WorkoutRunnerLogic.addExtraSet(state);

  /// Swaps the current exercise for [replacement], at the weight the lifter
  /// is due for on it.
  Future<void> swapExercise(Exercise replacement) async {
    final plannedReps = state.currentPlannedSet?.targetReps;
    final ready = await _withTargets(replacement, reps: plannedReps);
    if (mounted) state = WorkoutRunnerLogic.swapExercise(state, ready);
  }

  Future<void> addExercise(Exercise exercise) async {
    final ready = await _withTargets(exercise);
    if (mounted) state = WorkoutRunnerLogic.addExercise(state, ready);
  }

  /// [exercise] with weights from the last time it was done, stepped up if
  /// every rep was hit (the same rule as program exercises).
  Future<Exercise> _withTargets(Exercise exercise, {int? reps}) async {
    final timed = libraryExercise(exercise.name)?.isTimed ?? false;
    final base = reps == null || timed
        ? exercise
        : exercise.copyWith(sets: [for (final s in exercise.sets) s.copyWith(targetReps: reps)]);
    try {
      final history = await _ref.read(workoutSessionsProvider.future);
      final formatter = _ref.read(weightFormatterProvider);
      final plan = ProgressionPlanner.plan(
        state.day.copyWith(exercises: [base]),
        history,
        incrementKg: formatter.toKg(formatter.suffix == 'lb' ? 5 : 2.5),
      );
      return plan.day.exercises.first;
    } catch (_) {
      return base; // No history to hand: the lifter sets the weight.
    }
  }

  void goToExercise(int index) => state = WorkoutRunnerLogic.goToExercise(state, index);

  /// Saves the sets logged so far and ends the workout.
  void finishEarly() {
    if (state.phase == WorkoutRunnerPhase.finished) return;
    state = WorkoutRunnerLogic.finishEarly(state);
    _finish();
  }

  AppLocalizations get _l10n =>
      lookupAppLocalizations(Locale(resolveLanguageCode(_ref.read(settingsControllerProvider).languageCode)));

  String _setLine(AppLocalizations l10n) {
    final set = state.setIndex + 1;
    if (state.draftWeightKg <= 0) return l10n.liveSetReps(set, state.draftReps);
    return l10n.liveSetTarget(set, _ref.read(weightFormatterProvider).format(state.draftWeightKg), state.draftReps);
  }

  String _upNext(AppLocalizations l10n) => '${exerciseName(l10n, state.currentExercise.name)} · ${_setLine(l10n)}';

  bool get _isCountingDown => state.phase == WorkoutRunnerPhase.resting && !state.isPaused;

  /// Mirrors the runner onto the Lock Screen / Dynamic Island. Called on
  /// every state change but only talks to the platform when what's shown
  /// actually changes.
  void _syncLiveActivity({bool start = false}) {
    if (state.phase == WorkoutRunnerPhase.finished) return;
    if (_isCountingDown) {
      _restEndsAt ??= DateTime.now().add(state.restRemaining);
    } else {
      _restEndsAt = null;
    }
    final l10n = _l10n;
    final (title, subtitle) = state.isPaused
        ? (l10n.livePaused, exerciseName(l10n, state.currentExercise.name))
        : _isCountingDown
            ? (l10n.liveRestTitle, l10n.liveNext(_upNext(l10n)))
            : (exerciseName(l10n, state.currentExercise.name), _setLine(l10n));
    final setsDone = state.session.sets.where((s) => s.isCompleted).length;
    final signature = '$title|$subtitle|$setsDone|${_restEndsAt?.millisecondsSinceEpoch}';
    if (!start && signature == _lastLiveSignature) return;
    _lastLiveSignature = signature;
    if (start) {
      LiveActivityService.start(
        workoutName: workoutDayName(l10n, state.day.name),
        restEndsAt: _restEndsAt,
        title: title,
        subtitle: subtitle,
        setsDone: setsDone,
        setsTotal: state.totalPlannedSets,
      );
    } else {
      LiveActivityService.update(
        restEndsAt: _restEndsAt,
        title: title,
        subtitle: subtitle,
        setsDone: setsDone,
        setsTotal: state.totalPlannedSets,
      );
    }
  }

  /// The app may be suspended before the rest ends, so hand the "rest's
  /// over" cue to the OS.
  void _onBackground() {
    final endsAt = _restEndsAt;
    if (!_isCountingDown || endsAt == null) return;
    final l10n = _l10n;
    NotificationService.scheduleAt(
      id: NotificationIds.restOver,
      title: l10n.restOverTitle,
      body: l10n.liveNext(_upNext(l10n)),
      at: endsAt,
    );
  }

  // The next tick catches up with the time away on its own.
  void _onForeground() => NotificationService.cancel(NotificationIds.restOver);

  Future<void> _finish() async {
    WakelockPlus.disable();
    LiveActivityService.end();
    NotificationService.cancel(NotificationIds.restOver);
    // Nothing logged (every exercise skipped): there's no workout to keep.
    if (!state.session.sets.any((s) => s.isCompleted)) {
      state = state.copyWith(isSaved: true);
      return;
    }
    final priorSessions = await _ref.read(workoutRepositoryProvider).getSessions(state.session.userId);
    final prSetIds = detectPersonalRecordSetIds(
      priorSessions: priorSessions,
      currentSession: state.session,
    );

    final finalSession = state.session.copyWith(personalRecordSetIds: prSetIds);
    state = state.copyWith(session: finalSession);
    await _ref.read(workoutRepositoryProvider).saveSession(finalSession);
    _ref.invalidate(workoutSessionsProvider);
    _ref.invalidate(consistencyProvider);
    _ref.invalidate(sessionByIdProvider(finalSession.id));
    if (mounted) state = state.copyWith(isSaved: true);
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _lifecycle.dispose();
    WakelockPlus.disable();
    LiveActivityService.end();
    NotificationService.cancel(NotificationIds.restOver);
    super.dispose();
  }
}

final workoutRunnerProvider = StateNotifierProvider.autoDispose
    .family<WorkoutRunnerNotifier, WorkoutRunnerState, WorkoutDay>((ref, day) {
  final userId = ref.watch(authStateProvider).valueOrNull?.id ?? 'local';
  return WorkoutRunnerNotifier(ref, day, userId);
});
