import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/ai/ai_consent.dart';
import '../../subscription/presentation/controllers/subscription_gate.dart';
import 'controllers/workout_providers.dart';
import 'workout_names.dart';

/// Asks before the AI coach builds a new program (it becomes the active one;
/// the current one is kept in the library), then runs it behind a blocking
/// progress dialog.
Future<void> createProgramWithAi(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context)!;
  if (!await requirePremium(context, ref)) return;
  if (!context.mounted || !await ensureAiConsent(context, ref)) return;
  if (!context.mounted) return;

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.programsAiConfirmTitle),
      content: Text(l10n.programsAiConfirmBody),
      actions: [
        TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(l10n.commonCancel)),
        TextButton(onPressed: () => Navigator.pop(dialogContext, true), child: Text(l10n.programsAiConfirmAction)),
      ],
    ),
  );
  if (confirmed != true || !context.mounted) return;

  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => PopScope(
      canPop: false,
      child: AlertDialog(
        content: Row(
          children: [
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2.5, color: AppColors.primary),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(child: Text(l10n.programsAiCreating, style: AppTypography.bodyLg)),
          ],
        ),
      ),
    ),
  );
  final controller = ref.read(programLibraryControllerProvider.notifier);
  final program = await controller.createWithAi();
  if (!context.mounted) return;
  // showDialog uses the root navigator; the workouts tab has its own.
  Navigator.of(context, rootNavigator: true).pop();

  final messenger = ScaffoldMessenger.of(context);
  if (program != null) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.programsAiCreated(workoutProgramName(l10n, program.name)))));
  } else {
    final error = ref.read(programLibraryControllerProvider).error;
    messenger.showSnackBar(SnackBar(content: Text(l10n.workoutsAiUpdateFailedSnackbar('$error'))));
  }
}

/// A yes/no confirmation with a destructive (red) confirm button.
Future<bool> confirmDestructive(
  BuildContext context, {
  required String title,
  String? body,
  required String confirmLabel,
  String? cancelLabel,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(title),
      content: body == null ? null : Text(body),
      actions: [
        TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(cancelLabel ?? l10n.commonCancel)),
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: Text(confirmLabel, style: const TextStyle(color: AppColors.error)),
        ),
      ],
    ),
  );
  return confirmed == true;
}
