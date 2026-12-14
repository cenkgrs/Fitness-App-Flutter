import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/ai/ai_providers.dart';
import '../../../shared/ai/ai_consent.dart';
import '../../../shared/utils/text_case.dart';
import '../../../shared/utils/weight_formatter.dart';
import '../../goals/presentation/controllers/goal_providers.dart';
import '../../settings/presentation/controllers/settings_controller.dart';
import '../../subscription/presentation/controllers/subscription_gate.dart';
import '../domain/weekly_checkin.dart';
import 'checkin_providers.dart';

class CheckInScreen extends ConsumerStatefulWidget {
  const CheckInScreen({super.key});

  @override
  ConsumerState<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends ConsumerState<CheckInScreen> {
  String? _coachText;
  bool _coachLoading = false;
  bool _saving = false;

  Future<void> _askCoach(CheckInResult result) async {
    final coach = ref.read(aiWorkoutCoachProvider);
    if (coach == null) return;
    final locale = Localizations.localeOf(context).languageCode;
    final l10n = AppLocalizations.of(context)!;
    if (!await requirePremium(context, ref)) return;
    if (!mounted || !await ensureAiConsent(context, ref)) return;
    final goal = await ref.read(activeGoalProvider.future);
    if (!mounted) return;
    setState(() => _coachLoading = true);
    try {
      final text = await coach.weeklyReview(result.toJson(), goal: goal?.type.name ?? '', locale: locale);
      if (mounted) setState(() => _coachText = text);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.genericError(e.toString()))));
      }
    } finally {
      if (mounted) setState(() => _coachLoading = false);
    }
  }

  Future<void> _finish(CheckInResult result, {required bool apply}) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _saving = true);
    if (apply) {
      await applyCheckIn(ref, result);
    } else {
      await markCheckInDone(ref);
    }
    if (!mounted) return;
    if (apply) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.checkinApplied)));
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(weeklyCheckInProvider);
    final formatter = ref.watch(weightFormatterProvider);
    final lang = Localizations.localeOf(context).languageCode;
    final aiAvailable = ref.watch(aiWorkoutCoachProvider) != null;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.checkinTitle)),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
        error: (e, _) => Center(child: Text(l10n.genericError(e.toString()))),
        data: (r) {
          if (r == null) return Center(child: Text(l10n.workoutDetailNotFound));
          return ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenMargin,
              AppSpacing.sm,
              AppSpacing.screenMargin,
              AppSpacing.xxl,
            ),
            children: [
              _Section(title: upperForLocale(l10n.checkinTraining, lang), children: [
                Text(l10n.checkinSessions(r.sessionsThisWeek, r.weeklyWorkoutTarget), style: AppTypography.headingMd),
                const SizedBox(height: AppSpacing.xs),
                Text(_volumeLine(l10n, r, formatter), style: AppTypography.bodyMd),
                Text(l10n.checkinPrs(r.personalRecords), style: AppTypography.bodyMd),
              ]),
              _Section(title: upperForLocale(l10n.checkinEnergy, lang), children: [
                if (r.hasEnergyEstimate) ...[
                  _Metric(label: l10n.checkinAvgIntake, value: '${r.avgIntake!.round()} kcal'),
                  _Metric(
                    label: l10n.checkinWeightTrend,
                    value: l10n.checkinPerWeek(_signed(formatter, r.weightTrendPerWeek!)),
                  ),
                  _Metric(label: l10n.checkinMaintenance, value: '${r.estimatedTdee} kcal', emphasis: true),
                ] else
                  Text(l10n.checkinNeedMoreData(r.loggedDays), style: AppTypography.bodyMd),
              ]),
              if (r.hasEnergyEstimate)
                _Section(title: upperForLocale(l10n.checkinTarget, lang), children: [
                  if (r.suggestsChange) ...[
                    Text(l10n.checkinSuggest(r.currentCalories, r.suggestedCalories!), style: AppTypography.headingMd),
                    const SizedBox(height: AppSpacing.xs),
                    Consumer(builder: (context, ref, _) {
                      final carbs = ref.watch(activeGoalProvider).valueOrNull?.dailyCarbsTarget;
                      if (carbs == null) return const SizedBox.shrink();
                      return Text(l10n.checkinSuggestCarbs(carbs, r.suggestedCarbs!), style: AppTypography.bodyMd);
                    }),
                  ] else
                    Text(l10n.checkinOnTrack, style: AppTypography.bodyLg),
                ]),
              if (aiAvailable) ...[
                const SizedBox(height: AppSpacing.md),
                if (_coachText != null)
                  AppCard(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(AppIcons.sparkle, color: AppColors.primary, size: 20),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l10n.checkinCoachTitle, style: AppTypography.headingSm),
                              const SizedBox(height: AppSpacing.xs),
                              Text(_coachText!, style: AppTypography.bodyLg),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  SecondaryButton(
                    label: l10n.checkinCoachButton,
                    icon: AppIcons.sparkle,
                    onPressed: _coachLoading ? null : () => _askCoach(r),
                  ),
              ],
              const SizedBox(height: AppSpacing.xl),
              if (r.suggestsChange) ...[
                PrimaryButton(
                  label: l10n.checkinApply,
                  isLoading: _saving,
                  onPressed: () => _finish(r, apply: true),
                ),
                const SizedBox(height: AppSpacing.sm),
                TextButton(
                  onPressed: _saving ? null : () => _finish(r, apply: false),
                  child: Text(l10n.checkinKeep),
                ),
              ] else
                PrimaryButton(
                  label: l10n.checkinDone,
                  isLoading: _saving,
                  onPressed: () => _finish(r, apply: false),
                ),
            ],
          );
        },
      ),
    );
  }

  String _signed(WeightFormatter f, double kg) {
    final text = f.format(kg.abs(), decimals: 2);
    if (kg.abs() < 0.005) return text;
    return '${kg > 0 ? '+' : '−'}$text';
  }

  String _volumeLine(AppLocalizations l10n, CheckInResult r, WeightFormatter f) {
    if (r.volumeLastWeek <= 0) return l10n.checkinVolumeTotal(f.format(r.volumeThisWeek, decimals: 0));
    final pct = ((r.volumeThisWeek - r.volumeLastWeek) / r.volumeLastWeek * 100).round();
    return l10n.checkinVolumeChange('${pct >= 0 ? '+' : '−'}${pct.abs()}%');
  }
}

class _Section extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _Section({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTypography.overline),
          const SizedBox(height: AppSpacing.sm),
          AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  final String label;
  final String value;
  final bool emphasis;
  const _Metric({required this.label, required this.value, this.emphasis = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label, style: AppTypography.bodyMd)),
          Text(
            value,
            style: (emphasis ? AppTypography.headingSm : AppTypography.bodyLg).copyWith(color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}
