import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:repwise/core/theme/app_theme.dart';
import 'package:repwise/features/auth/presentation/controllers/auth_controller.dart';
import 'package:repwise/features/profile/presentation/controllers/profile_providers.dart';
import 'package:repwise/features/settings/domain/settings_repository.dart';
import 'package:repwise/features/settings/presentation/controllers/settings_controller.dart';
import 'package:repwise/features/workouts/data/exercise_library.dart';
import 'package:repwise/features/workouts/domain/workout_program_generator.dart';
import 'package:repwise/features/workouts/domain/workout_repository.dart';
import 'package:repwise/features/workouts/presentation/controllers/workout_providers.dart';
import 'package:repwise/features/workouts/presentation/screens/program_editor_screen.dart';
import 'package:repwise/features/workouts/presentation/screens/program_library_screen.dart';
import 'package:repwise/features/workouts/presentation/screens/workouts_screen.dart';
import 'package:repwise/l10n/app_localizations.dart';
import 'package:repwise/shared/ai/ai_providers.dart';
import 'package:repwise/shared/ai/ai_workout_coach.dart';
import 'package:repwise/shared/models/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _profile = UserProfile(
  userId: 'u1',
  name: 'Test',
  age: 28,
  heightCm: 180,
  weightKg: 80,
  gender: Gender.male,
  fitnessLevel: FitnessLevel.intermediate,
  primaryGoal: PrimaryGoal.buildMuscle,
  targetWeightKg: 78,
  workoutDaysPerWeek: 4,
  workoutDurationMinutes: 60,
  workoutLocation: WorkoutLocation.gym,
  availableEquipment: [Equipment.barbell],
  activityLevel: ActivityLevel.moderatelyActive,
  nutritionPreference: NutritionPreference.standard,
);

class _FakeRepo implements WorkoutRepository {
  List<WorkoutProgram> programs;
  _FakeRepo(this.programs);

  WorkoutProgram get active => programs.singleWhere((p) => p.isActive);

  @override
  Future<WorkoutProgram> getOrCreateProgram(UserProfile profile) async => active;
  @override
  Future<List<WorkoutProgram>> getPrograms(String userId) async => [...programs];
  @override
  Future<void> addProgram(WorkoutProgram program, {bool activate = true}) async {
    programs = [program.copyWith(isActive: false), ...programs];
    if (activate) await activateProgram(program.userId, program.id);
  }

  @override
  Future<void> updateProgram(WorkoutProgram program) async =>
      programs = [for (final p in programs) p.id == program.id ? program : p];
  @override
  Future<void> activateProgram(String userId, String programId) async =>
      programs = [for (final p in programs) p.copyWith(isActive: p.id == programId)];
  @override
  Future<void> deleteProgram(String userId, String programId) async =>
      programs = programs.where((p) => p.id != programId).toList();
  @override
  Future<List<WorkoutSession>> getSessions(String userId) async => const [];
  @override
  Future<WorkoutSession?> getSession(String sessionId) async => null;
  @override
  Future<void> saveSession(WorkoutSession session) async {}
}

class _FakeSettings implements SettingsRepository {
  @override
  AppSettings getSettings() => const AppSettings();
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}

class _FakeCoach implements AIWorkoutCoach {
  int calls = 0;
  @override
  Future<WorkoutProgram> generateWorkoutPlan(UserProfile profile, {String locale = 'en'}) async {
    calls++;
    await Future<void>.delayed(const Duration(seconds: 1));
    return const WorkoutProgramGenerator().generate(profile).copyWith(id: 'ai', name: 'AI Plan', source: ProgramSource.ai);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

void main() {
  setUpAll(() async {
    // Real fonts, so overflow checks mean something.
    final loader = FontLoader('Manrope');
    for (final f in Directory('assets/fonts').listSync().whereType<File>().where((f) => f.path.contains('Manrope'))) {
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });

  late _FakeRepo repo;
  late _FakeCoach coach;

  setUp(() {
    SharedPreferences.setMockInitialValues({'ai_data_consent_local': true});
    final starter = const WorkoutProgramGenerator().generate(_profile).copyWith(id: 'p1', isActive: true);
    final old = const WorkoutProgramGenerator()
        .generate(_profile)
        .copyWith(id: 'p2', name: 'Ein ziemlich langer Programmname', source: ProgramSource.ai);
    repo = _FakeRepo([starter, old]);
    coach = _FakeCoach();
  });

  Future<void> pumpAt(WidgetTester tester, String location, {String lang = 'en', Size size = const Size(375, 667)}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);
    final router = GoRouter(initialLocation: '/workouts', routes: [
      GoRoute(path: '/workouts', builder: (_, __) => const WorkoutsScreen(), routes: [
        GoRoute(path: 'programs', builder: (_, __) => const ProgramLibraryScreen(), routes: [
          GoRoute(path: 'new', builder: (_, __) => const ProgramEditorScreen()),
          GoRoute(
            path: ':id/edit',
            builder: (_, state) => ProgramEditorScreen(programId: state.pathParameters['id']),
          ),
        ]),
      ]),
    ]);
    addTearDown(router.dispose);
    await tester.pumpWidget(ProviderScope(
      key: UniqueKey(),
      overrides: [
        workoutRepositoryProvider.overrideWithValue(repo),
        authStateProvider.overrideWith((ref) => Stream.value(null)),
        userProfileProvider.overrideWith((ref) async => _profile),
        workoutSessionsProvider.overrideWith((ref) async => const []),
        settingsRepositoryProvider.overrideWithValue(_FakeSettings()),
        aiWorkoutCoachProvider.overrideWithValue(coach),
      ],
      child: MaterialApp.router(
        theme: AppTheme.light,
        locale: Locale(lang),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ));
    await tester.pumpAndSettle();
    if (location != '/workouts') {
      router.push(location);
      await tester.pumpAndSettle();
    }
  }

  for (final lang in ['en', 'tr', 'de', 'es', 'fr']) {
    testWidgets('program screens lay out on a small phone ($lang)', (tester) async {
      final l10n = lookupAppLocalizations(Locale(lang));
      await pumpAt(tester, '/workouts', lang: lang);
      expect(tester.takeException(), isNull, reason: 'workouts');
      await pumpAt(tester, '/workouts/programs', lang: lang);
      expect(tester.takeException(), isNull, reason: 'library');
      expect(find.text(l10n.programsCreateAi), findsOneWidget);
      await pumpAt(tester, '/workouts/programs/p1/edit', lang: lang);
      expect(tester.takeException(), isNull, reason: 'editor');
      await tester.tap(find.text(l10n.programEditorExercises(7)).first);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'day editor');
      await tester.drag(find.byType(ReorderableListView), const Offset(0, -900));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'day editor, scrolled');
      await tester.tap(find.text(l10n.dayEditorAddExercise));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'picker');
    });
  }

