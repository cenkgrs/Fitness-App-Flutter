import 'package:equatable/equatable.dart';

/// A goal the user set themselves for one day ("100 squats", "no sugar").
/// One-off goals live only on their day; a [RecurringGoal] gets a row here
/// (with [recurringGoalId]) once it's ticked on a given day.
class DailyGoal extends Equatable {
  final String id;
  final String userId;
  final DateTime date;
  final String title;
  final bool done;
  final String? recurringGoalId;

  const DailyGoal({
    required this.id,
    required this.userId,
    required this.date,
    required this.title,
    this.done = false,
    this.recurringGoalId,
  });

  DailyGoal copyWith({bool? done}) => DailyGoal(
        id: id,
        userId: userId,
        date: date,
        title: title,
        done: done ?? this.done,
        recurringGoalId: recurringGoalId,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'date': date.toIso8601String(),
        'title': title,
        'done': done,
        'recurringGoalId': recurringGoalId,
      };

  factory DailyGoal.fromJson(Map<String, dynamic> json) => DailyGoal(
        id: json['id'] as String,
        userId: json['userId'] as String,
        date: DateTime.parse(json['date'] as String),
        title: json['title'] as String,
        done: json['done'] as bool? ?? false,
        recurringGoalId: json['recurringGoalId'] as String?,
      );

  @override
  List<Object?> get props => [id, userId, date, title, done, recurringGoalId];
}

/// A goal the user wants on their list every day ("10k steps", "stretch").
/// Stopping it keeps the days it was on, so history and streaks stay true.
class RecurringGoal extends Equatable {
  final String id;
  final String userId;
  final String title;
  final DateTime createdAt;
  final DateTime? archivedAt;

  const RecurringGoal({
    required this.id,
    required this.userId,
    required this.title,
    required this.createdAt,
    this.archivedAt,
  });

  /// On the list for [day]: from the day it was added until the day it was
  /// stopped (that day no longer shows it).
  bool isActiveOn(DateTime day) {
    DateTime dayOf(DateTime d) => DateTime(d.year, d.month, d.day);
    final d = dayOf(day);
    return !dayOf(createdAt).isAfter(d) && (archivedAt == null || dayOf(archivedAt!).isAfter(d));
  }

  RecurringGoal archived(DateTime at) =>
      RecurringGoal(id: id, userId: userId, title: title, createdAt: createdAt, archivedAt: at);

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'title': title,
        'createdAt': createdAt.toIso8601String(),
        'archivedAt': archivedAt?.toIso8601String(),
      };

  factory RecurringGoal.fromJson(Map<String, dynamic> json) => RecurringGoal(
        id: json['id'] as String,
        userId: json['userId'] as String,
        title: json['title'] as String,
        createdAt: DateTime.parse(json['createdAt'] as String),
        archivedAt: json['archivedAt'] == null ? null : DateTime.parse(json['archivedAt'] as String),
      );

  @override
  List<Object?> get props => [id, userId, title, createdAt, archivedAt];
}
