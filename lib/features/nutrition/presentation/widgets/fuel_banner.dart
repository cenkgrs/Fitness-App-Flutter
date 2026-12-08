import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/models/models.dart';
import '../../../workouts/presentation/controllers/workout_providers.dart';
import '../../../workouts/presentation/workout_names.dart';
import '../../domain/training_fuel.dart';
import '../controllers/nutrition_providers.dart';

/// Ties the day's nutrition to training: right after a workout it nudges
/// toward the protein still missing; otherwise it explains why today's
/// carb target moved. Renders nothing when there's nothing to say.
class FuelBanner extends ConsumerWidget {
  const FuelBanner({super.key});

  static MealType _mealForNow() {
    final h = DateTime.now().hour;
    if (h < 11) return MealType.breakfast;
    if (h < 16) return MealType.lunch;
    if (h < 21) return MealType.dinner;
    return MealType.snack;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final fuel = ref.watch(dayFuelProvider).valueOrNull;
    final nutrition = ref.watch(dailyNutritionProvider).valueOrNull;
    final sessions = ref.watch(workoutSessionsProvider).valueOrNull ?? const <WorkoutSession>[];
    if (fuel == null || nutrition == null) return const SizedBox.shrink();

    final now = DateTime.now();
    final date = nutrition.date;
    final isToday = date.year == now.year && date.month == now.month && date.day == now.day;
    final trainedToday = isToday &&
        sessions.any((s) =>
            s.isCompleted &&
            s.startedAt.year == now.year &&
            s.startedAt.month == now.month &&
            s.startedAt.day == now.day);

    if (trainedToday) {
      final missing = (nutrition.proteinGoal - nutrition.consumedProteinG).round();
      return _Banner(
        icon: AppIcons.barbellFill,
        title: l10n.fuelPostWorkoutTitle,
        body: missing > 0 ? l10n.fuelPostWorkoutProtein(missing) : l10n.fuelPostWorkoutDone,
        action: missing > 0 ? l10n.fuelAddMeal : null,
        onAction: () => context.push('/nutrition/log/${_mealForNow().name}'),
      );
    }

    if (fuel.carbsDeltaG == 0) return const SizedBox.shrink();
    final carbs = fuel.carbsDeltaG.abs();
    final kcal = fuel.caloriesDelta.abs();
    final title = switch (fuel.type) {
      FuelDayType.heavy => l10n.fuelHeavyDay(workoutDayName(l10n, fuel.workoutName ?? ''), carbs, kcal),
      FuelDayType.training => l10n.fuelTrainingDay(carbs, kcal),
      FuelDayType.rest => l10n.fuelRestDay(carbs, kcal),
    };
    return _Banner(
      icon: fuel.type == FuelDayType.rest ? AppIcons.moon : AppIcons.lightning,
      title: title,
      body: l10n.fuelExplainer,
    );
  }
}

class _Banner extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final String? action;
  final VoidCallback? onAction;

  const _Banner({required this.icon, required this.title, required this.body, this.action, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: AppCard(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: AppColors.primary),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.headingSm),
                  const SizedBox(height: 2),
                  Text(body, style: AppTypography.bodyMd),
                  if (action != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    GestureDetector(
                      onTap: onAction,
                      child: Text(
                        action!,
                        style: AppTypography.bodyMd.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
