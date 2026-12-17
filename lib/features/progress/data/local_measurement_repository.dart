import 'package:uuid/uuid.dart';
import '../../../shared/models/models.dart';
import '../../../shared/services/local_storage_service.dart';
import '../domain/measurement_repository.dart';

class LocalMeasurementRepository implements MeasurementRepository {
  final LocalStorageService _storage;

  LocalMeasurementRepository(this._storage);

  @override
  Future<List<ProgressMetric>> getMeasurements(String userId) async {
    return _storage.metricsBox.values
        .map((raw) => ProgressMetric.fromJson(Map<String, dynamic>.from(raw as Map)))
        .where((m) => m.userId == userId)
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));
  }

  @override
  Future<void> saveDay(String userId, DateTime date, Map<String, double> values) async {
    final day = DateTime(date.year, date.month, date.day);
    for (final m in await getMeasurements(userId)) {
      final sameDay = DateTime(m.date.year, m.date.month, m.date.day) == day;
      if (sameDay && measurementKeys.contains(m.metricKey)) await _storage.metricsBox.delete(m.id);
    }
    for (final MapEntry(:key, :value) in values.entries) {
      final id = const Uuid().v4();
      await _storage.metricsBox.put(
        id,
        ProgressMetric(id: id, userId: userId, metricKey: key, date: day, value: value, unit: 'cm').toJson(),
      );
    }
  }
}
