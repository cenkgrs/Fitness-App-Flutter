import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/config/supabase_config.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../../core/utils/locale_resolver.dart';
import '../../../../shared/ai/ai_providers.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/services/consistency_service.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../profile/presentation/controllers/profile_providers.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../../data/local_workout_repository.dart';
import '../../data/supabase_workout_repository.dart';
import '../../domain/progression_planner.dart';
import '../../domain/workout_repository.dart';

final workoutRepositoryProvider = Provider<WorkoutRepository>((ref) {
  if (SupabaseConfig.isConfigured) {
    return SupabaseWorkoutRepository(Supabase.instance.client);
  }
  return LocalWorkoutRepository(ref.watch(localStorageServiceProvider));
});

final activeProgramProvider = FutureProvider<WorkoutProgram?>((ref) async {
  final profile = await ref.watch(userProfileProvider.future);
  if (profile == null) return null;
  return ref.watch(workoutRepositoryProvider).getOrCreateProgram(profile);
});

final workoutSessionsProvider = FutureProvider<List<WorkoutSession>>((ref) async {
  final user = ref.watch(authStateProvider).valueOrNull;
  return ref.watch(workoutRepositoryProvider).getSessions(user?.id ?? 'local');
});

final consistencyProvider = FutureProvider<WeeklyConsistency>((ref) async {
  final sessions = await ref.watch(workoutSessionsProvider.future);
  return const ConsistencyService().compute(sessions);
});

final todaysWorkoutDayProvider = FutureProvider<WorkoutDay?>((ref) async {
  final program = await ref.watch(activeProgramProvider.future);
  if (program == null) return null;
  final weekday = DateTime.now().weekday; // 1=Mon..7=Sun
  try {
    return program.days.firstWhere((d) => d.dayOfWeek == weekday);
  } catch (_) {
    return null;
  }
});

final sessionByIdProvider = FutureProvider.family<WorkoutSession?, String>((ref, sessionId) async {
  return ref.watch(workoutRepositoryProvider).getSession(sessionId);
});

/// Every program the user has kept, newest first (the active one included).
final programLibraryProvider = FutureProvider<List<WorkoutProgram>>((ref) async {
  // Reading the active program first makes sure a starter exists.
  final active = await ref.watch(activeProgramProvider.future);
  if (active == null) return const [];
  return ref.watch(workoutRepositoryProvider).getPrograms(active.userId);
});

/// Program library actions: create with AI, switch, save edits, delete.
/// The state is loading while one runs and carries its error if it fails.
class ProgramLibraryController extends AsyncNotifier<void> {
  static const _uuid = Uuid();

  @override
  Future<void> build() async {}

  WorkoutRepository get _repo => ref.read(workoutRepositoryProvider);

  Future<String> _userId() async {
    final profile = await ref.read(userProfileProvider.future);
    if (profile == null) throw StateError('No profile');
    return profile.userId;
  }

  Future<bool> _run(Future<void> Function() action) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(action);
    ref.invalidate(activeProgramProvider);
    ref.invalidate(programLibraryProvider);
    return !state.hasError;
  }

  /// Asks the AI coach for a new program and makes it the active one. The
  /// previous program stays in the library. Returns the new program, or
  /// null if it failed (the error is in [state]).
  Future<WorkoutProgram?> createWithAi() async {
    final coach = ref.read(aiWorkoutCoachProvider);
    if (coach == null) {
      state = AsyncError(StateError('AI is not configured'), StackTrace.current);
      return null;
    }
    WorkoutProgram? created;
    await _run(() async {
      final profile = await ref.read(userProfileProvider.future);
      if (profile == null) throw StateError('No profile to generate a plan from');
      final locale = resolveLanguageCode(ref.read(settingsControllerProvider).languageCode);
      final program = await coach.generateWorkoutPlan(profile, locale: locale);
      await _repo.addProgram(program);
      created = program;
    });
    return created;
  }

  Future<bool> activate(String programId) async => _run(() async => _repo.activateProgram(await _userId(), programId));

  Future<bool> delete(String programId) async => _run(() async => _repo.deleteProgram(await _userId(), programId));

  /// Saves a program from the editor: a new one is added (and activated if
  /// asked), an existing one is updated in place.
  Future<bool> save(WorkoutProgram program, {required bool isNew, bool activate = false}) =>
      _run(() => isNew ? _repo.addProgram(program, activate: activate) : _repo.updateProgram(program));

  /// A copy of [program] under [name], kept inactive in the library.
  Future<bool> duplicate(WorkoutProgram program, String name) => _run(() => _repo.addProgram(
        program.copyWith(
          id: _uuid.v4(),
          name: name,
          createdAt: DateTime.now(),
          source: ProgramSource.custom,
          days: [for (final d in program.days) d.copyWithId(_uuid.v4())],
        ),
        activate: false,
      ));
}

final programLibraryControllerProvider =
    AsyncNotifierProvider<ProgramLibraryController, void>(ProgramLibraryController.new);

/// The free workout being started, for the `/workout/active/free` route.
final freeWorkoutProvider = StateProvider<WorkoutDay?>((ref) => null);

/// A program day with today's targets filled in from the lifter's history
/// (see [ProgressionPlanner]). History is read, not watched: saving the
/// session at the end of a workout must not re-plan — and so restart — the
/// workout that's still on screen.
final progressionPlanProvider = FutureProvider.autoDispose.family<ProgressionPlan?, String>((ref, dayId) async {
  final WorkoutDay day;
  if (dayId == freeWorkoutDayId) {
    final free = ref.watch(freeWorkoutProvider);
    if (free == null) return null;
    day = free;
  } else {
    final program = await ref.watch(activeProgramProvider.future);
    if (program == null || program.days.isEmpty) return null;
    day = program.days.firstWhere((d) => d.id == dayId, orElse: () => program.days.first);
  }
  final history = await ref.read(workoutSessionsProvider.future);
  final formatter = ref.read(weightFormatterProvider);
  // One tap of the weight stepper: 2.5 kg, or 5 lb for imperial users.
  final incrementKg = formatter.toKg(formatter.suffix == 'lb' ? 5 : 2.5);
  return ProgressionPlanner.plan(day, history, incrementKg: incrementKg);
});
