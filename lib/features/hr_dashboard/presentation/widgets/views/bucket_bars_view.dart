import 'package:flutter/material.dart';
import 'package:orbit/core/widgets/charts/charts.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/chart_bucket.dart';

/// One bar per bucket in the bucket's colour; tap a bar for its figure.
class BucketBarsView extends StatelessWidget {
  const BucketBarsView({
    super.key,
    required this.buckets,
    required this.format,
  });

  final List<ChartBucket> buckets;
  final String Function(double value) format;

  @override
  Widget build(BuildContext context) {
    return AppBarChart(
      height: HrDashboardLayout.chartHeight,
      valueFormatter: format,
      series: [ChartSeries(name: '', color: buckets.first.color)],
      groups: [
        for (final b in buckets)
          ChartBarGroup(label: b.label, values: [b.value], color: b.color),
      ],
    );
  }
}
