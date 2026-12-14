import 'package:equatable/equatable.dart';

/// A goal the user set themselves for one day ("100 squats", "no sugar").
/// Each day gets its own rows; yesterday's become suggestions for today.
class DailyGoal extends Equatable {
  final String id;
  final String userId;
  final DateTime date;
  final String title;
  final bool done;

  const DailyGoal({
    required this.id,
    required this.userId,
    required this.date,
    required this.title,
    this.done = false,
  });

  DailyGoal copyWith({bool? done}) => DailyGoal(id: id, userId: userId, date: date, title: title, done: done ?? this.done);

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'date': date.toIso8601String(),
        'title': title,
        'done': done,
      };

  factory DailyGoal.fromJson(Map<String, dynamic> json) => DailyGoal(
        id: json['id'] as String,
        userId: json['userId'] as String,
        date: DateTime.parse(json['date'] as String),
        title: json['title'] as String,
        done: json['done'] as bool? ?? false,
      );

  @override
  List<Object?> get props => [id, userId, date, title, done];
}
