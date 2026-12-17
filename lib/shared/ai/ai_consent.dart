import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../features/auth/presentation/controllers/auth_controller.dart';
import '../../l10n/app_localizations.dart';

/// Whether this user has agreed to their data going to Google's Gemini API.
/// Kept per account on this device; off until they say yes.
class AiConsentController extends AsyncNotifier<bool> {
  static String _key(String? userId) => 'ai_data_consent_${userId ?? 'local'}';

  @override
  Future<bool> build() async {
    // Awaiting the user (rather than watching the loading state) keeps a
    // read made while auth is still loading from being dropped mid-way.
    final user = await ref.watch(authStateProvider.future);
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key(user?.id)) ?? false;
  }

  Future<void> set(bool allowed) async {
    final prefs = await SharedPreferences.getInstance();
    final user = await ref.read(authStateProvider.future);
    await prefs.setBool(_key(user?.id), allowed);
    state = AsyncData(allowed);
  }
}

final aiConsentProvider = AsyncNotifierProvider<AiConsentController, bool>(AiConsentController.new);

/// Call right before anything is sent to the AI. Returns true if the user
/// has agreed, asking them first if they haven't. Apple requires explicit
/// permission before personal data goes to a third-party AI (App Review
/// Guideline 5.1.2), so every AI feature must pass through here.
Future<bool> ensureAiConsent(BuildContext context, WidgetRef ref) async {
  if (await ref.read(aiConsentProvider.future)) return true;
  if (!context.mounted) return false;
  final allowed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => _AiConsentDialog(onPrivacyPolicy: () => context.push('/privacy-policy')),
      ) ??
      false;
  if (!allowed || !context.mounted) return false;
  await ref.read(aiConsentProvider.notifier).set(true);
  return true;
}

class _AiConsentDialog extends StatelessWidget {
  final VoidCallback onPrivacyPolicy;
  const _AiConsentDialog({required this.onPrivacyPolicy});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final items = [
      l10n.aiConsentItemMeals,
      l10n.aiConsentItemChat,
      l10n.aiConsentItemProfile,
      l10n.aiConsentItemMealPlans,
      l10n.aiConsentItemProgress,
    ];
    return AlertDialog(
      title: Text(l10n.aiConsentTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.aiConsentIntro, style: AppTypography.bodyMd),
            const SizedBox(height: AppSpacing.sm),
            for (final item in items)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('•  ', style: AppTypography.bodyMd.copyWith(color: AppColors.primary)),
                    Expanded(child: Text(item, style: AppTypography.bodyMd.copyWith(color: AppColors.textPrimary))),
                  ],
                ),
              ),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.aiConsentUse, style: AppTypography.bodyMd),
            TextButton(
              style: TextButton.styleFrom(padding: EdgeInsets.zero),
              onPressed: onPrivacyPolicy,
              child: Text(l10n.settingsPrivacyPolicy),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l10n.aiConsentDecline)),
        TextButton(onPressed: () => Navigator.pop(context, true), child: Text(l10n.aiConsentAllow)),
      ],
    );
  }
}
