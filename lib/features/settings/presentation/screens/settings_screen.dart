import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/config/app_info.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/ai/ai_consent.dart';
import '../../../../shared/ai/ai_providers.dart';
import '../../../../shared/models/enums.dart';
import '../../../../core/services/notification_service.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../goals/presentation/controllers/goal_providers.dart';
import '../../../subscription/presentation/widgets/premium_card.dart';
import '../controllers/settings_controller.dart';
import '../../../../core/theme/app_icons.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final settings = ref.watch(settingsControllerProvider);
    final controller = ref.read(settingsControllerProvider.notifier);
    final goal = ref.watch(activeGoalProvider).valueOrNull;

    const restTimes = [60, 90, 120, 180];
    final restOptions = {for (final s in restTimes) s: l10n.settingsSecondsFormat(s)};
    const unitOptions = {WeightUnit.kg: 'kg', WeightUnit.lbs: 'lb'};
    final databaseOptions = {
      '': l10n.settingsFoodDbGlobal,
      'Turkey': l10n.settingsFoodDbTurkey,
      'Germany': l10n.settingsFoodDbGermany,
      'United Kingdom': l10n.settingsFoodDbUK,
      'United States': l10n.settingsFoodDbUS,
      'France': l10n.settingsFoodDbFrance,
    };
    final languageOptions = {
      'system': l10n.settingsLanguageSystem,
      'en': 'English',
      'tr': 'Türkçe',
      'de': 'Deutsch',
      'es': 'Español',
      'fr': 'Français',
    };

    /// A row that opens its choices in a sheet.
    Widget choice<T>({
      required IconData icon,
      required Color color,
      required String label,
      required T value,
      required Map<T, String> options,
      required ValueChanged<T> onChanged,
    }) =>
        IconRow(
          icon: icon,
          color: color,
          label: label,
          value: options[value] ?? '$value',
          onTap: () async {
            final picked = await showOptionSheet(context, title: label, options: options, selected: value);
            if (picked != null) onChanged(picked);
          },
        );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsScreenTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenMargin,
          AppSpacing.sm,
          AppSpacing.screenMargin,
          AppSpacing.xxl,
        ),
        children: [
          const PremiumCard(),
          const SizedBox(height: AppSpacing.xl),
          RowGroup(
            title: l10n.settingsWorkoutSection,
            children: [
              choice(
                icon: AppIcons.timer,
                color: AppColors.terracotta,
                label: l10n.settingsDefaultRestTime,
                value: settings.defaultRestTime.inSeconds,
                options: restOptions,
                onChanged: (v) => controller.setDefaultRestTime(Duration(seconds: v)),
              ),
              choice(
                icon: AppIcons.scales,
                color: AppColors.teal,
                label: l10n.settingsWeightUnit,
                value: settings.weightUnit,
                options: unitOptions,
                onChanged: controller.setWeightUnit,
              ),
              IconRow.toggle(
                icon: AppIcons.vibrate,
                color: AppColors.plum,
                label: l10n.settingsHaptics,
                value: settings.hapticsEnabled,
                onChanged: controller.setHapticsEnabled,
              ),
            ],
          ),
          RowGroup(
            title: l10n.settingsNutritionSection,
            children: [
              IconRow.toggle(
                icon: AppIcons.calculator,
                color: AppColors.amber,
                label: l10n.settingsAutoCalculateTargets,
                note: settings.useAutoNutritionCalculation
                    ? null
                    : l10n.settingsManualMacroEditing(
                        '${goal?.dailyCalorieTarget ?? '-'}',
                        '${goal?.dailyProteinTarget ?? '-'}',
                        '${goal?.dailyCarbsTarget ?? '-'}',
                        '${goal?.dailyFatTarget ?? '-'}',
                      ),
                value: settings.useAutoNutritionCalculation,
                onChanged: controller.setUseAutoNutritionCalculation,
              ),
              choice(
                icon: AppIcons.globe,
                color: AppColors.olive,
                label: l10n.settingsFoodDatabase,
                value: settings.foodSearchCountry,
                options: databaseOptions,
                onChanged: controller.setFoodSearchCountry,
              ),
            ],
          ),
          RowGroup(
            title: l10n.settingsAppSection,
            children: [
              IconRow.toggle(
                icon: AppIcons.bell,
                color: AppColors.rose,
                label: l10n.settingsEnableNotifications,
                value: settings.notificationsEnabled,
                onChanged: (value) {
                  controller.setNotificationsEnabled(value);
                  // Covers the case where the user denied the initial
                  // app-launch prompt (or is on a fresh install) and only
                  // decides they want reminders after finding this toggle.
                  if (value) NotificationService.requestPermission();
                },
              ),
              choice(
                icon: AppIcons.translate,
                color: AppColors.sky,
                label: l10n.settingsLanguage,
                value: settings.languageCode,
                options: languageOptions,
                onChanged: controller.setLanguageCode,
              ),
            ],
          ),
          RowGroup(
            title: l10n.settingsAccountSection,
            children: [
              IconRow(
                icon: AppIcons.envelopeSimple,
                color: AppColors.teal,
                label: l10n.settingsSendFeedback,
                onTap: () => _sendFeedback(context),
              ),
              if (ref.watch(aiWorkoutCoachProvider) != null)
                IconRow.toggle(
                  icon: AppIcons.sparkle,
                  color: AppColors.amber,
                  label: l10n.settingsAiConsent,
                  value: ref.watch(aiConsentProvider).valueOrNull ?? false,
                  // Turning it on shows what's shared first; off is immediate.
                  onChanged: (on) =>
                      on ? ensureAiConsent(context, ref) : ref.read(aiConsentProvider.notifier).set(false),
                ),
              IconRow(
                icon: AppIcons.shieldCheck,
                color: AppColors.olive,
                label: l10n.settingsPrivacyPolicy,
                onTap: () => context.push('/profile/settings/privacy-policy'),
              ),
              IconRow(
                icon: AppIcons.copyright,
                color: AppColors.slate,
                label: l10n.settingsCredits,
                onTap: () => context.push('/profile/settings/credits'),
              ),
            ],
          ),
          RowGroup(
            children: [
              IconRow(
                icon: AppIcons.trash,
                color: AppColors.error,
                label: l10n.settingsDeleteAccount,
                destructive: true,
                onTap: () => _confirmDeleteAccount(context, ref),
              ),
            ],
          ),
          Center(
            child: Text(
              [l10n.appTitle, if (ref.watch(_versionProvider).valueOrNull case final v?) v].join(' '),
              style: AppTypography.caption.copyWith(color: AppColors.textTertiary),
            ),
          ),
        ],
      ),
    );
  }
}

