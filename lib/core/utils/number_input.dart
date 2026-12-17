import 'package:flutter/services.dart';

/// Reads a number the user typed. Many countries' keypads only offer a
/// comma for decimals, which [double.tryParse] rejects.
double? parseDecimal(String text) => double.tryParse(text.trim().replaceAll(',', '.'));

/// Lets digits and one decimal separator through.
final decimalInputFormatter = TextInputFormatter.withFunction(
  (old, value) => RegExp(r'^\d*[.,]?\d*$').hasMatch(value.text) ? value : old,
);
