import 'package:equatable/equatable.dart';
import 'enums.dart';
import 'exercise.dart';

/// A single day within a [WorkoutProgram] — either a training day (with
/// exercises) or a rest/recovery day (empty [exercises]).
class WorkoutDay extends Equatable {
  final String id;
  final String name; // e.g. "Push Day", "Rest & Recovery"
  final int dayOfWeek; // 1 = Monday .. 7 = Sunday
  final List<Exercise> exercises;
  final bool isRestDay;
  final Duration estimatedDuration;

  const WorkoutDay({
    required this.id,
    required this.name,
    required this.dayOfWeek,
    required this.exercises,
    this.isRestDay = false,
    required this.estimatedDuration,
  });

  WorkoutDay copyWith({
    String? name,
    List<Exercise>? exercises,
    bool? isRestDay,
    Duration? estimatedDuration,
  }) =>
      WorkoutDay(
        id: id,
        name: name ?? this.name,
        dayOfWeek: dayOfWeek,
        exercises: exercises ?? this.exercises,
        isRestDay: isRestDay ?? this.isRestDay,
        estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      );

  /// The same day under a new id, for copying it into another program
  /// (session history is keyed on day ids, so copies mustn't share them).
  WorkoutDay copyWithId(String newId) => WorkoutDay(
        id: newId,
        name: name,
        dayOfWeek: dayOfWeek,
        exercises: exercises,
        isRestDay: isRestDay,
        estimatedDuration: estimatedDuration,
      );

  int get totalSets => exercises.fold(0, (sum, e) => sum + e.sets.length);

  double get estimatedVolumeKg =>
      exercises.fold(0.0, (sum, e) => sum + e.sets.fold(0.0, (s, set) => s + set.targetWeightKg * set.targetReps));

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'dayOfWeek': dayOfWeek,
        'exercises': exercises.map((e) => e.toJson()).toList(),
        'isRestDay': isRestDay,
        'estimatedDurationMinutes': estimatedDuration.inMinutes,
      };

  factory WorkoutDay.fromJson(Map<String, dynamic> json) => WorkoutDay(
        id: json['id'] as String,
        name: json['name'] as String,
        dayOfWeek: json['dayOfWeek'] as int,
        exercises: (json['exercises'] as List<dynamic>? ?? [])
            .map((e) => Exercise.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList(),
        isRestDay: json['isRestDay'] as bool? ?? false,
        estimatedDuration: Duration(minutes: json['estimatedDurationMinutes'] as int? ?? 45),
      );

  @override
  List<Object?> get props => [id, name, dayOfWeek, exercises, isRestDay, estimatedDuration];
}

/// Seven days, Monday first: the given days sorted by weekday (first one
/// wins if a weekday repeats) and any missing weekday filled with a rest
/// day. The workouts tab and the editor both assume this shape.
List<WorkoutDay> completeWeek(List<WorkoutDay> days, {required String Function(int dayOfWeek) restDayId}) {
  final byWeekday = <int, WorkoutDay>{};
  for (final d in days) {
    if (d.dayOfWeek >= 1 && d.dayOfWeek <= 7) byWeekday.putIfAbsent(d.dayOfWeek, () => d);
  }
  return [
    for (var w = 1; w <= 7; w++)
      byWeekday[w] ??
          WorkoutDay(
            id: restDayId(w),
            name: 'Rest & Recovery',
            dayOfWeek: w,
            exercises: const [],
            isRestDay: true,
            estimatedDuration: Duration.zero,
          ),
  ];
}

/// Where a program came from: the rule-based starter built at onboarding,
/// the AI coach, or the user's own hands (new or edited).
enum ProgramSource { starter, ai, custom }

/// Id of a free workout: exercises picked on the spot, no program day.
const freeWorkoutDayId = 'free';

/// A weekly training program: Program -> Day -> Exercise -> Set. Users keep
/// a library of them; exactly one is [isActive] and drives the workouts tab.
class WorkoutProgram extends Equatable {
  final String id;
  final String userId;
  final String name; // e.g. "Upper/Lower Split"
  final List<WorkoutDay> days;
  final DateTime createdAt;
  final ProgramSource source;
  final bool isActive;

  const WorkoutProgram({
    required this.id,
    required this.userId,
    required this.name,
    required this.days,
    required this.createdAt,
    this.source = ProgramSource.starter,
    this.isActive = false,
  });

  WorkoutProgram copyWith({
    String? id,
    String? name,
    List<WorkoutDay>? days,
    DateTime? createdAt,
    ProgramSource? source,
    bool? isActive,
  }) =>
      WorkoutProgram(
        id: id ?? this.id,
        userId: userId,
        name: name ?? this.name,
        days: days ?? this.days,
        createdAt: createdAt ?? this.createdAt,
        source: source ?? this.source,
        isActive: isActive ?? this.isActive,
      );

  int get trainingDayCount => days.where((d) => !d.isRestDay).length;

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'name': name,
        'days': days.map((d) => d.toJson()).toList(),
        'createdAt': createdAt.toIso8601String(),
        'source': source.name,
        'isActive': isActive,
      };

  factory WorkoutProgram.fromJson(Map<String, dynamic> json) => WorkoutProgram(
        id: json['id'] as String,
        userId: json['userId'] as String,
        name: json['name'] as String,
        days: (json['days'] as List<dynamic>? ?? [])
            .map((d) => WorkoutDay.fromJson(Map<String, dynamic>.from(d as Map)))
            .toList(),
        createdAt: DateTime.parse(json['createdAt'] as String),
        source: enumFromString(ProgramSource.values, json['source'] as String?, ProgramSource.starter),
        isActive: json['isActive'] as bool? ?? false,
      );

  @override
  List<Object?> get props => [id, userId, name, days, createdAt, source, isActive];
}
