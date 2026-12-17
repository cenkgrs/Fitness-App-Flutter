/// Converts body measurements (always stored in cm) to what the user reads:
/// inches alongside pounds, centimetres alongside kilos.
class LengthFormatter {
  final bool imperial;
  const LengthFormatter({required this.imperial});

  static const double _cmPerInch = 2.54;

  String get suffix => imperial ? 'in' : 'cm';
  double fromCm(double cm) => imperial ? cm / _cmPerInch : cm;
  double toCm(double value) => imperial ? value * _cmPerInch : value;

  /// Bare number with a decimal only when there is one: "82", "32.5".
  String number(double cm) {
    final text = fromCm(cm).toStringAsFixed(1);
    return text.endsWith('.0') ? text.substring(0, text.length - 2) : text;
  }

  String format(double cm) => '${number(cm)} $suffix';
}
