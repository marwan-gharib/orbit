import 'package:flutter/material.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/dashboard/animated_progress_ring.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/chart_bucket.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/dashboard_insights.dart';

/// A grid of rings, one per bucket, each showing its share of the total
/// with its name and figure underneath. Tiles share the width evenly, so the
/// grid never overflows; labels wrap.
class BucketRingsView extends StatelessWidget {
  const BucketRingsView({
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
    const columns = HrDashboardLayout.gridColumns;

    return LayoutBuilder(
      builder: (context, constraints) {
        final gap = AppSpacing.sm;
        final tileWidth =
            (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: AppSpacing.md,
          alignment: WrapAlignment.center,
          children: [
            for (final b in buckets)
              SizedBox(
                width: tileWidth,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedProgressRing(
                      fraction: shareOf(b.value, total),
                      color: b.color,
                      size: HrDashboardLayout.miniRingSize,
                      strokeWidth: HrDashboardLayout.miniRingStroke,
                      textStyle: textStyles.labelMedium.copyWith(
                        color: b.color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: AppSpacing.xs),
                    Text(
                      b.label,
                      style: textStyles.labelMedium,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      format(b.value),
                      style: textStyles.labelSmall.copyWith(
                        color: colors.textSecondary,
                      ),
                      maxLines: 1,
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
