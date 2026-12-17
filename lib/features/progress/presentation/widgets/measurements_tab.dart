import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/number_input.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/services/body_fat_calculator.dart';
import '../../../../shared/utils/length_formatter.dart';
import '../../../../shared/utils/text_case.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../../../workouts/presentation/program_actions.dart' show confirmDestructive;
import '../../domain/measurement_history.dart';
import '../../domain/measurement_repository.dart';
import '../../domain/training_adherence.dart' show dayOnly;
import '../controllers/measurement_providers.dart';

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
      'shoulders' => l10n.measurementShoulders,
      'forearm' => l10n.measurementForearm,
      'calf' => l10n.measurementCalf,
      _ => key,
    };

const _measurementColors = {
  'waist': AppColors.terracotta,
  'neck': AppColors.slate,
  'hip': AppColors.rose,
  'chest': AppColors.teal,
  'biceps': AppColors.plum,
  'thigh': AppColors.amber,
  'shoulders': AppColors.primary,
  'forearm': AppColors.sky,
  'calf': AppColors.olive,
};

/// Body measurements: the trend of one at a time, then every date measured
/// with each value and how it changed since the time before.
class MeasurementsTab extends ConsumerStatefulWidget {
  const MeasurementsTab({super.key});

  @override
  ConsumerState<MeasurementsTab> createState() => _MeasurementsTabState();
}

class _MeasurementsTabState extends ConsumerState<MeasurementsTab> {
  String? _picked;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final length = ref.watch(lengthFormatterProvider);
    final bodyFat = ref.watch(bodyFatResultProvider).valueOrNull;

    return ref.watch(measurementsProvider).when(
          skipLoadingOnReload: true,
          loading: () => ListView(
            padding: const EdgeInsets.all(AppSpacing.screenMargin),
            children: const [LoadingShimmer(height: 220)],
          ),
          error: (e, _) => Center(child: Text(l10n.genericError('$e'))),
          data: (metrics) {
            final history = measurementHistory(metrics);
            final measured = [
              for (final key in measurementKeys)
                if (history.any((d) => d.values.containsKey(key))) key,
            ];
            // The waist is what most people track, so the chart opens on it.
            final selected = measured.contains(_picked)
                ? _picked!
                : (measured.contains('waist') ? 'waist' : measured.firstOrNull);
            return ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.lg,
                AppSpacing.screenMargin,
                AppSpacing.xxl,
              ),
              children: [
                PrimaryButton(
                  label: l10n.measurementsAddButton,
                  icon: AppIcons.plus,
                  onPressed: () => showMeasurementSheet(context, history: history),
                ),
                const SizedBox(height: AppSpacing.md),
                if (bodyFat != null)
                  StatCard(
                    icon: AppIcons.ruler,
                    value: lang == 'tr'
                        ? '%${bodyFat.percent.toStringAsFixed(1)}'
                        : '${bodyFat.percent.toStringAsFixed(1)}%',
                    label: l10n.measurementsBodyFatLabel(_bodyFatCategoryLabel(l10n, bodyFat.category)),
                  )
                else
                  Text(l10n.measurementsBodyFatHint, style: AppTypography.caption),
                const SizedBox(height: AppSpacing.lg),
                if (selected == null)
                  EmptyState(
                    icon: AppIcons.ruler,
                    title: l10n.measurementsEmptyTitle,
                    message: l10n.measurementsEmptyMessage,
                  )
                else ...[
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      for (final key in measured)
                        ChoiceChip(
                          label: Text(
                            _measurementLabel(l10n, key),
                            style: AppTypography.bodyMd.copyWith(
                              color: key == selected ? AppColors.background : AppColors.textPrimary,
                            ),
                          ),
                          selected: key == selected,
                          onSelected: (_) => setState(() => _picked = key),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  LineChartCard(
                    title: _measurementLabel(l10n, selected),
                    points: [
                      for (final day in history.reversed)
                        if (day.values[selected] case final cm?) ChartPoint(day.date, length.fromCm(cm)),
                    ],
                    unit: ' ${length.suffix}',
                    lineColor: _measurementColors[selected]!,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text(upperForLocale(l10n.measurementsHistory, lang), style: AppTypography.overline),
                  const SizedBox(height: AppSpacing.sm),
                  for (final day in history) ...[
                    _DayCard(
                      day: day,
                      length: length,
                      onTap: () => showMeasurementSheet(context, history: history, date: day.date),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                  ],
                ],
              ],
            );
          },
        );
  }
}

/// Everything measured on one date.
class _DayCard extends StatelessWidget {
  final MeasurementDay day;
  final LengthFormatter length;
  final VoidCallback onTap;
  const _DayCard({required this.day, required this.length, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(DateFormat.yMMMMd(locale).format(day.date), style: AppTypography.headingSm)),
              const Icon(AppIcons.pencilSimple, size: 16, color: AppColors.textTertiary),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final MapEntry(:key, :value) in day.values.entries)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(color: _measurementColors[key], shape: BoxShape.circle),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: Text(_measurementLabel(l10n, key), style: AppTypography.bodyLg)),
                  if (day.changes[key] case final change?)
                    Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.md),
                      child: Text(_changeText(l10n, locale, change), style: AppTypography.caption),
                    ),
                  Text(length.format(value), style: AppTypography.headingSm),
                ],
              ),
            ),
        ],
      ),
    );
  }

  String _changeText(AppLocalizations l10n, String locale, MeasurementChange change) {
    final amount = length.number(change.cm.abs());
    if (amount == '0') return l10n.measurementsNoChange;
    return l10n.weightChangeSince(
      '${change.cm < 0 ? '−' : '+'}$amount',
      DateFormat.MMMd(locale).format(change.since),
    );
  }
}

