import 'package:flutter/material.dart';
import '../../shared/utils/text_case.dart';
import '../theme/app_colors.dart';
import '../theme/app_icons.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import 'app_card.dart';

/// A titled card of [IconRow]s, for settings-like lists.
class RowGroup extends StatelessWidget {
  final String? title;
  final List<Widget> children;
  const RowGroup({super.key, this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Padding(
              padding: const EdgeInsets.only(left: AppSpacing.xs, bottom: AppSpacing.sm),
              child: Text(
                upperForLocale(title!, Localizations.localeOf(context).languageCode),
                style: AppTypography.overline,
              ),
            ),
          AppCard(
            padding: EdgeInsets.zero,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              child: Material(
                type: MaterialType.transparency,
                child: Column(
                  children: [
                    for (final (i, row) in children.indexed) ...[
                      if (i > 0) const Divider(height: 1, indent: 64),
                      row,
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One row: a coloured icon, a label with an optional note, and what it
/// does on the right: a current value, a switch or just the arrow.
class IconRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String? note;

  /// Current choice, shown before the arrow.
  final String? value;

  /// Replaces value and arrow, e.g. a switch.
  final Widget? trailing;
  final bool destructive;
  final VoidCallback? onTap;

  const IconRow({
    super.key,
    required this.icon,
    required this.color,
    required this.label,
    this.note,
    this.value,
    this.trailing,
    this.destructive = false,
    this.onTap,
  });

  /// A row that switches something on or off, tappable anywhere.
  factory IconRow.toggle({
    Key? key,
    required IconData icon,
    required Color color,
    required String label,
    String? note,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) =>
      IconRow(
        key: key,
        icon: icon,
        color: color,
        label: label,
        note: note,
        trailing: Switch(value: value, onChanged: onChanged),
        onTap: () => onChanged(!value),
      );

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 60),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(icon, color: color, size: 21),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: AppTypography.bodyLg.copyWith(color: destructive ? AppColors.error : null),
                    ),
                    if (note != null) Text(note!, style: AppTypography.caption),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              if (trailing != null)
                trailing!
              else ...[
                if (value != null)
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.34),
                    child: Text(
                      value!,
                      textAlign: TextAlign.end,
                      style: AppTypography.bodyMd.copyWith(color: color, fontWeight: FontWeight.w700),
                    ),
                  ),
                const SizedBox(width: AppSpacing.xs),
                const Icon(AppIcons.caretRight, size: 18, color: AppColors.textTertiary),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Picks one of [options] in a bottom sheet; null if dismissed.
Future<T?> showOptionSheet<T>(
  BuildContext context, {
  required String title,
  required Map<T, String> options,
  required T selected,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: AppColors.surface1,
    builder: (sheetContext) => SafeArea(
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.only(bottom: AppSpacing.md),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.xl, 0, AppSpacing.xl, AppSpacing.sm),
            child: Text(title, style: AppTypography.headingMd),
          ),
          for (final MapEntry(key: option, value: label) in options.entries)
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
              selected: option == selected,
              title: Text(
                label,
                style: AppTypography.bodyLg.copyWith(
                  color: option == selected ? AppColors.primary : AppColors.textPrimary,
                  fontWeight: option == selected ? FontWeight.w700 : null,
                ),
              ),
              trailing: option == selected ? const Icon(AppIcons.checkCircleFill, color: AppColors.primary) : null,
              onTap: () => Navigator.pop(sheetContext, option),
            ),
        ],
      ),
    ),
  );
}
