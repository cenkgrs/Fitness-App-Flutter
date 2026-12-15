import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/services/body_fat_calculator.dart';
import '../../../../shared/models/models.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../goals/presentation/controllers/goal_providers.dart';
import '../../../nutrition/presentation/controllers/nutrition_providers.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../../../workouts/presentation/controllers/workout_providers.dart';
import '../../domain/measurement_repository.dart';
import '../controllers/measurement_providers.dart';
import '../controllers/progress_providers.dart';
import '../widgets/activity_history_tab.dart';
import '../widgets/consistency_heatmap.dart';
import '../../../workouts/presentation/workout_names.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../subscription/presentation/widgets/free_user_ad_banner.dart';

String _bodyFatCategoryLabel(AppLocalizations l10n, BodyFatCategory category) => switch (category) {
      BodyFatCategory.essential => l10n.bodyFatCategoryEssential,
      BodyFatCategory.athletic => l10n.bodyFatCategoryAthletic,
      BodyFatCategory.fitness => l10n.bodyFatCategoryFitness,
      BodyFatCategory.average => l10n.bodyFatCategoryAverage,
      BodyFatCategory.high => l10n.bodyFatCategoryHigh,
    };

String _measurementLabel(AppLocalizations l10n, String key) => switch (key) {
      'waist' => l10n.measurementWaist,
      'neck' => l10n.measurementNeck,
      'hip' => l10n.measurementHip,
      'chest' => l10n.measurementChest,
      'biceps' => l10n.measurementBiceps,
      'thigh' => l10n.measurementThigh,
      _ => key,
    };

/// Set to a tab index to switch the Progress tab there (e.g. from a home
/// screen card); the screen clears it once it has moved.
final progressTabRequestProvider = StateProvider<int?>((ref) => null);

/// Index of the Activity tab.
const progressActivityTab = 1;

class ProgressScreen extends ConsumerStatefulWidget {
  const ProgressScreen({super.key});

  @override
  ConsumerState<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends ConsumerState<ProgressScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabController =
      TabController(length: 5, vsync: this, initialIndex: ref.read(progressTabRequestProvider) ?? 0);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(progressTabRequestProvider.notifier).state = null;
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    ref.listen(progressTabRequestProvider, (_, tab) {
      if (tab == null) return;
      _tabController.animateTo(tab);
      ref.read(progressTabRequestProvider.notifier).state = null;
    });
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.progressScreenTitle),
        actions: [
          IconButton(
            icon: const Icon(AppIcons.clipboardText),
            tooltip: l10n.checkinTitle,
            onPressed: () => context.push('/checkin'),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          tabs: [
            Tab(text: l10n.progressTabWeight),
            Tab(text: l10n.progressTabActivity),
            Tab(text: l10n.progressTabStrength),
            Tab(text: l10n.progressTabConsistency),
            Tab(text: l10n.progressTabMeasurements),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                _WeightTab(),
                ActivityHistoryTab(),
                _StrengthTab(),
                _ConsistencyTab(),
                _MeasurementsTab(),
              ],
            ),
          ),
          const FreeUserAdBanner(),
        ],
      ),
    );
  }
}

class _WeightTab extends ConsumerWidget {
  const _WeightTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final pointsAsync = ref.watch(weightChartPointsProvider);
    final goalAsync = ref.watch(activeGoalProvider);
    final formatter = ref.watch(weightFormatterProvider);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.screenMargin),
      children: [
        pointsAsync.when(
          loading: () => const LoadingShimmer(height: 220),
          error: (e, st) => Text(l10n.genericError(e.toString())),
          data: (points) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LineChartCard(
                title: l10n.progressWeightChartTitle,
                points: points.map((p) => ChartPoint(p.date, formatter.fromKg(p.value))).toList(),
                unit: ' ${formatter.suffix}',
                targetValue: goalAsync.valueOrNull?.targetWeightKg != null
                    ? formatter.fromKg(goalAsync.valueOrNull!.targetWeightKg!)
                    : null,
              ),
              _WeightChips(points: points, targetKg: goalAsync.valueOrNull?.targetWeightKg),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        SecondaryButton(
          label: l10n.weightLogButton,
          icon: AppIcons.plus,
          onPressed: () => showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            showDragHandle: true,
            builder: (_) => const _LogWeightSheet(),
          ),
        ),
      ],
    );
  }
}

/// How the weight has moved since the first entry, and what's left to the
/// goal, as colored chips: teal when heading toward the goal, terracotta
/// when moving away from it.
class _WeightChips extends ConsumerWidget {
  final List<ChartPoint> points;
  final double? targetKg;

