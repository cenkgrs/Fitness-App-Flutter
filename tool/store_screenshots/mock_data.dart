import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:repwise/core/providers/health_providers.dart';
import 'package:repwise/core/widgets/line_chart_card.dart';
import 'package:repwise/features/auth/presentation/controllers/auth_controller.dart';
import 'package:repwise/features/checkin/presentation/checkin_providers.dart';
import 'package:repwise/features/goals/presentation/controllers/daily_goal_providers.dart';
import 'package:repwise/features/goals/presentation/controllers/goal_providers.dart';
import 'package:repwise/features/nutrition/domain/training_fuel.dart';
import 'package:repwise/features/nutrition/presentation/controllers/meal_plan_providers.dart';
import 'package:repwise/features/nutrition/presentation/controllers/nutrition_providers.dart';
import 'package:repwise/features/profile/presentation/controllers/profile_providers.dart';
import 'package:repwise/features/progress/domain/day_metrics.dart';
import 'package:repwise/features/progress/presentation/controllers/consistency_providers.dart';
import 'package:repwise/features/progress/presentation/controllers/progress_providers.dart';
import 'package:repwise/features/settings/domain/settings_repository.dart';
import 'package:repwise/features/settings/presentation/controllers/settings_controller.dart';
import 'package:repwise/features/subscription/presentation/controllers/subscription_providers.dart';
import 'package:repwise/features/workouts/presentation/controllers/workout_providers.dart';
import 'package:repwise/shared/ai/ai_consent.dart';
import 'package:repwise/shared/ai/ai_food_parser.dart';
import 'package:repwise/shared/ai/ai_providers.dart';
import 'package:repwise/shared/ai/supabase_ai_chat_service.dart';
import 'package:repwise/shared/models/models.dart';
import 'package:repwise/shared/services/consistency_service.dart';
import 'package:repwise/shared/services/health_service.dart';

/// One made-up athlete, shared by every store screenshot so the numbers
/// agree from screen to screen. Weights are round in pounds (US store).
double lb(double v) => v * 0.45359237;

final _now = DateTime.now();
final today = DateTime(_now.year, _now.month, _now.day);
DateTime daysAgo(int n) => DateTime(today.year, today.month, today.day - n);

const _profile = UserProfile(
  userId: 'u',
  name: 'Alex',
  age: 29,
  heightCm: 180,
  weightKg: 84,
  gender: Gender.male,
  fitnessLevel: FitnessLevel.intermediate,
  primaryGoal: PrimaryGoal.buildMuscle,
  targetWeightKg: 81,
  workoutDaysPerWeek: 4,
  workoutDurationMinutes: 60,
  workoutLocation: WorkoutLocation.gym,
  availableEquipment: [],
  activityLevel: ActivityLevel.moderatelyActive,
  nutritionPreference: NutritionPreference.standard,
);

Exercise _ex(String id, String name, MuscleGroup group, int sets, int reps, double pounds) => Exercise(
      id: id,
      name: name,
      muscleGroup: group,
      equipment: const [Equipment.barbell],
      instructions: '',
      restDuration: const Duration(seconds: 90),
      sets: [
        for (var i = 1; i <= sets; i++) ExerciseSet(setNumber: i, targetReps: reps, targetWeightKg: lb(pounds)),
      ],
    );

final workoutDay = WorkoutDay(
  id: 'full-a',
  name: 'Full Body A',
  dayOfWeek: today.weekday,
  estimatedDuration: const Duration(minutes: 55),
  exercises: [
    _ex('squat', 'Back Squat', MuscleGroup.legs, 4, 6, 225),
    _ex('bench', 'Bench Press (Barbell)', MuscleGroup.chest, 4, 8, 165),
    _ex('row', 'Barbell Row', MuscleGroup.back, 3, 8, 145),
    _ex('ohp', 'Overhead Press', MuscleGroup.shoulders, 3, 10, 95),
    _ex('tri', 'Triceps Pushdown', MuscleGroup.triceps, 3, 12, 60),
    _ex('curl', 'Bicep Curl', MuscleGroup.biceps, 3, 12, 30),
  ],
);

