import 'package:flutter/foundation.dart';

/// Names that differ by phone. Each store rejects apps that mention the
/// other one, so texts must only ever name the platform they run on.
bool get _isApple => defaultTargetPlatform == TargetPlatform.iOS;

String get storeName => _isApple ? 'App Store' : 'Google Play';

String get healthAppName => _isApple ? 'Apple Health' : 'Health Connect';
