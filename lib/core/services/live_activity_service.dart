import 'dart:io';
import 'package:flutter/services.dart';

/// The rest-timer Live Activity (Lock Screen + Dynamic Island) on iOS;
/// a no-op everywhere else. The native side lives in
/// ios/Runner/RestLiveActivityChannel.swift.
class LiveActivityService {
  static const _channel = MethodChannel('gainstack/live_activity');

  static Future<void> _call(String method, [Map<String, Object?>? args]) async {
    if (!Platform.isIOS) return;
    try {
      await _channel.invokeMethod(method, args).timeout(const Duration(seconds: 3));
    } catch (_) {
      // Live Activities are a nicety; never let them break a workout.
    }
  }

  static Map<String, Object?> _state({
    required DateTime? restEndsAt,
    required String title,
    required String subtitle,
    required int setsDone,
    required int setsTotal,
  }) =>
      {
        'restEndsAtMs': restEndsAt?.millisecondsSinceEpoch.toDouble(),
        'title': title,
        'subtitle': subtitle,
        'setsDone': setsDone,
        'setsTotal': setsTotal,
      };

  static Future<void> start({
    required String workoutName,
    required DateTime? restEndsAt,
    required String title,
    required String subtitle,
    required int setsDone,
    required int setsTotal,
  }) =>
      _call('start', {
        'workoutName': workoutName,
        ..._state(
          restEndsAt: restEndsAt,
          title: title,
          subtitle: subtitle,
          setsDone: setsDone,
          setsTotal: setsTotal,
        ),
      });

  static Future<void> update({
    required DateTime? restEndsAt,
    required String title,
    required String subtitle,
    required int setsDone,
    required int setsTotal,
  }) =>
      _call(
        'update',
        _state(restEndsAt: restEndsAt, title: title, subtitle: subtitle, setsDone: setsDone, setsTotal: setsTotal),
      );

  static Future<void> end() => _call('end');
}
