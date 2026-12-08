import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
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

/// Regenerates the active program via [AIWorkoutCoach] on demand (button
/// tap only — no automatic/scheduled regeneration, per product decision).
class AIProgramRegenerationController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> regenerate() async {
    final coach = ref.read(aiWorkoutCoachProvider);
    if (coach == null) {
      state = AsyncError(StateError('AI is not configured'), StackTrace.current);
      return;
    }
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final profile = await ref.read(userProfileProvider.future);
      if (profile == null) throw StateError('No profile to generate a plan from');
      final locale = resolveLanguageCode(ref.read(settingsControllerProvider).languageCode);
      final program = await coach.generateWorkoutPlan(profile, locale: locale);
      await ref.read(workoutRepositoryProvider).saveProgram(program);
      ref.invalidate(activeProgramProvider);
    });
  }
}

final aiProgramRegenerationControllerProvider =
    AsyncNotifierProvider<AIProgramRegenerationController, void>(AIProgramRegenerationController.new);

/// A program day with today's targets filled in from the lifter's history
/// (see [ProgressionPlanner]). History is read, not watched: saving the
/// session at the end of a workout must not re-plan — and so restart — the
/// workout that's still on screen.
final progressionPlanProvider = FutureProvider.autoDispose.family<ProgressionPlan?, String>((ref, dayId) async {
  final program = await ref.watch(activeProgramProvider.future);
  if (program == null || program.days.isEmpty) return null;
  final day = program.days.firstWhere((d) => d.id == dayId, orElse: () => program.days.first);
  final history = await ref.read(workoutSessionsProvider.future);
  final formatter = ref.read(weightFormatterProvider);
  // One tap of the weight stepper: 2.5 kg, or 5 lb for imperial users.
  final incrementKg = formatter.toKg(formatter.suffix == 'lb' ? 5 : 2.5);
  return ProgressionPlanner.plan(day, history, incrementKg: incrementKg);
});
