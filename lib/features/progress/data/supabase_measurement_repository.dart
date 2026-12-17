import 'package:supabase_flutter/supabase_flutter.dart' as sb;
import '../../../shared/models/models.dart';
import '../domain/measurement_repository.dart';

class SupabaseMeasurementRepository implements MeasurementRepository {
  final sb.SupabaseClient _client;

  SupabaseMeasurementRepository(this._client);

  ProgressMetric _fromRow(Map<String, dynamic> row) => ProgressMetric(
        id: row['id'] as String,
        userId: row['user_id'] as String,
        metricKey: row['metric_key'] as String,
        date: DateTime.parse(row['date'] as String),
        value: (row['value'] as num).toDouble(),
        unit: row['unit'] as String,
      );

  @override
  Future<List<ProgressMetric>> getMeasurements(String userId) async {
    final rows = await _client
        .from('progress_metrics')
        .select()
        .eq('user_id', userId)
        .inFilter('metric_key', measurementKeys)
        .order('date');
    return (rows as List).cast<Map<String, dynamic>>().map(_fromRow).toList();
  }

  static String _dateOnly(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  @override
  Future<void> saveDay(String userId, DateTime date, Map<String, double> values) async {
    final day = _dateOnly(date);
    final old = await _client
        .from('progress_metrics')
        .select('id')
        .eq('user_id', userId)
        .eq('date', day)
        .inFilter('metric_key', measurementKeys);
    // New values go in before the old ones come out, so a dropped
    // connection in between never loses a measurement.
    if (values.isNotEmpty) {
      await _client.from('progress_metrics').insert([
        for (final MapEntry(:key, :value) in values.entries)
          {'user_id': userId, 'metric_key': key, 'date': day, 'value': value, 'unit': 'cm'},
      ]);
    }
    final oldIds = [for (final row in old as List) (row as Map)['id'] as String];
    if (oldIds.isNotEmpty) await _client.from('progress_metrics').delete().inFilter('id', oldIds);
  }
}
