import 'package:flutter/material.dart';
import 'package:orbit/core/animations/selection/selection.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/chart_bucket.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/dashboard_insights.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/empty_card_note.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/view_selector.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/view_switcher.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/views/bucket_bars_view.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/views/bucket_donut_view.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/views/bucket_funnel_view.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/views/bucket_rings_view.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/views/bucket_ranking_view.dart';

/// The ways a set of buckets can be drawn.
enum BucketView { donut, bars, ranking, funnel, rings }

/// The chip row of [views] plus the chosen view of [buckets]. The parent
/// owns [selected] so each card keeps its own choice.
class BucketsViewSelector extends StatelessWidget {
  const BucketsViewSelector({
    super.key,
    required this.views,
    required this.selected,
    required this.onChanged,
  });

  final List<BucketView> views;
  final BucketView selected;
  final ValueChanged<BucketView> onChanged;

  @override
  Widget build(BuildContext context) {
    final t = context.t.hr.dashboard.common;
    return ViewSelector<BucketView>(
      selected: selected,
      onChanged: onChanged,
      items: [
        for (final view in views)
          ChipItem(
            value: view,
            label: switch (view) {
              BucketView.donut => t.viewDonut,
              BucketView.bars => t.viewBars,
              BucketView.ranking => t.viewList,
              BucketView.funnel => t.viewFunnel,
              BucketView.rings => t.viewRings,
            },
            icon: switch (view) {
              BucketView.donut => Icons.donut_large_rounded,
              BucketView.bars => Icons.bar_chart_rounded,
              BucketView.ranking => Icons.format_list_numbered_rounded,
              BucketView.funnel => Icons.filter_alt_rounded,
              BucketView.rings => Icons.radio_button_checked_rounded,
            },
          ),
      ],
    );
  }
}

/// The body of a buckets card: the chosen view with a cross-fade, or the
/// "no data" note when every bucket is empty.
class BucketsCardBody extends StatelessWidget {
  const BucketsCardBody({
    super.key,
    required this.buckets,
    required this.view,
    required this.format,
    this.keepOrder = false,
  });

  final List<ChartBucket> buckets;
  final BucketView view;
  final String Function(double value) format;

  /// True when the order is meaningful (funnel stages), so the bar chart
  /// does not regroup the tail into "Others".
  final bool keepOrder;

  @override
  Widget build(BuildContext context) {
    if (buckets.isEmpty || totalOf(buckets) <= 0) return const EmptyCardNote();

    final bars = keepOrder
        ? buckets
        : topBuckets(
            buckets,
            HrDashboardLayout.maxBars,
            otherLabel: context.t.hr.dashboard.common.others,
            otherColor: context.colors.textSecondary,
          );

    return ViewSwitcher(
      viewKey: view,
      child: switch (view) {
        BucketView.donut => BucketDonutView(buckets: bars, format: format),
        BucketView.bars => BucketBarsView(buckets: bars, format: format),
        BucketView.ranking => BucketRankingView(
          buckets: buckets,
          format: format,
        ),
        BucketView.funnel => BucketFunnelView(buckets: buckets, format: format),
        BucketView.rings => BucketRingsView(buckets: buckets, format: format),
      },
    );
  }
}