final _versionProvider = FutureProvider<String>((ref) async {
  final info = await PackageInfo.fromPlatform();
  return '${info.version} (${info.buildNumber})';
});

/// Opens the mail app with a feedback email to [supportEmail], with the app
/// version, OS and language filled in for us. Without a mail app the
/// address is shown so it can be copied.
Future<void> _sendFeedback(BuildContext context) async {
  final l10n = AppLocalizations.of(context)!;
  final language = Localizations.localeOf(context).languageCode;
  final messenger = ScaffoldMessenger.of(context);
  final info = await PackageInfo.fromPlatform();
  final os = '${Platform.isIOS ? 'iOS' : 'Android'} ${Platform.operatingSystemVersion}';
  final body = l10n.feedbackBody('${info.version} (${info.buildNumber})', os, language);
  // Encoded by hand: Uri's query encoding turns spaces into "+", which
  // mail apps show literally.
  final uri = Uri.parse(
    'mailto:$supportEmail?subject=${Uri.encodeComponent(l10n.feedbackSubject)}&body=${Uri.encodeComponent(body)}',
  );
  var opened = false;
  try {
    opened = await launchUrl(uri);
  } catch (_) {}
  if (opened) return;
  messenger.showSnackBar(SnackBar(
    content: Text(l10n.feedbackNoMailApp(supportEmail)),
    duration: const Duration(seconds: 8),
    action: SnackBarAction(
      label: l10n.feedbackCopy,
      onPressed: () => Clipboard.setData(const ClipboardData(text: supportEmail)),
    ),
  ));
}

Future<void> _confirmDeleteAccount(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context)!;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.settingsDeleteAccountConfirmTitle),
      content: Text(l10n.settingsDeleteAccountConfirmMessage),
      actions: [
        TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(l10n.commonCancel)),
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: Text(l10n.settingsDeleteAccountConfirmButton, style: const TextStyle(color: AppColors.error)),
        ),
      ],
    ),
  );
  if (confirmed != true || !context.mounted) return;

  final ok = await ref.read(authControllerProvider.notifier).deleteAccount();
  if (!context.mounted) return;
  if (!ok) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.settingsDeleteAccountFailed)));
  }
  // On success, authStateProvider emits null and the router redirects to
  // /auth on its own — no manual navigation needed here.
}
