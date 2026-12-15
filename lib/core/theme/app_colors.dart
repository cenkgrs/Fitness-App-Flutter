import 'package:flutter/material.dart';

/// GainStack color tokens: a light olive palette. Cream paper surfaces, deep
/// olive ink and a single dark-olive accent; macros and water get muted
/// earth tones so nothing shouts.
class AppColors {
  AppColors._();

  // Backgrounds & Surfaces
  static const Color background = Color(0xFFEBEBD8);
  static const Color surface1 = Color(0xFFF5F5EA);
  static const Color surface2 = Color(0xFFDEDFC8);
  static const Color surfaceBorder = Color(0xFFCBCDB2);

  // Accent & Brand
  static const Color primary = Color(0xFF455230);
  static const Color primaryDark = Color(0xFF343F23);
  static const Color primarySoft = Color(0x26637545);

  /// The palette's lighter olive and sage, for secondary marks.
  static const Color olive = Color(0xFF637545);
  static const Color sage = Color(0xFF9BA685);

  // Text
  static const Color textPrimary = Color(0xFF22271A);
  static const Color textSecondary = Color(0xFF545B45);
  static const Color textTertiary = Color(0xFF868B74);

  // Nutrition semantics — the accent plus two earthy tones, so the three
  // macros stay distinguishable without turning into a rainbow.
  static const Color protein = primary;
  static const Color carbs = Color(0xFFB8862F);
  static const Color fat = Color(0xFF4F7591);
  static const Color calories = primary;
  static const Color water = Color(0xFF3F7FA6);

  // Accents — earthy tones that sit well on the olive cream, used to tell
  // charts and muscle groups apart at a glance.
  static const Color teal = Color(0xFF2E7D6F);
  static const Color terracotta = Color(0xFFC0663F);
  static const Color amber = Color(0xFFB8862F);
  static const Color slate = Color(0xFF4F7591);
  static const Color plum = Color(0xFF8A5A83);
  static const Color rose = Color(0xFFB5657A);
  static const Color sky = Color(0xFF3F7FA6);

  // Status
  static const Color success = olive;
  static const Color warning = Color(0xFFB8862F);
  static const Color error = Color(0xFFB4412F);

  // On-color text (used on top of primary/success buttons)
  static const Color onPrimary = Color(0xFFEBEBD8);
}
