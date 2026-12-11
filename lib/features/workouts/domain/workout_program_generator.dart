import 'package:uuid/uuid.dart';
import '../../../shared/models/models.dart';
import '../data/exercise_library.dart';

/// Builds a starter [WorkoutProgram] from onboarding answers using fixed
/// day templates from the [exerciseLibrary]. The AI coach writes smarter,
/// personalised programs; this one works offline and without premium.
class WorkoutProgramGenerator {
  const WorkoutProgramGenerator();

  static const _uuid = Uuid();

  /// Training weekdays (1 = Monday) for each weekly frequency, spread so
  /// that rest days fall between sessions where possible.
  static const _schedule = {
    1: [1],
    2: [1, 4],
    3: [1, 3, 5],
    4: [1, 2, 4, 5],
    5: [1, 2, 3, 5, 6],
    6: [1, 2, 3, 4, 5, 6],
    7: [1, 2, 3, 4, 5, 6, 7],
  };

  WorkoutProgram generate(UserProfile profile) {
    final split = _splitForDays(profile.workoutDaysPerWeek);
    final weekdays = _schedule[split.length.clamp(1, 7)]!;
    final days = <WorkoutDay>[
      for (var i = 0; i < split.length; i++) _buildTrainingDay(weekdays[i], split[i], profile),
    ];
    return WorkoutProgram(
      id: _uuid.v4(),
      userId: profile.userId,
      name: profile.workoutDaysPerWeek <= 3 ? 'Full Body Program' : 'Upper/Lower Split',
      days: completeWeek(days, restDayId: (_) => _uuid.v4()),
      createdAt: DateTime.now(),
      source: ProgramSource.starter,
    );
  }

  List<String> _splitForDays(int days) {
    switch (days) {
      case <= 2:
        return ['Full Body A', 'Full Body B'];
      case 3:
        return ['Full Body A', 'Full Body B', 'Full Body C'];
      case 4:
        return ['Upper Body Power', 'Lower Body Focus', 'Upper Body Hypertrophy', 'Lower Body'];
      case 5:
        return ['Push Day', 'Pull Day', 'Legs & Core', 'Upper Body', 'Lower Body'];
      default:
        return ['Push Day', 'Pull Day', 'Legs & Core', 'Upper Body', 'Lower Body', 'Full Body'];
    }
  }

  WorkoutDay _buildTrainingDay(int dayOfWeek, String name, UserProfile profile) => WorkoutDay(
        id: _uuid.v4(),
        name: name,
        dayOfWeek: dayOfWeek,
        exercises: _exercisesFor(name, profile),
        estimatedDuration: Duration(minutes: profile.workoutDurationMinutes),
      );

  /// Day templates in priority order (compounds first); the session length
  /// decides how many are kept. Second value is a starting weight in kg.
  static const Map<String, List<(String, double)>> _templates = {
    'push': [
      ('Bench Press (Barbell)', 60),
      ('Overhead Press', 35),
      ('Incline Dumbbell Press', 22),
      ('Lateral Raise', 8),
      ('Cable Crossover', 12),
      ('Triceps Pushdown', 25),
      ('Overhead Triceps Extension', 14),
      ('Chest Dip', 0),
    ],
    'pull': [
      ('Deadlift', 80),
      ('Pull-Up', 0),
      ('Barbell Row', 50),
      ('Lat Pulldown', 50),
      ('Seated Cable Row', 45),
      ('Face Pull', 15),
      ('Bicep Curl', 12),
      ('Hammer Curl', 12),
    ],
    'upper': [
      ('Bench Press (Barbell)', 60),
      ('Barbell Row', 50),
      ('Overhead Press', 35),
      ('Lat Pulldown', 50),
      ('Incline Dumbbell Press', 22),
      ('Lateral Raise', 8),
      ('Bicep Curl', 12),
      ('Triceps Pushdown', 25),
    ],
    'lower': [
      ('Back Squat', 70),
      ('Romanian Deadlift', 55),
      ('Leg Press', 100),
      ('Walking Lunge', 16),
      ('Lying Leg Curl', 30),
      ('Leg Extension', 35),
      ('Standing Calf Raise', 40),
      ('Plank', 0),
    ],
    'fullA': [
      ('Back Squat', 60),
      ('Bench Press (Barbell)', 50),
      ('Barbell Row', 45),
      ('Overhead Press', 30),
      ('Romanian Deadlift', 50),
      ('Bicep Curl', 10),
      ('Triceps Pushdown', 20),
      ('Plank', 0),
    ],
    'fullB': [
      ('Deadlift', 70),
      ('Incline Dumbbell Press', 20),
      ('Lat Pulldown', 45),
      ('Goblet Squat', 20),
      ('Dumbbell Shoulder Press', 14),
      ('Seated Cable Row', 40),
      ('Hammer Curl', 10),
      ('Hanging Leg Raise', 0),
    ],
    'fullC': [
      ('Front Squat', 50),
      ('Dumbbell Bench Press', 22),
      ('Pull-Up', 0),
      ('Hip Thrust', 60),
      ('Arnold Press', 12),
      ('Dumbbell Row', 22),
      ('Overhead Triceps Extension', 12),
      ('Cable Crunch', 25),
    ],
  };

  static String _templateFor(String dayName) => switch (dayName) {
        'Push Day' => 'push',
        'Pull Day' => 'pull',
        'Upper Body' || 'Upper Body Power' || 'Upper Body Hypertrophy' => 'upper',
        'Legs & Core' || 'Lower Body' || 'Lower Body Focus' => 'lower',
        'Full Body B' => 'fullB',
        'Full Body C' => 'fullC',
        _ => 'fullA',
      };

  List<Exercise> _exercisesFor(String dayName, UserProfile profile) {
    final sets = profile.fitnessLevel == FitnessLevel.advanced ? 4 : 3;
    final reps = switch (profile.primaryGoal) {
      PrimaryGoal.buildMuscle || PrimaryGoal.gainWeight => 8,
      PrimaryGoal.loseFat || PrimaryGoal.loseWeight => 12,
      PrimaryGoal.maintainFitness => 10,
    };
    final count = exercisesForDuration(profile.workoutDurationMinutes);
    return [
      for (final (name, kg) in _templates[_templateFor(dayName)]!.take(count))
        libraryExercise(name)!.toExercise(sets: sets, reps: reps, weightKg: kg),
    ];
  }
}
