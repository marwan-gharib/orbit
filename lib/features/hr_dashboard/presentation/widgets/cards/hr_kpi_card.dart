import 'package:flutter/material.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/animations/state/animated_counter.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/dashboard_insights.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/hr_delta_badge.dart';

/// One KPI tile: tinted icon, label, a value that counts up, a change badge
/// and a caption.
class HrKpiCard extends StatelessWidget {
  const HrKpiCard({
    super.key,
    required this.icon,
    required this.accent,
    required this.label,
    required this.value,
    required this.formatter,
    required this.caption,
    required this.deltaText,
    required this.delta,
    required this.tone,
  });

  final IconData icon;
  final Color accent;
  final String label;
  final num value;
  final String Function(num value) formatter;
  final String caption;
  final String? deltaText;
  final num? delta;
  final DeltaTone tone;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: HrDashboardLayout.kpiMinHeight),
      child: AppCard(
        padding: EdgeInsetsDirectional.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  width: HrDashboardLayout.kpiIconBox,
                  height: HrDashboardLayout.kpiIconBox,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.16),
                    borderRadius: AppRadius.borderMd,
                  ),
                  child: Icon(
                    icon,
                    size: HrDashboardLayout.kpiIconSize,
                    color: accent,
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    label,
                    style: textStyles.labelMedium.copyWith(
                      color: colors.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            AnimatedCounter(
              value: value,
              formatter: formatter,
              style: textStyles.titleLarge.copyWith(
                fontWeight: FontWeight.w700,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: AppSpacing.xs),
            if (deltaText != null)
              HrDeltaBadge(text: deltaText!, tone: tone, delta: delta),
            SizedBox(height: AppSpacing.xs),
            Text(
              caption,
              style: textStyles.bodySmall.copyWith(color: colors.textSecondary),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