final _program = WorkoutProgram(
  id: 'p',
  userId: 'u',
  name: 'Full Body Program',
  days: [
    workoutDay,
    for (final weekday in const [1, 2, 4, 6])
      if (weekday != today.weekday)
        WorkoutDay(
          id: 'day-$weekday',
          name: 'Full Body B',
          dayOfWeek: weekday,
          estimatedDuration: workoutDay.estimatedDuration,
          exercises: workoutDay.exercises,
        ),
  ],
  createdAt: daysAgo(60),
  source: ProgramSource.ai,
  isActive: true,
);

PlannedMeal _planned(String id, MealType type, String name, List<MealEntry> items) =>
    PlannedMeal(id: id, type: type, name: name, items: items);

final _planMeals = [
  _planned('pb', MealType.breakfast, 'Banana oatmeal with yogurt', const [
    MealEntry(id: '1', name: 'Oats', quantityGrams: 80, calories: 303, proteinG: 11, carbsG: 54, fatG: 5),
    MealEntry(id: '2', name: 'Banana', quantityGrams: 120, calories: 107, proteinG: 1, carbsG: 27, fatG: 0),
    MealEntry(id: '3', name: 'Greek yogurt', quantityGrams: 200, calories: 146, proteinG: 20, carbsG: 8, fatG: 4),
  ]),
  _planned('pl', MealType.lunch, 'Chicken burrito bowl', const [
    MealEntry(id: '4', name: 'Chicken breast', quantityGrams: 180, calories: 297, proteinG: 56, carbsG: 0, fatG: 6),
    MealEntry(id: '5', name: 'Cooked rice', quantityGrams: 250, calories: 325, proteinG: 7, carbsG: 70, fatG: 1),
    MealEntry(id: '6', name: 'Black beans', quantityGrams: 100, calories: 132, proteinG: 9, carbsG: 24, fatG: 1),
  ]),
  _planned('ps', MealType.snack, 'Protein shake and almonds', const [
    MealEntry(id: '7', name: 'Protein shake', quantityGrams: 350, calories: 160, proteinG: 30, carbsG: 6, fatG: 2),
    MealEntry(id: '8', name: 'Almonds', quantityGrams: 30, calories: 174, proteinG: 6, carbsG: 6, fatG: 15),
  ]),
  _planned('pd', MealType.dinner, 'Salmon, potatoes and broccoli', const [
    MealEntry(id: '9', name: 'Salmon', quantityGrams: 170, calories: 350, proteinG: 37, carbsG: 0, fatG: 22),
    MealEntry(id: '10', name: 'Potatoes', quantityGrams: 350, calories: 270, proteinG: 7, carbsG: 61, fatG: 0),
    MealEntry(id: '11', name: 'Broccoli', quantityGrams: 150, calories: 52, proteinG: 4, carbsG: 11, fatG: 1),
  ]),
];

final mealPlan = MealPlan(
  id: 'mp',
  userId: 'u',
  name: 'Lean strength week',
  source: ProgramSource.ai,
  isActive: true,
  activatedAt: daysAgo(40),
  createdAt: daysAgo(40),
  days: [for (var d = 1; d <= 7; d++) MealPlanDay(dayOfWeek: d, meals: _planMeals)],
);

Map<DateTime, MealPlanLog> _planMonth(DateTime month) => {
      for (var i = 0; i < 40; i++)
        if (daysAgo(i) case final d when d.year == month.year && d.month == month.month)
          d: MealPlanLog(
            date: d,
            planned: _planMeals,
            eaten: {
              for (final m in _planMeals.take(i == 0 ? 2 : const [4, 4, 3, 4, 2, 4, 3][i % 7])) m.id
            },
          ),
    };

