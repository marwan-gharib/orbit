import 'package:flutter/material.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/charts/charts.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/views/series_legend.dart';

/// Series over time as smooth lines; with more than one series a legend
/// follows. [values] holds one list per series, one value per label.
class SeriesLineView extends StatelessWidget {
  const SeriesLineView({
    super.key,
    required this.labels,
    required this.series,
    required this.values,
    required this.format,
  });

  final List<String> labels;
  final List<ChartSeries> series;
  final List<List<double>> values;
  final String Function(double value) format;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppLineChart(
          height: HrDashboardLayout.chartHeight,
          labels: labels,
          series: series,
          values: values,
          valueFormatter: format,
        ),
        if (series.length > 1) ...[
          SizedBox(height: AppSpacing.md),
          SeriesLegend(series: series),
        ],
      ],
    );
  }
}
