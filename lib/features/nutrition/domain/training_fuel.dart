import '../../../shared/models/models.dart';

enum FuelDayType { rest, training, heavy }

/// The day's macro targets after shifting carbs toward training days.
/// Protein and fat stay put; carbs (and so calories) move, and rest days
/// give back what training days take so the weekly total matches the goal.
class DayFuel {
  final FuelDayType type;

  /// Program day name (e.g. "Leg Day") when a session is planned.
  final String? workoutName;
  final int calories;
  final int proteinG;
  final int carbsG;
  final int fatG;

  /// Carbs versus the goal's flat daily target; negative on rest days.
  final int carbsDeltaG;

  const DayFuel({
    required this.type,
    required this.workoutName,
    required this.calories,
    required this.proteinG,
    required this.carbsG,
    required this.fatG,
    required this.carbsDeltaG,
  });

  int get caloriesDelta => carbsDeltaG * 4;
}

class TrainingFuel {
  const TrainingFuel._();

  static const _heavyBoost = 0.20;
  static const _trainingBoost = 0.10;
  static const _maxRestCut = 0.25;

  /// Lower-body days burn the most, so they get the bigger share.
  static bool _isHeavy(WorkoutDay day) {
    final name = day.name.toLowerCase();
    return name.contains('leg') || name.contains('lower') || name.contains('full');
  }

  static bool _isTraining(WorkoutDay day) => !day.isRestDay && day.exercises.isNotEmpty;

  static DayFuel forDate({
    required DateTime date,
    required int calorieGoal,
    required int proteinGoal,
    required int carbsGoal,
    required int fatGoal,
    WorkoutProgram? program,
    bool trainedThatDay = false,
  }) {
    final days = program?.days ?? const <WorkoutDay>[];
    final planned = days.where((d) => d.dayOfWeek == date.weekday && _isTraining(d)).firstOrNull;

    // Weekly balance: what the training days add, the rest days give back.
    final weekBoost =
        days.where(_isTraining).fold<double>(0, (s, d) => s + (_isHeavy(d) ? _heavyBoost : _trainingBoost));
    final restDays = 7 - days.where(_isTraining).length;
    final restCut = restDays <= 0 || program == null ? 0.0 : (weekBoost / restDays).clamp(0, _maxRestCut).toDouble();

    final FuelDayType type;
    final double factor;
    if (planned != null) {
      type = _isHeavy(planned) ? FuelDayType.heavy : FuelDayType.training;
      factor = _isHeavy(planned) ? _heavyBoost : _trainingBoost;
    } else if (trainedThatDay) {
      // An unplanned session still needs fuelling; the week just runs over.
      type = FuelDayType.training;
      factor = _trainingBoost;
    } else {
      type = FuelDayType.rest;
      factor = -restCut;
    }

    final delta = (carbsGoal * factor).round();
    return DayFuel(
      type: type,
      workoutName: planned?.name,
      calories: calorieGoal + delta * 4,
      proteinG: proteinGoal,
      carbsG: carbsGoal + delta,
      fatG: fatGoal,
      carbsDeltaG: delta,
    );
  }
}
