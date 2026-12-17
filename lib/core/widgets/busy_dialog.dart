import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

/// Blocks the screen with a spinner and [message] while something runs.
/// Close it with `Navigator.of(context, rootNavigator: true).pop()`.
void showBusyDialog(BuildContext context, String message) {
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
            Expanded(child: Text(message, style: AppTypography.bodyLg)),
          ],
        ),
      ),
    ),
  );
}