/// Three workouts a week besides today's weekday, two exercises cut or
/// swapped now and then so adherence looks lived-in.
final _recent = [
  for (var i = 1; i <= 55; i++)
    if (const {1, 2, 4, 6}.contains(daysAgo(i).weekday) && i != 9 && i != 24)
      WorkoutSession(
        id: 'r$i',
        userId: 'u',
        workoutDayId: workoutDay.id,
        workoutDayName: workoutDay.name,
        status: WorkoutSessionStatus.completed,
        startedAt: daysAgo(i).add(const Duration(hours: 18)),
        completedAt: daysAgo(i).add(Duration(hours: 18, minutes: 52 + i % 9)),
        planned: [
          for (final e in workoutDay.exercises)
            PlannedExercise(id: e.id, name: e.name, muscleGroup: e.muscleGroup, sets: e.sets.length),
        ],
        personalRecordSetIds: i % 5 == 0 || i == 2 ? ['$i-bench-4'] : const [],
        sets: [
          for (final e in workoutDay.exercises)
            if (!(i == 2 && e.id == 'curl'))
              for (final s in e.sets)
                if (!(i == 2 && e.id == 'ohp' && s.setNumber == 3))
                  WorkoutSet(
                    id: '$i-${e.id}-${s.setNumber}',
                    exerciseId: i == 2 && e.id == 'row' ? 'dumbbell-row' : e.id,
                    exerciseName: i == 2 && e.id == 'row' ? 'Dumbbell Row' : e.name,
                    muscleGroup: e.muscleGroup,
                    setNumber: s.setNumber,
                    targetWeightKg: s.targetWeightKg,
                    targetReps: s.targetReps,
                    actualWeightKg: s.targetWeightKg - lb(5.0 * ((i + 6) ~/ 7)),
                    actualReps: s.targetReps,
                    isCompleted: true,
                  ),
        ],
      ),
];

/// Earlier sessions, every target hit, so today's weights step up by 5 lb.
final _sessions = [
  for (var week = 1; week <= 4; week++)
    WorkoutSession(
      id: 's$week',
      userId: 'u',
      workoutDayId: workoutDay.id,
      workoutDayName: workoutDay.name,
      status: WorkoutSessionStatus.completed,
      startedAt: daysAgo(week * 7),
      completedAt: daysAgo(week * 7).add(const Duration(minutes: 54)),
      sets: [
        for (final e in workoutDay.exercises)
          for (final s in e.sets)
            WorkoutSet(
              id: '$week-${e.id}-${s.setNumber}',
              exerciseId: e.id,
              exerciseName: e.name,
              muscleGroup: e.muscleGroup,
              setNumber: s.setNumber,
              targetWeightKg: s.targetWeightKg - lb(5.0 * week),
              targetReps: s.targetReps,
              actualWeightKg: s.targetWeightKg - lb(5.0 * week),
              actualReps: s.targetReps,
              isCompleted: true,
            ),
      ],
    ),
];

Meal _meal(MealType type, List<MealEntry> entries) =>
    Meal(id: type.name, userId: 'u', date: today, type: type, entries: entries);

final _nutrition = DailyNutrition(
  date: today,
  calorieGoal: 2580,
  proteinGoal: 165,
  carbsGoal: 300,
  fatGoal: 80,
  meals: [
    _meal(MealType.breakfast, const [
      MealEntry(
          id: 'b1', name: 'Oatmeal with banana', quantityGrams: 320, calories: 390, proteinG: 13, carbsG: 68, fatG: 8),
      MealEntry(id: 'b2', name: 'Greek yogurt', quantityGrams: 200, calories: 146, proteinG: 20, carbsG: 8, fatG: 4),
    ]),
    _meal(MealType.lunch, const [
      MealEntry(
          id: 'l1',
          name: 'Chicken burrito bowl',
          quantityGrams: 450,
          calories: 684,
          proteinG: 48,
          carbsG: 76,
          fatG: 21),
      MealEntry(id: 'l2', name: 'Apple', quantityGrams: 180, calories: 94, proteinG: 0, carbsG: 25, fatG: 0),
    ]),
    _meal(MealType.snack, const [
      MealEntry(id: 's1', name: 'Protein shake', quantityGrams: 350, calories: 160, proteinG: 30, carbsG: 6, fatG: 2),
    ]),
  ],
);

