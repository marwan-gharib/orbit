import 'package:flutter/material.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/charts/charts.dart';
import 'package:orbit/core/widgets/dashboard/dashboard_legend_item.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/chart_bucket.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/dashboard_insights.dart';

/// Buckets as a donut (tap a slice for its figure) with a legend showing
/// each bucket's share of the total.
class BucketDonutView extends StatelessWidget {
  const BucketDonutView({
    super.key,
    required this.buckets,
    required this.format,
  });

  final List<ChartBucket> buckets;
  final String Function(double value) format;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final total = totalOf(buckets);

    return Column(
      children: [
        AppDonutChart(
          slices: [
            for (final b in buckets)
              ChartSlice(label: b.label, value: b.value, color: b.color),
          ],
          size: HrDashboardLayout.donutSize,
          centerBuilder: (context, selected) => Padding(
            padding: EdgeInsetsDirectional.all(AppSpacing.sm),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  format(selected == null ? total : buckets[selected].value),
                  style: textStyles.titleMedium.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  selected == null
                      ? context.t.hr.dashboard.common.total
                      : buckets[selected].label,
                  style: textStyles.labelSmall.copyWith(
                    color: colors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: AppSpacing.md),
        for (final b in buckets)
          DashboardLegendItem(
            color: b.color,
            label: b.label,
            value: format(b.value),
            caption: Formatters.percent(shareOf(b.value, total)),
          ),
      ],
    );
  }
}
