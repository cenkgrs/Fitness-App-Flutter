import '../../../shared/models/models.dart';

/// Workout programs and sessions. Users keep a library of programs; exactly
/// one is active at a time and drives the workouts tab.
abstract class WorkoutRepository {
  /// The active program, creating a starter one from [profile] on first use.
  Future<WorkoutProgram> getOrCreateProgram(UserProfile profile);

  /// Every program the user has, newest first.
  Future<List<WorkoutProgram>> getPrograms(String userId);

  /// Stores a new program; with [activate] it replaces the active one (the
  /// old one stays in the library).
  Future<void> addProgram(WorkoutProgram program, {bool activate = true});

  /// Saves edits to an existing program (name, days).
  Future<void> updateProgram(WorkoutProgram program);

  Future<void> activateProgram(String userId, String programId);

  /// Removes a program from the library. The active program can't be
  /// deleted; switch to another one first.
  Future<void> deleteProgram(String userId, String programId);

  Future<List<WorkoutSession>> getSessions(String userId);
  Future<WorkoutSession?> getSession(String sessionId);
  Future<void> saveSession(WorkoutSession session);
}