/// What the AI returns for the photographed dinner.
const photoEntries = [
  MealEntry(id: 'p1', name: 'Grilled salmon', quantityGrams: 170, calories: 350, proteinG: 37, carbsG: 0, fatG: 22),
  MealEntry(id: 'p2', name: 'White rice', quantityGrams: 180, calories: 234, proteinG: 5, carbsG: 51, fatG: 1),
  MealEntry(id: 'p3', name: 'Steamed broccoli', quantityGrams: 120, calories: 42, proteinG: 3, carbsG: 9, fatG: 0),
  MealEntry(id: 'p4', name: 'Avocado', quantityGrams: 60, calories: 96, proteinG: 1, carbsG: 5, fatG: 9),
];

final weightPoints = [
  for (final (i, pounds)
      in const [194.6, 193.8, 194.0, 192.7, 191.5, 191.9, 190.6, 189.4, 188.8, 187.9, 187.1, 186.2].indexed)
    ChartPoint(daysAgo((11 - i) * 7), lb(pounds)),
];

const _fuel = DayFuel(
  type: FuelDayType.heavy,
  workoutName: 'Full Body A',
  calories: 2580,
  proteinG: 165,
  carbsG: 300,
  fatG: 80,
  carbsDeltaG: 45,
);

List<DayMetrics> _history(int n) {
  const steps = [9120, 7480, 10350, 8240, 11020, 8790, 8420];
  const burned = [468.0, 392.0, 541.0, 415.0, 566.0, 447.0, 432.0];
  const eaten = [2490.0, 2610.0, 2380.0, 2540.0, 2710.0, 2465.0, 1474.0];
  const protein = [168.0, 159.0, 171.0, 166.0, 174.0, 170.0, 111.0];
  const water = [2500, 2750, 2000, 2500, 3000, 2500, 1750];
  return [
    for (var i = 0; i < n; i++)
      DayMetrics(
        date: daysAgo(n - 1 - i),
        steps: steps[(i - n) % 7],
        activeKcal: burned[(i - n) % 7],
        eatenKcal: eaten[(i - n) % 7],
        proteinG: protein[(i - n) % 7],
        waterMl: water[(i - n) % 7],
        mealsLogged: 3,
        workedOut: i != n - 1,
      ),
  ];
}

class _Settings implements SettingsRepository {
  @override
  AppSettings getSettings() => const AppSettings(weightUnit: WeightUnit.lbs, languageCode: 'en');
  @override
  Future<void> saveSettings(AppSettings settings) async {}
}

class _Consent extends AiConsentController {
  @override
  Future<bool> build() async => true;
}

