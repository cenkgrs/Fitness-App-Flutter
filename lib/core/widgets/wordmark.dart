import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// The GainStack wordmark: "Gain" in cream, "Stack" in the accent, with an
/// optional plain suffix (e.g. "Premium" on the paywall).
class Wordmark extends StatelessWidget {
  final double size;
  final String? suffix;

  const Wordmark({super.key, this.size = 22, this.suffix});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontFamily: AppTypography.fontFamily,
          fontSize: size,
          fontWeight: FontWeight.w800,
          letterSpacing: -size * 0.03,
        ),
        children: [
          const TextSpan(text: 'Gain', style: TextStyle(color: AppColors.textPrimary)),
          const TextSpan(text: 'Stack', style: TextStyle(color: AppColors.primary)),
          if (suffix != null) TextSpan(text: ' $suffix', style: const TextStyle(color: AppColors.textPrimary)),
        ],
      ),
    );
  }
}