  testWidgets('AI asks first, and keeps the old program', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await pumpAt(tester, '/workouts');
    await tester.tap(find.byTooltip(l10n.workoutsAiUpdateTooltip));
    await tester.pumpAndSettle();
    expect(find.text(l10n.programsAiConfirmTitle), findsOneWidget);
    await tester.tap(find.text(l10n.commonCancel));
    await tester.pumpAndSettle();
    expect(coach.calls, 0);

    await tester.tap(find.byTooltip(l10n.workoutsAiUpdateTooltip));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.programsAiConfirmAction));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text(l10n.programsAiCreating), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text(l10n.programsAiCreating), findsNothing);
    expect(repo.active.id, 'ai');
    expect(repo.programs.map((p) => p.id), ['ai', 'p1', 'p2']);
    expect(find.text('AI Plan'), findsOneWidget);
  });

  testWidgets('switching programs from the library', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await pumpAt(tester, '/workouts/programs');
    await tester.tap(find.text('Ein ziemlich langer Programmname'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.programsUse));
    await tester.pumpAndSettle();
    expect(repo.active.id, 'p2');
  });

  testWidgets('building a program by hand', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await pumpAt(tester, '/workouts/programs/new');
    await tester.tap(find.text(l10n.commonSave));
    await tester.pump();
    expect(find.text(l10n.programEditorNeedsTraining), findsOneWidget);
    expect(repo.programs.length, 2);

    await tester.enterText(find.byType(TextField), 'My split');
    await tester.tap(find.text('Workout A'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.dayEditorAddExercise));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'hip thrust');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hip Thrust'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.commonSave).last);
    await tester.pumpAndSettle();
    expect(find.text('Hip Thrust'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.commonSave));
    await tester.pumpAndSettle();

    expect(repo.active.name, 'My split');
    expect(repo.active.source, ProgramSource.custom);
    expect(repo.active.trainingDayCount, 1, reason: 'empty days are saved as rest');
    expect(repo.active.days.first.exercises.single.name, 'Hip Thrust');
  });

  testWidgets('leaving after renaming asks before discarding', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await pumpAt(tester, '/workouts/programs/p1/edit');
    await tester.enterText(find.byType(TextField), 'Renamed');
    await tester.pump();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text(l10n.programEditorUnsavedTitle), findsOneWidget);
    await tester.tap(find.text(l10n.programEditorKeepEditing));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.commonSave));
    await tester.pumpAndSettle();
    expect(repo.programs.firstWhere((p) => p.id == 'p1').name, 'Renamed');
    expect(find.byType(ProgramEditorScreen), findsNothing);
  });

  Future<List<WorkoutDay>> pumpDay(WidgetTester tester, WorkoutDay day) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 1200);
    addTearDown(tester.view.reset);
    final changes = <WorkoutDay>[];
    await tester.pumpWidget(ProviderScope(
      overrides: [
        userProfileProvider.overrideWith((ref) async => _profile),
        settingsRepositoryProvider.overrideWithValue(_FakeSettings()),
      ],
      child: MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: DayEditorScreen(day: day, onChanged: changes.add),
      ),
    ));
    await tester.pumpAndSettle();
    return changes;
  }

  testWidgets('a rest-day toggle can be undone without losing exercises', (tester) async {
    final day = repo.active.days.first;
    final changes = await pumpDay(tester, day);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(changes.last.isRestDay, isTrue);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(changes.last, day);
  });

  testWidgets('the same exercise twice and uneven sets survive editing', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    final pyramid = libraryExercise('Back Squat')!.toExercise().copyWith(sets: const [
      ExerciseSet(setNumber: 1, targetReps: 5, targetWeightKg: 20, isWarmup: true),
      ExerciseSet(setNumber: 2, targetReps: 12, targetWeightKg: 60),
      ExerciseSet(setNumber: 3, targetReps: 8, targetWeightKg: 80),
    ]);
    final day = WorkoutDay(
      id: 'd',
      name: 'Legs',
      dayOfWeek: 1,
      exercises: [pyramid, pyramid],
      estimatedDuration: const Duration(minutes: 60),
    );
    final changes = await pumpDay(tester, day);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Back Squat').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.commonSave));
    await tester.pumpAndSettle();
    expect(changes.last.exercises.first.sets, pyramid.sets);
  });
}