class _Parser implements AIFoodParser {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Chat implements SupabaseAiChatService {
  @override
  Future<List<ChatMessage>> getHistory(String userId) async => [
        for (final (i, (role, text)) in const [
          (ChatRole.user, 'I only slept 5 hours. Should I still squat today?'),
          (
            ChatRole.assistant,
            'You can, just go lighter. Keep your 4 sets, take about 10% off the bar and stop 2 or 3 reps short of '
                'failure. If you still feel flat after warming up, move it to tomorrow and go for a walk instead.'
          ),
          (ChatRole.user, 'What should I eat before?'),
          (
            ChatRole.assistant,
            'Easy carbs plus a little protein, 60 to 90 minutes before. Oatmeal with Greek yogurt and a banana '
                'works well. Keep fat low so it sits lighter while you train.'
          ),
          (ChatRole.user, 'And after?'),
          (
            ChatRole.assistant,
            'A normal dinner is fine, no need to rush it. Aim for 30 to 40 g of protein in that meal.'
          ),
        ].indexed)
          ChatMessage(id: '$i', role: role, content: text, createdAt: today.add(Duration(minutes: i))),
      ];
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// [history] uses the fuller training log, for the Consistency screens.
List<Override> storeOverrides({bool history = false}) => [
      authStateProvider.overrideWith((ref) => Stream.value(
            AppUser(id: 'u', displayName: 'Alex', authProvider: 'email', createdAt: daysAgo(80)),
          )),
      settingsRepositoryProvider.overrideWithValue(_Settings()),
      userProfileProvider.overrideWith((ref) async => _profile),
      activeProgramProvider.overrideWith((ref) async => _program),
      todaysWorkoutDayProvider.overrideWith((ref) async => workoutDay),
      workoutSessionsProvider.overrideWith((ref) async => history ? _recent : _sessions),
      programLibraryProvider.overrideWith((ref) async => [_program]),
      mealPlansProvider.overrideWith((ref) async => [mealPlan]),
      mealPlanMonthProvider.overrideWith((ref, month) async => _planMonth(month)),
      loggedFoodDaysProvider.overrideWith((ref, month) async => const {}),
      dayNutritionProvider.overrideWith((ref, date) async => _nutrition),
      dayWaterProvider.overrideWith((ref, date) async => 2500),
      weekFuelProvider.overrideWith((ref) async => List.filled(7, _fuel)),
      consistencyProvider.overrideWith((ref) async => WeeklyConsistency(
            completedByDay: [for (var d = 1; d <= 7; d++) d < today.weekday],
            currentStreak: 12,
            longestStreak: 18,
          )),
      checkInDueProvider.overrideWith((ref) async => false),
      activeGoalProvider.overrideWith((ref) async => Goal(
            id: 'g',
            userId: 'u',
            type: PrimaryGoal.buildMuscle,
            currentWeightKg: lb(194.6),
            targetWeightKg: lb(180),
            weeklyWorkoutTarget: 4,
            dailyCalorieTarget: 2400,
            dailyProteinTarget: 165,
            dailyCarbsTarget: 255,
            dailyFatTarget: 80,
            isManualNutrition: false,
            createdAt: daysAgo(80),
          )),
      weightEntriesProvider.overrideWith((ref) async => [
            for (final p in weightPoints) WeightEntry(id: '${p.date}', userId: 'u', weightKg: p.value, date: p.date),
          ]),
      dailyHealthStatsProvider
          .overrideWith((ref) async => const DailyHealthStats(steps: 8420, activeCaloriesBurned: 432)),
      dayFuelProvider.overrideWith((ref) async => _fuel),
      dailyNutritionProvider.overrideWith((ref) async => _nutrition),
      dailyWaterProvider.overrideWith((ref) async => 1750),
      customGoalsProvider.overrideWith((ref) async => [
            DailyGoal(id: 'a', userId: 'u', date: today, title: 'Stretch for 10 minutes', done: true),
          ]),
      recurringGoalsProvider.overrideWith((ref) async => const []),
      goalsAnsweredTodayProvider.overrideWith((ref) async => true),
      for (final n in const [7, goalHistoryDays]) dailyHistoryProvider(n).overrideWith((ref) async => _history(n)),
      subscriptionStatusProvider.overrideWith((ref) async => true),
      premiumGateEnabledProvider.overrideWithValue(false),
      freePhotosLeftProvider.overrideWith((ref) async => null),
      aiConsentProvider.overrideWith(_Consent.new),
      aiChatServiceProvider.overrideWithValue(_Chat()),
      aiFoodParserProvider.overrideWithValue(_Parser()),
    ];
