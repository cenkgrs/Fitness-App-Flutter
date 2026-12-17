import 'package:equatable/equatable.dart';
import 'enums.dart';
import 'meal.dart';
import 'workout_program.dart' show ProgramSource;

/// One meal of a plan day: what to eat and how much of it.
class PlannedMeal extends Equatable {
  final String id;
  final MealType type;

  /// Dish name ("Chicken rice bowl"); empty falls back to the food names.
  final String name;
  final List<MealEntry> items;

  const PlannedMeal({required this.id, required this.type, required this.name, required this.items});

  double get calories => items.fold(0, (s, e) => s + e.calories);
  double get proteinG => items.fold(0, (s, e) => s + e.proteinG);
  double get carbsG => items.fold(0, (s, e) => s + e.carbsG);
  double get fatG => items.fold(0, (s, e) => s + e.fatG);

  String get title => name.isNotEmpty ? name : items.map((e) => e.name).join(', ');

  PlannedMeal copyWith({String? id, MealType? type, String? name, List<MealEntry>? items}) => PlannedMeal(
        id: id ?? this.id,
        type: type ?? this.type,
        name: name ?? this.name,
        items: items ?? this.items,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'name': name,
        'items': items.map((e) => e.toJson()).toList(),
      };

  factory PlannedMeal.fromJson(Map<String, dynamic> json) => PlannedMeal(
        id: json['id'] as String,
        type: enumFromString(MealType.values, json['type'] as String?, MealType.snack),
        name: json['name'] as String? ?? '',
        items: [
          for (final e in json['items'] as List<dynamic>? ?? const [])
            MealEntry.fromJson(Map<String, dynamic>.from(e as Map)),
        ],
      );

  @override
  List<Object?> get props => [id, type, name, items];
}

class MealPlanDay extends Equatable {
  final int dayOfWeek; // 1 = Monday .. 7 = Sunday
  final List<PlannedMeal> meals;

  const MealPlanDay({required this.dayOfWeek, required this.meals});

  double get calories => meals.fold(0, (s, m) => s + m.calories);
  double get proteinG => meals.fold(0, (s, m) => s + m.proteinG);
  double get carbsG => meals.fold(0, (s, m) => s + m.carbsG);
  double get fatG => meals.fold(0, (s, m) => s + m.fatG);

  MealPlanDay copyWith({List<PlannedMeal>? meals}) => MealPlanDay(dayOfWeek: dayOfWeek, meals: meals ?? this.meals);

  Map<String, dynamic> toJson() => {'dayOfWeek': dayOfWeek, 'meals': meals.map((m) => m.toJson()).toList()};

  factory MealPlanDay.fromJson(Map<String, dynamic> json) => MealPlanDay(
        dayOfWeek: json['dayOfWeek'] as int,
        meals: [
          for (final m in json['meals'] as List<dynamic>? ?? const [])
            PlannedMeal.fromJson(Map<String, dynamic>.from(m as Map)),
        ],
      );

  @override
  List<Object?> get props => [dayOfWeek, meals];
}

/// A weekly meal plan. Users keep a library of them; one at a time
/// [isActive] and shows on the nutrition tab.
class MealPlan extends Equatable {
  final String id;
  final String userId;
  final String name;

  /// Always Monday to Sunday.
  final List<MealPlanDay> days;
  final ProgramSource source;
  final bool isActive;

  /// When it became the active plan; days before that aren't judged by it.
  final DateTime? activatedAt;
  final DateTime createdAt;

  const MealPlan({
    required this.id,
    required this.userId,
    required this.name,
    required this.days,
    required this.source,
    required this.createdAt,
    this.isActive = false,
    this.activatedAt,
  });

  MealPlanDay dayFor(DateTime date) => days.firstWhere(
        (d) => d.dayOfWeek == date.weekday,
        orElse: () => MealPlanDay(dayOfWeek: date.weekday, meals: const []),
      );

  bool get isEmpty => days.every((d) => d.meals.isEmpty);

  /// Mean calories of the days that have meals.
  double get averageCalories {
    final filled = days.where((d) => d.meals.isNotEmpty);
    return filled.isEmpty ? 0 : filled.fold(0.0, (s, d) => s + d.calories) / filled.length;
  }

  MealPlan copyWith({
    String? id,
    String? name,
    List<MealPlanDay>? days,
    ProgramSource? source,
    bool? isActive,
    DateTime? activatedAt,
    DateTime? createdAt,
  }) =>
      MealPlan(
        id: id ?? this.id,
        userId: userId,
        name: name ?? this.name,
        days: days ?? this.days,
        source: source ?? this.source,
        isActive: isActive ?? this.isActive,
        activatedAt: activatedAt ?? this.activatedAt,
        createdAt: createdAt ?? this.createdAt,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'name': name,
        'days': days.map((d) => d.toJson()).toList(),
        'source': source.name,
        'isActive': isActive,
        'activatedAt': activatedAt?.toIso8601String(),
        'createdAt': createdAt.toIso8601String(),
      };

  factory MealPlan.fromJson(Map<String, dynamic> json) => MealPlan(
        id: json['id'] as String,
        userId: json['userId'] as String,
        name: json['name'] as String,
        days: mealPlanDaysFromJson(json['days']),
        source: enumFromString(ProgramSource.values, json['source'] as String?, ProgramSource.custom),
        isActive: json['isActive'] as bool? ?? false,
        activatedAt: json['activatedAt'] == null ? null : DateTime.parse(json['activatedAt'] as String),
        createdAt: DateTime.parse(json['createdAt'] as String),
      );

  @override
  List<Object?> get props => [id, userId, name, days, source, isActive, activatedAt, createdAt];
}

/// Plan days Monday to Sunday, with empty ones where [json] has a gap.
List<MealPlanDay> mealPlanDaysFromJson(Object? json) => fullMealWeek([
      for (final d in json as List<dynamic>? ?? const []) MealPlanDay.fromJson(Map<String, dynamic>.from(d as Map)),
    ]);

List<MealPlanDay> fullMealWeek(List<MealPlanDay> days) => [
      for (var weekday = 1; weekday <= 7; weekday++)
        days.firstWhere(
          (d) => d.dayOfWeek == weekday,
          orElse: () => MealPlanDay(dayOfWeek: weekday, meals: const []),
        ),
    ];

/// What was planned on one date and which of it was eaten.
class MealPlanLog extends Equatable {
  final DateTime date;
  final List<PlannedMeal> planned;

  /// Ids of the planned meals ticked off.
  final Set<String> eaten;

  const MealPlanLog({required this.date, required this.planned, this.eaten = const {}});

  int get total => planned.length;
  int get done => planned.where((m) => eaten.contains(m.id)).length;
  double get progress => total == 0 ? 0 : done / total;

  MealPlanLog copyWith({Set<String>? eaten}) => MealPlanLog(date: date, planned: planned, eaten: eaten ?? this.eaten);

  Map<String, dynamic> toJson() => {
        'date': date.toIso8601String(),
        'planned': planned.map((m) => m.toJson()).toList(),
        'eaten': eaten.toList(),
      };

  factory MealPlanLog.fromJson(Map<String, dynamic> json) => MealPlanLog(
        date: DateTime.parse(json['date'] as String),
        planned: [
          for (final m in json['planned'] as List<dynamic>? ?? const [])
            PlannedMeal.fromJson(Map<String, dynamic>.from(m as Map)),
        ],
        eaten: {...(json['eaten'] as List<dynamic>? ?? const []).cast<String>()},
      );

  @override
  List<Object?> get props => [date, planned, eaten];
}
