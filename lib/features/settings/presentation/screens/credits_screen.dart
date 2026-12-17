import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../l10n/app_localizations.dart';

/// Adds the bundled fonts to Flutter's licence page, which only finds the
/// licences of packages by itself.
void registerFontLicenses() {
  LicenseRegistry.addLicense(() async* {
    for (final (name, asset) in const [
      ('Manrope', 'assets/fonts/Manrope-OFL.txt'),
      ('Phosphor Icons', 'assets/fonts/phosphor/LICENSE'),
    ]) {
      yield LicenseEntryWithLineBreaks([name], await rootBundle.loadString(asset));
    }
  });
}

/// Whose work the app shows, as their licences ask.
class CreditsScreen extends StatelessWidget {
  const CreditsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    Widget source(String title, String body, {required Map<String, String> links}) => Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTypography.headingSm),
                const SizedBox(height: AppSpacing.xs),
                Text(body, style: AppTypography.bodyMd),
                Wrap(
                  spacing: AppSpacing.lg,
                  children: [
                    for (final MapEntry(key: label, value: url) in links.entries)
                      TextButton(
                        style: TextButton.styleFrom(padding: EdgeInsets.zero),
                        onPressed: () => launchUrl(Uri.parse(url), mode: LaunchMode.inAppBrowserView),
                        child: Text(label),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsCredits)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenMargin),
        children: [
          source(
            l10n.creditsPhotosTitle,
            l10n.creditsPhotosBody,
            links: const {'wger.de': 'https://wger.de', 'Creative Commons': 'https://creativecommons.org/licenses/'},
          ),
          source(
            l10n.creditsFoodTitle,
            l10n.creditsFoodBody,
            links: const {
              'Open Food Facts': 'https://openfoodfacts.org',
              'ODbL': 'https://opendatacommons.org/licenses/odbl/1-0/',
            },
          ),
          AppCard(
            onTap: () => showLicensePage(context: context, applicationName: l10n.appTitle),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.creditsOpenSourceTitle, style: AppTypography.headingSm),
                      const SizedBox(height: AppSpacing.xs),
                      Text(l10n.creditsOpenSourceBody, style: AppTypography.bodyMd),
                    ],
                  ),
                ),
                const Icon(AppIcons.caretRight, color: AppColors.textTertiary),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
