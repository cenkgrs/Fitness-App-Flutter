import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/models/models.dart';

String mealTypeLabel(AppLocalizations l10n, MealType type) => switch (type) {
      MealType.breakfast => l10n.mealTypeBreakfast,
      MealType.lunch => l10n.mealTypeLunch,
      MealType.dinner => l10n.mealTypeDinner,
      MealType.snack => l10n.mealTypeSnack,
    };

/// Accent per meal, to tell them apart at a glance in a plan.
Color mealTypeColor(MealType type) => switch (type) {
      MealType.breakfast => AppColors.amber,
      MealType.lunch => AppColors.teal,
      MealType.dinner => AppColors.terracotta,
      MealType.snack => AppColors.plum,
    };
