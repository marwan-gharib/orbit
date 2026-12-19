import 'package:flutter/material.dart';
import 'package:orbit/core/animations/state/progress_driver.dart';
import 'package:orbit/core/animations/tokens/app_curves.dart';
import 'package:orbit/core/animations/tokens/app_durations.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/chart_bucket.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/dashboard_insights.dart';

/// Buckets ranked from the biggest, each with a rank badge, its figure and a
/// bar that fills in one after another. Long names wrap to two lines.
class BucketRankingView extends StatelessWidget {
  const BucketRankingView({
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
    final ranked = [...buckets]..sort((a, b) => b.value.compareTo(a.value));
    final top = ranked.isEmpty ? 0.0 : ranked.first.value;
    final total = totalOf(ranked);

    return Column(
      children: [
        for (final (i, b) in ranked.indexed)
          Padding(
            padding: EdgeInsetsDirectional.only(
              bottom: i < ranked.length - 1 ? AppSpacing.md : 0,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: HrDashboardLayout.rankBadge,
                  height: HrDashboardLayout.rankBadge,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: b.color.withValues(alpha: 0.16),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${i + 1}',
                    style: textStyles.labelSmall.copyWith(
                      color: b.color,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              b.label,
                              style: textStyles.bodyMedium,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(width: AppSpacing.sm),
                          Text(
                            '${format(b.value)} · ${Formatters.percent(shareOf(b.value, total))}',
                            style: textStyles.bodySmall.copyWith(
                              fontWeight: FontWeight.w600,
                              color: colors.textSecondary,
                            ),
                            maxLines: 1,
                          ),
                        ],
                      ),
                      SizedBox(height: AppSpacing.xs),
                      ProgressDriver(
                        duration: AppDurations.extraSlow,
                        active: true,
                        delayFraction: (i * 0.06).clamp(0.0, 0.5),
                        builder: (context, progress, _) => DecoratedBox(
                          decoration: BoxDecoration(
                            color: colors.surfaceContainerHighest,
                            borderRadius: AppRadius.borderFull,
                          ),
                          child: SizedBox(
                            height: HrDashboardLayout.barTrackHeight,
                            child: FractionallySizedBox(
                              alignment: AlignmentDirectional.centerStart,
                              widthFactor:
                                  (shareOf(b.value, top) *
                                          AppCurves.standard.transform(
                                            progress,
                                          ))
                                      .clamp(0.0, 1.0),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: b.color,
                                  borderRadius: AppRadius.borderFull,
                                ),
                              ),
                            ),
                          ),
                        ),
                        child: const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
