import 'package:flutter/material.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/animations/selection/selection.dart';
import 'package:orbit/core/widgets/charts/charts.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_overview_entity.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/chart_bucket.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/dashboard_insights.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/buckets_card_body.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/empty_card_note.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/hr_dashboard_section.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/view_selector.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/view_switcher.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/views/series_bars_view.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/views/series_line_view.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/views/series_table_view.dart';
import 'package:orbit/core/animations/state/animated_counter.dart';

/// The hiring pipeline: open jobs, open positions and candidates, then the
/// candidates by stage as a funnel, a donut, bars or rings.
class HrPipelineCard extends StatefulWidget {
  const HrPipelineCard({super.key, required this.overview});

  final DashboardOverviewEntity overview;

  @override
  State<HrPipelineCard> createState() => _HrPipelineCardState();
}

class _HrPipelineCardState extends State<HrPipelineCard> {
  BucketView _view = BucketView.funnel;

  @override
  Widget build(BuildContext context) {
    final t = context.t.hr.dashboard;
    final colors = context.colors;
    final data = widget.overview.hiringPipeline;
    final buckets = coloredBuckets(
      context,
      data.stages,
      unknownLabel: t.common.unknown,
    );

    return HrDashboardSection(
      title: t.pipeline.title,
      subtitle: t.pipeline.subtitle,
      controls: [
        BucketsViewSelector(
          views: const [
            BucketView.funnel,
            BucketView.donut,
            BucketView.bars,
            BucketView.rings,
          ],
          selected: _view,
          onChanged: (v) => setState(() => _view = v),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _Stat(
                    label: t.pipeline.openJobs,
                    value: data.openJobs,
                    color: colors.primary,
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _Stat(
                    label: t.pipeline.openPositions,
                    value: data.openPositions,
                    color: colors.secondary,
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _Stat(
                    label: t.pipeline.candidates,
                    value: data.candidates,
                    color: colors.success,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.lg),
          BucketsCardBody(
            buckets: buckets,
            view: _view,
            keepOrder: true,
            format: (v) => '${v.round()}',
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, required this.color});

  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: AppRadius.borderMd,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.all(AppSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedCounter(
              value: value,
              formatter: (n) => '${n.round()}',
              style: textStyles.titleMedium.copyWith(
                fontWeight: FontWeight.w700,
                color: color,
              ),
              maxLines: 1,
            ),
            Text(
              label,
              style: textStyles.labelSmall.copyWith(
                color: context.colors.textSecondary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
