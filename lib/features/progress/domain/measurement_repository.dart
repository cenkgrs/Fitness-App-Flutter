import '../../../shared/models/models.dart';

/// The set of body-measurement metric keys this feature writes/reads via
/// [ProgressMetric.metricKey]. `progress_metrics` is a generic time-series
/// table (also usable for other metrics later, e.g. exercise 1RMs) — this
/// feature only owns the 'waist'/'neck'/... keys.
///
/// In the order they're shown: down the body.
const measurementKeys = ['neck', 'shoulders', 'chest', 'biceps', 'forearm', 'waist', 'hip', 'thigh', 'calf'];

abstract class MeasurementRepository {
  Future<List<ProgressMetric>> getMeasurements(String userId);

  /// Makes [values] (cm by key) everything measured on [date]: earlier
  /// values of that date are replaced, and no values clears it.
  Future<void> saveDay(String userId, DateTime date, Map<String, double> values);
}