  const _WeightChips({required this.points, required this.targetKg});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (points.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final formatter = ref.watch(weightFormatterProvider);
    final sorted = [...points]..sort((a, b) => a.date.compareTo(b.date));
    final first = sorted.first;
    final last = sorted.last;
    final target = targetKg;

    final chips = <Widget>[];
    final change = last.value - first.value;
    if (sorted.length > 1 && change.abs() >= 0.05) {
      final towardGoal = target == null || (target - first.value).sign == change.sign;
      final date = DateFormat.MMMd(Localizations.localeOf(context).toString()).format(first.date);
      chips.add(_Chip(
        icon: change < 0 ? AppIcons.trendDown : AppIcons.trendUp,
        label: l10n.weightChangeSince('${change < 0 ? '−' : '+'}${formatter.format(change.abs())}', date),
        color: towardGoal ? AppColors.teal : AppColors.terracotta,
      ));
    }
    if (target != null) {
      final left = (target - last.value).abs();
      chips.add(_Chip(
        icon: AppIcons.flag,
        label: left < 0.05 ? l10n.weightGoalReached : l10n.weightToGoal(formatter.format(left)),
        color: AppColors.amber,
      ));
    }
    if (chips.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: Wrap(spacing: AppSpacing.sm, runSpacing: AppSpacing.sm, children: chips),
    );
  }
}

class _Chip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _Chip({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Flexible(
            child: Text(label, style: AppTypography.bodyMd.copyWith(color: color, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

class _LogWeightSheet extends ConsumerStatefulWidget {
  const _LogWeightSheet();

  @override
  ConsumerState<_LogWeightSheet> createState() => _LogWeightSheetState();
}

class _LogWeightSheetState extends ConsumerState<_LogWeightSheet> {
  final _weight = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _weight.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final entered = double.tryParse(_weight.text);
    if (entered == null || entered <= 0) return;
    setState(() => _saving = true);
    final formatter = ref.read(weightFormatterProvider);
    final userId = ref.read(authStateProvider).valueOrNull?.id ?? 'local';
    await ref.read(nutritionRepositoryProvider).addWeightEntry(WeightEntry(
          id: const Uuid().v4(),
          userId: userId,
          date: DateTime.now(),
          weightKg: formatter.toKg(entered),
        ));
    ref.invalidate(weightEntriesProvider);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final formatter = ref.watch(weightFormatterProvider);
    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.xl,
        right: AppSpacing.xl,
        top: AppSpacing.xl,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.weightLogButton, style: AppTypography.headingMd),
          const SizedBox(height: AppSpacing.lg),
          TextField(
            controller: _weight,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(hintText: l10n.weightFieldHint, suffixText: formatter.suffix),
          ),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(label: l10n.commonSave, isLoading: _saving, onPressed: _save),
        ],
      ),
    );
  }
}

class _StrengthTab extends ConsumerWidget {
  const _StrengthTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final progressionAsync = ref.watch(strengthProgressionProvider);
    final namesAsync = ref.watch(exerciseNameByIdProvider);
    final selectedId = ref.watch(selectedStrengthExerciseProvider);
    final formatter = ref.watch(weightFormatterProvider);

    return progressionAsync.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(AppSpacing.screenMargin),
        child: LoadingShimmer(height: 220),
      ),
      error: (e, st) => Center(child: Text(l10n.genericError(e.toString()))),
      data: (progression) {
        if (progression.isEmpty) {
          return EmptyState(
            icon: AppIcons.chartLineUp,
            title: l10n.progressStrengthEmptyTitle,
            message: l10n.progressStrengthEmptyMessage,
          );
        }
        final names = namesAsync.valueOrNull ?? {};
        // Sets logged against an exercise id that no longer exists in the
        // active program (e.g. history from before an AI regeneration, or
        // a regeneration that renamed the exercise) can't be labeled —
        // showing the raw id is worse than hiding that orphaned entry.
        final ids = progression.keys.where(names.containsKey).toList();
        if (ids.isEmpty) {
          return EmptyState(
            icon: AppIcons.chartLineUp,
            title: l10n.progressStrengthEmptyTitle,
            message: l10n.progressStrengthEmptyMessage,
          );
        }
        final activeId = selectedId != null && ids.contains(selectedId) ? selectedId : ids.first;

        return ListView(
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          children: [
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: ids.length,
                separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
                itemBuilder: (context, i) {
                  final id = ids[i];
                  final selected = id == activeId;
                  return ChoiceChip(
                    label: Text(
                      exerciseName(l10n, names[id] ?? id),
                      style: AppTypography.bodyMd.copyWith(
                        color: selected ? AppColors.background : AppColors.textPrimary,
                      ),
                    ),
                    selected: selected,
                    onSelected: (_) => ref.read(selectedStrengthExerciseProvider.notifier).state = id,
                  );
                },
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            LineChartCard(
              title: l10n.progressStrengthChartTitle(exerciseName(l10n, names[activeId] ?? activeId)),
              points: (progression[activeId] ?? const [])
                  .map((p) => ChartPoint(p.date, formatter.fromKg(p.value)))
                  .toList(),
              unit: ' ${formatter.suffix}',
            ),
          ],
        );
      },
    );
  }
}

