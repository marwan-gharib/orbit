import 'package:flutter/material.dart';
import 'package:orbit/core/animations/state/progress_driver.dart';
import 'package:orbit/core/animations/tokens/app_curves.dart';
import 'package:orbit/core/animations/tokens/app_durations.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/chart_bucket.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/dashboard_insights.dart';

/// One centred bar per bucket (in the given order) whose width follows its
/// figure, so stages read as a funnel. Bars widen one after another.
class BucketFunnelView extends StatelessWidget {
  const BucketFunnelView({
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
    final max = buckets.fold<double>(0, (m, b) => b.value > m ? b.value : m);

    return Column(
      children: [
        for (final (i, b) in buckets.indexed)
          Padding(
            padding: EdgeInsetsDirectional.only(
              bottom: i < buckets.length - 1 ? AppSpacing.md : 0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        b.label,
                        style: textStyles.bodyMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: AppSpacing.sm),
                    Text(
                      format(b.value),
                      style: textStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                    ),
                  ],
                ),
                SizedBox(height: AppSpacing.xs),
                ProgressDriver(
                  duration: AppDurations.extraSlow,
                  active: true,
                  delayFraction: (i * 0.1).clamp(0.0, 0.5),
                  builder: (context, progress, _) => DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerHighest,
                      borderRadius: AppRadius.borderFull,
                    ),
                    child: SizedBox(
                      height: HrDashboardLayout.funnelBarHeight,
                      child: FractionallySizedBox(
                        alignment: Alignment.center,
                        widthFactor:
                            (shareOf(b.value, max) *
                                    AppCurves.standard.transform(progress))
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
    );
  }
}
