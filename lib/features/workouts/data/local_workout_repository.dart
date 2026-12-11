import '../../../shared/models/models.dart';
import '../../../shared/services/local_storage_service.dart';
import '../domain/workout_program_generator.dart';
import '../domain/workout_repository.dart';

/// Offline/dev storage: each program under `program:<id>`, plus the id of
/// the active one. Older installs kept a single program under
/// `active_program`; it's moved into the library on first read.
class LocalWorkoutRepository implements WorkoutRepository {
  final LocalStorageService _storage;
  static const _legacyKey = 'active_program';
  static const _activeIdKey = 'active_program_id';
  static const _prefix = 'program:';
  static const _generator = WorkoutProgramGenerator();

  LocalWorkoutRepository(this._storage);

  WorkoutProgram _read(dynamic raw) => WorkoutProgram.fromJson(Map<String, dynamic>.from(raw as Map));

  Future<void> _put(WorkoutProgram program) => _storage.programsBox.put('$_prefix${program.id}', program.toJson());

  Future<void> _migrateLegacy() async {
    final box = _storage.programsBox;
    final raw = box.get(_legacyKey);
    if (raw == null) return;
    final program = _read(raw);
    await _put(program);
    await box.put(_activeIdKey, program.id);
    await box.delete(_legacyKey);
  }

  @override
  Future<WorkoutProgram> getOrCreateProgram(UserProfile profile) async {
    await _migrateLegacy();
    final programs = await getPrograms(profile.userId);
    final active = programs.where((p) => p.isActive).firstOrNull ?? programs.firstOrNull;
    if (active != null) {
      if (!active.isActive) await activateProgram(profile.userId, active.id);
      return active.copyWith(isActive: true);
    }
    final program = _generator.generate(profile);
    await addProgram(program);
    return program.copyWith(isActive: true);
  }

  @override
  Future<List<WorkoutProgram>> getPrograms(String userId) async {
    await _migrateLegacy();
    final box = _storage.programsBox;
    final activeId = box.get(_activeIdKey) as String?;
    return box.keys
        .whereType<String>()
        .where((k) => k.startsWith(_prefix))
        .map((k) => _read(box.get(k)))
        .where((p) => p.userId == userId)
        .map((p) => p.copyWith(isActive: p.id == activeId))
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<void> addProgram(WorkoutProgram program, {bool activate = true}) async {
    await _put(program.copyWith(isActive: false));
    if (activate) await _storage.programsBox.put(_activeIdKey, program.id);
  }

  @override
  Future<void> updateProgram(WorkoutProgram program) => _put(program.copyWith(isActive: false));

  @override
  Future<void> activateProgram(String userId, String programId) => _storage.programsBox.put(_activeIdKey, programId);

  @override
  Future<void> deleteProgram(String userId, String programId) async {
    if (_storage.programsBox.get(_activeIdKey) == programId) {
      throw StateError('The active program cannot be deleted');
    }
    await _storage.programsBox.delete('$_prefix$programId');
  }

  @override
  Future<List<WorkoutSession>> getSessions(String userId) async {
    return _storage.sessionsBox.values
        .map((raw) => WorkoutSession.fromJson(Map<String, dynamic>.from(raw as Map)))
        .where((s) => s.userId == userId)
        .toList()
      ..sort((a, b) => b.startedAt.compareTo(a.startedAt));
  }

  @override
  Future<WorkoutSession?> getSession(String sessionId) async {
    final raw = _storage.sessionsBox.get(sessionId);
    if (raw == null) return null;
    return WorkoutSession.fromJson(Map<String, dynamic>.from(raw as Map));
  }

  @override
  Future<void> saveSession(WorkoutSession session) async {
    await _storage.sessionsBox.put(session.id, session.toJson());
  }
}