/// Adds measurements for a date (today unless changed), or edits the ones
/// already there.
Future<void> showMeasurementSheet(BuildContext context, {required List<MeasurementDay> history, DateTime? date}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: AppColors.surface1,
    builder: (_) => _MeasurementSheet(history: history, date: date),
  );
}

class _MeasurementSheet extends ConsumerStatefulWidget {
  final List<MeasurementDay> history;
  final DateTime? date;
  const _MeasurementSheet({required this.history, required this.date});

  @override
  ConsumerState<_MeasurementSheet> createState() => _MeasurementSheetState();
}

class _MeasurementSheetState extends ConsumerState<_MeasurementSheet> {
  final _controllers = {for (final k in measurementKeys) k: TextEditingController()};
  late DateTime _date = dayOnly(widget.date ?? DateTime.now());
  String? _error;

  LengthFormatter get _length => ref.read(lengthFormatterProvider);

  MeasurementDay? get _existing => widget.history.where((d) => d.date == _date).firstOrNull;

  /// Latest reading of [key] before the chosen date, shown as a reference.
  double? _previous(String key) =>
      widget.history.where((d) => d.date.isBefore(_date)).map((d) => d.values[key]).nonNulls.firstOrNull;

  @override
  void initState() {
    super.initState();
    _fill();
  }

  void _fill() {
    for (final key in measurementKeys) {
      final value = _existing?.values[key];
      _controllers[key]!.text = value == null ? '' : _length.number(value);
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(now.year - 10),
      lastDate: now,
    );
    if (picked == null || dayOnly(picked) == _date || !mounted) return;
    final hadDate = _existing != null;
    setState(() {
      _date = dayOnly(picked);
      // Show what that date already has; values typed for an empty date
      // move along to another empty one.
      if (hadDate || _existing != null) _fill();
    });
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final values = <String, double>{};
    for (final key in measurementKeys) {
      final text = _controllers[key]!.text.trim();
      if (text.isEmpty) continue;
      final entered = parseDecimal(text);
      if (entered == null || entered <= 0 || _length.toCm(entered) > 300) {
        setState(() => _error = l10n.measurementsInvalid(_measurementLabel(l10n, key)));
        return;
      }
      // Reopening shows a rounded value; unchanged ones keep their exact cm.
      final before = _existing?.values[key];
      values[key] = before != null && _length.number(before) == text ? before : _length.toCm(entered);
    }
    if (values.isEmpty && _existing == null) {
      setState(() => _error = l10n.measurementsNothingEntered);
      return;
    }
    await _store(values);
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await confirmDestructive(
      context,
      title: l10n.measurementsDeleteTitle,
      confirmLabel: l10n.programsDelete,
    );
    if (confirmed && mounted) await _store(const {});
  }

  Future<void> _store(Map<String, double> values) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _error = null);
    final ok = await ref.read(measurementControllerProvider.notifier).saveDay(_date, values);
    if (!mounted) return;
    ok ? Navigator.pop(context) : setState(() => _error = l10n.mealPlanSaveFailed);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final length = ref.watch(lengthFormatterProvider);
    final saving = ref.watch(measurementControllerProvider).isLoading;
    final isToday = _date == dayOnly(DateTime.now());

    Widget field(String key) {
      final previous = _previous(key);
      return TextField(
        controller: _controllers[key],
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [decimalInputFormatter],
        decoration: InputDecoration(
          labelText: _measurementLabel(l10n, key),
          suffixText: length.suffix,
          helperText: previous == null ? ' ' : l10n.measurementsLast(length.format(previous)),
        ),
      );
    }

    return GestureDetector(
      // The number pad has no "done" key: tapping outside a field closes it.
      onTap: () => FocusScope.of(context).unfocus(),
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.xl, 0, AppSpacing.md, AppSpacing.xs),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _existing == null ? l10n.measurementsSheetTitle : l10n.measurementsEditTitle,
                      style: AppTypography.headingMd,
                    ),
                  ),
                  if (_existing != null)
                    IconButton(
                      icon: const Icon(AppIcons.trash, color: AppColors.error, size: 20),
                      tooltip: l10n.programsDelete,
                      onPressed: saving ? null : _delete,
                    ),
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ActionChip(
                      avatar: const Icon(AppIcons.calendar, size: 18, color: AppColors.primary),
                      label: Text(isToday ? l10n.nutritionToday : DateFormat.yMMMd(locale).format(_date)),
                      onPressed: saving ? null : _pickDate,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    for (var i = 0; i < measurementKeys.length; i += 2)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: field(measurementKeys[i])),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: i + 1 < measurementKeys.length
                                  ? field(measurementKeys[i + 1])
                                  : const SizedBox.shrink(),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            // Outside the scrolling part, so it stays above the keyboard.
            SafeArea(
              top: false,
              minimum: const EdgeInsets.fromLTRB(AppSpacing.xl, AppSpacing.sm, AppSpacing.xl, AppSpacing.md),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (_error != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: Text(_error!, style: AppTypography.bodyMd.copyWith(color: AppColors.error)),
                    ),
                  PrimaryButton(label: l10n.commonSave, isLoading: saving, onPressed: _save),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
