import '../../../shared/models/models.dart';
import 'measurement_repository.dart';
import 'training_adherence.dart' show dayOnly;

/// How a measurement moved since the reading before it.
class MeasurementChange {
  final double cm;
  final DateTime since;
  const MeasurementChange(this.cm, this.since);
}

/// What was measured on one date.
class MeasurementDay {
  final DateTime date;

  /// Values in cm by key, in [measurementKeys] order.
  final Map<String, double> values;

  /// Change from each key's previous reading; none for a first reading.
  final Map<String, MeasurementChange> changes;

  const MeasurementDay({required this.date, required this.values, required this.changes});
}

/// [metrics] grouped by date, newest first. A key measured twice on a date
/// keeps the last value given.
List<MeasurementDay> measurementHistory(List<ProgressMetric> metrics) {
  final byDay = <DateTime, Map<String, double>>{};
  for (final m in metrics) {
    (byDay[dayOnly(m.date)] ??= {})[m.metricKey] = m.value;
  }
  final last = <String, (double, DateTime)>{};
  final days = <MeasurementDay>[];
  for (final date in byDay.keys.toList()..sort()) {
    final raw = byDay[date]!;
    final values = {
      for (final key in measurementKeys)
        if (raw[key] case final value?) key: value,
    };
    if (values.isEmpty) continue;
    days.add(MeasurementDay(
      date: date,
      values: values,
      changes: {
        for (final MapEntry(:key, :value) in values.entries)
          if (last[key] case (final before, final since)) key: MeasurementChange(value - before, since),
      },
    ));
    for (final MapEntry(:key, :value) in values.entries) {
      last[key] = (value, date);
    }
  }
  return days.reversed.toList();
}
