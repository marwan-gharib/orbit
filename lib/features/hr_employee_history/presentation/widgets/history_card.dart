import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/lists/fixed_lines_text.dart';
import 'package:orbit/features/hr_employee_history/presentation/view_models/history_view_model.dart';

/// One career change: a tinted icon for the kind of change, the employee and
/// the kind, the date, a two-line "before → after" summary and who recorded
/// it. Tapping the card opens the entry.
///
/// Keep the layout in step with `HistoryCardSkeleton`.
class HistoryCard extends StatelessWidget {
  const HistoryCard({required this.entry, required this.onTap, super.key});

  final HistoryViewModel entry;
  final VoidCallback onTap;

  static const double iconTileSize = 44;
  static const double iconSize = 24;
  static const double chevronSize = 24;
  static const int changeLines = 2;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final tile = Responsive.adapt(iconTileSize);

    return TapScale(
      haptic: HapticType.light,
      onTap: onTap,
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  width: tile,
                  height: tile,
                  decoration: BoxDecoration(
                    color: entry.typeTint,
                    borderRadius: AppRadius.borderLg,
                  ),
                  child: Icon(
                    entry.typeIcon,
                    color: entry.typeOnTint,
                    size: Responsive.adapt(iconSize),
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        entry.employeeName,
                        style: textStyles.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        entry.typeLabel,
                        style: textStyles.bodySmall.copyWith(
                          color: colors.textSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                Text(
                  entry.dateLabel,
                  style: textStyles.labelSmall.copyWith(
                    color: colors.textSecondary,
                  ),
                  maxLines: 1,
                ),
              ],
            ),
            SizedBox(height: AppSpacing.sm),
            FixedLinesText(
              entry.changeLabel,
              style: textStyles.bodyMedium,
              lines: changeLines,
            ),
            SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                Expanded(
                  child: Text(
                    entry.recordedByLabel,
                    style: textStyles.labelSmall.copyWith(
                      color: colors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: AppSpacing.xs),
                Icon(
                  Icons.chevron_right_rounded,
                  size: Responsive.adapt(chevronSize),
                  color: colors.textSecondary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
