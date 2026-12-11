import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/models/models.dart';
import '../controllers/workout_providers.dart';
import '../program_actions.dart';
import '../workout_names.dart';

/// Every program the user has kept: switch between them, edit, copy,
/// delete, or start a new one with the AI coach or by hand.
class ProgramLibraryScreen extends ConsumerWidget {
  const ProgramLibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final programsAsync = ref.watch(programLibraryProvider);
    final busy = ref.watch(programLibraryControllerProvider).isLoading;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.programsTitle)),
      body: programsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
        error: (e, st) => Center(child: Text(l10n.genericError(e.toString()))),
        data: (programs) => ListView.separated(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenMargin,
            AppSpacing.sm,
            AppSpacing.screenMargin,
            AppSpacing.xxl,
          ),
          itemCount: programs.length,
          separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
          itemBuilder: (context, i) => _ProgramCard(
            program: programs[i],
            onTap: busy ? null : () => _showActions(context, ref, programs[i]),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum:
            const EdgeInsets.fromLTRB(AppSpacing.screenMargin, AppSpacing.sm, AppSpacing.screenMargin, AppSpacing.md),
        // Stacked: side by side, the labels don't fit on small phones.
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PrimaryButton(
              label: l10n.programsCreateAi,
              icon: AppIcons.sparkle,
              onPressed: busy ? null : () => createProgramWithAi(context, ref),
            ),
            const SizedBox(height: AppSpacing.sm),
            SecondaryButton(
              label: l10n.programsCreateOwn,
              icon: AppIcons.pencilSimple,
              onPressed: busy ? null : () => context.push('/workouts/programs/new'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showActions(BuildContext context, WidgetRef ref, WorkoutProgram program) async {
    final l10n = AppLocalizations.of(context)!;
    final name = workoutProgramName(l10n, program.name);
    final action = await showModalBottomSheet<_Action>(
      context: context,
      backgroundColor: AppColors.surface1,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.sm),
              child: Text(name, style: AppTypography.headingSm),
            ),
            if (!program.isActive)
              ListTile(
                leading: const Icon(AppIcons.checkCircleFill, color: AppColors.primary),
                title: Text(l10n.programsUse),
                onTap: () => Navigator.pop(sheetContext, _Action.activate),
              ),
            ListTile(
              leading: const Icon(AppIcons.pencilSimple),
              title: Text(l10n.programsEdit),
              onTap: () => Navigator.pop(sheetContext, _Action.edit),
            ),
            ListTile(
              leading: const Icon(AppIcons.copy),
              title: Text(l10n.programsDuplicate),
              onTap: () => Navigator.pop(sheetContext, _Action.duplicate),
            ),
            if (!program.isActive)
              ListTile(
                leading: const Icon(AppIcons.trash, color: AppColors.error),
                title: Text(l10n.programsDelete, style: const TextStyle(color: AppColors.error)),
                onTap: () => Navigator.pop(sheetContext, _Action.delete),
              ),
          ],
        ),
      ),
    );
    if (action == null || !context.mounted) return;

    final controller = ref.read(programLibraryControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);
    void reportFailure() {
      final error = ref.read(programLibraryControllerProvider).error;
      messenger.showSnackBar(SnackBar(content: Text(l10n.programsActionFailed('$error'))));
    }

    switch (action) {
      case _Action.activate:
        if (await controller.activate(program.id)) {
          messenger.showSnackBar(SnackBar(content: Text(l10n.programsSwitched(name))));
        } else {
          reportFailure();
        }
      case _Action.edit:
        context.push('/workouts/programs/${program.id}/edit');
      case _Action.duplicate:
        if (!await controller.duplicate(program, l10n.programsCopyName(name))) reportFailure();
      case _Action.delete:
        final confirmed = await confirmDestructive(
          context,
          title: l10n.programsDeleteTitle,
          body: l10n.programsDeleteBody,
          confirmLabel: l10n.programsDelete,
        );
        if (confirmed && !await controller.delete(program.id)) reportFailure();
    }
  }
}

enum _Action { activate, edit, duplicate, delete }

class _ProgramCard extends StatelessWidget {
  final WorkoutProgram program;
  final VoidCallback? onTap;

  const _ProgramCard({required this.program, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final source = switch (program.source) {
      ProgramSource.starter => l10n.programSourceStarter,
      ProgramSource.ai => l10n.programSourceAi,
      ProgramSource.custom => l10n.programSourceCustom,
    };
    final date = DateFormat.yMMMd(locale).format(program.createdAt);
    return AppCard(
      onTap: onTap,
      accentColor: program.isActive ? AppColors.primary : null,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        workoutProgramName(l10n, program.name),
                        style: AppTypography.headingSm,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (program.isActive) ...[
                      const SizedBox(width: AppSpacing.sm),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.primarySoft,
                          borderRadius: BorderRadius.circular(AppRadius.sm),
                        ),
                        child: Text(
                          l10n.programsActive,
                          style: AppTypography.caption.copyWith(color: AppColors.primary),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '${l10n.programsTrainingDays(program.trainingDayCount)} · $source · $date',
                  style: AppTypography.caption,
                ),
              ],
            ),
          ),
          const Icon(AppIcons.dotsThree, color: AppColors.textTertiary),
        ],
      ),
    );
  }
}
