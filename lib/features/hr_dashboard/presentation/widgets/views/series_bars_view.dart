import 'package:flutter/material.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/charts/charts.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/views/series_legend.dart';

/// Series over time as grouped bars (one group per label); with more than
/// one series a legend follows. Tap a bar for its figure.
class SeriesBarsView extends StatelessWidget {
  const SeriesBarsView({
    super.key,
    required this.labels,
    required this.series,
    required this.values,
    required this.format,
    this.groupColors,
  });

  final List<String> labels;
  final List<ChartSeries> series;
  final List<List<double>> values;
  final String Function(double value) format;

  /// Optional colour per group, for single-series charts coloured by value.
  final List<Color>? groupColors;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBarChart(
          height: HrDashboardLayout.chartHeight,
          series: series,
          valueFormatter: format,
          groups: [
            for (final (i, label) in labels.indexed)
              ChartBarGroup(
                label: label,
                values: [for (final line in values) line[i]],
                color: groupColors?[i],
              ),
          ],
        ),
        if (series.length > 1) ...[
          SizedBox(height: AppSpacing.md),
          SeriesLegend(series: series),
        ],
      ],
    );
  }
}