class _ConsistencyTab extends ConsumerWidget {
  const _ConsistencyTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final sessionsAsync = ref.watch(workoutSessionsProvider);
    final consistencyAsync = ref.watch(consistencyProvider);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.screenMargin),
      children: [
        sessionsAsync.when(
          loading: () => const LoadingShimmer(height: 160),
          error: (e, st) => Text(l10n.genericError(e.toString())),
          data: (sessions) => ConsistencyHeatmap(sessions: sessions),
        ),
        const SizedBox(height: AppSpacing.lg),
        consistencyAsync.when(
          loading: () => const SizedBox.shrink(),
          error: (e, st) => const SizedBox.shrink(),
          data: (c) => Row(
            children: [
              Expanded(
                  child: StatCard(icon: AppIcons.fire, value: '${c.currentStreak}', label: l10n.progressCurrentStreak)),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                  child:
                      StatCard(icon: AppIcons.trophy, value: '${c.longestStreak}', label: l10n.progressLongestStreak)),
            ],
          ),
        ),
      ],
    );
  }
}

class _MeasurementsTab extends ConsumerStatefulWidget {
  const _MeasurementsTab();

  @override
  ConsumerState<_MeasurementsTab> createState() => _MeasurementsTabState();
}

class _MeasurementsTabState extends ConsumerState<_MeasurementsTab> {
  String _selectedKey = 'waist';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final metricsAsync = ref.watch(measurementsProvider);
    final bodyFatAsync = ref.watch(bodyFatResultProvider);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.screenMargin),
      children: [
        bodyFatAsync.when(
          loading: () => const LoadingShimmer(height: 96),
          error: (e, st) => const SizedBox.shrink(),
          data: (result) => result == null
              ? Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: Text(
                    l10n.measurementsBodyFatHint,
                    style: AppTypography.caption,
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: StatCard(
                    icon: AppIcons.ruler,
                    value: '%${result.percent.toStringAsFixed(1)}',
                    label: l10n.measurementsBodyFatLabel(_bodyFatCategoryLabel(l10n, result.category)),
                  ),
                ),
        ),
        SecondaryButton(
          label: l10n.measurementsAddButton,
          icon: AppIcons.plus,
          onPressed: () => _showAddSheet(context),
        ),
        const SizedBox(height: AppSpacing.lg),
        metricsAsync.when(
          loading: () => const LoadingShimmer(height: 220),
          error: (e, st) => Text(l10n.genericError(e.toString())),
          data: (metrics) {
            final byKey = <String, List<ChartPoint>>{};
            for (final key in measurementKeys) {
              byKey[key] = metrics.where((m) => m.metricKey == key).map((m) => ChartPoint(m.date, m.value)).toList();
            }
            if (metrics.isEmpty) {
              return EmptyState(
                icon: AppIcons.ruler,
                title: l10n.measurementsEmptyTitle,
                message: l10n.measurementsEmptyMessage,
              );
            }
            return Column(
              children: [
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final k in measurementKeys)
                      ChoiceChip(
                        label: Text(
                          _measurementLabel(l10n, k),
                          style: AppTypography.bodyMd.copyWith(
                            color: k == _selectedKey ? AppColors.background : AppColors.textPrimary,
                          ),
                        ),
                        selected: k == _selectedKey,
                        onSelected: (_) => setState(() => _selectedKey = k),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                LineChartCard(
                  title: l10n.measurementsChartTitle(_measurementLabel(l10n, _selectedKey)),
                  points: byKey[_selectedKey] ?? const [],
                  unit: ' cm',
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  void _showAddSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const _AddMeasurementSheet(),
    );
  }
}

class _AddMeasurementSheet extends ConsumerStatefulWidget {
  const _AddMeasurementSheet();

  @override
  ConsumerState<_AddMeasurementSheet> createState() => _AddMeasurementSheetState();
}

class _AddMeasurementSheetState extends ConsumerState<_AddMeasurementSheet> {
  final _controllers = {for (final k in measurementKeys) k: TextEditingController()};

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(measurementControllerProvider);

    ref.listen(measurementControllerProvider, (prev, next) {
      if (!next.isLoading && !next.hasError && prev?.isLoading == true) {
        if (Navigator.canPop(context)) Navigator.pop(context);
      }
    });

    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.xl,
        right: AppSpacing.xl,
        top: AppSpacing.xl,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.measurementsSheetTitle, style: AppTypography.headingMd),
          const SizedBox(height: AppSpacing.lg),
          for (final key in measurementKeys) ...[
            TextField(
              controller: _controllers[key],
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(hintText: l10n.measurementsFieldHint(_measurementLabel(l10n, key))),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          const SizedBox(height: AppSpacing.sm),
          PrimaryButton(
            label: l10n.commonSave,
            isLoading: state.isLoading,
            onPressed: () {
              final values = <String, double>{};
              for (final key in measurementKeys) {
                final parsed = double.tryParse(_controllers[key]!.text);
                if (parsed != null && parsed > 0) values[key] = parsed;
              }
              if (values.isEmpty) return;
              ref.read(measurementControllerProvider.notifier).addMeasurements(values);
            },
          ),
        ],
      ),
    );
  }
}
