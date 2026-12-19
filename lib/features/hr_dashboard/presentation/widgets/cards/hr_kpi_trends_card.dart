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
import 'package:orbit/features/hr_dashboard/presentation/pure/dashboard_insights.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/empty_card_note.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/hr_dashboard_section.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/view_selector.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/view_switcher.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/views/series_bars_view.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/views/series_line_view.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/views/series_table_view.dart';

enum _Metric { headcount, attendance, payroll }

enum _TrendView { line, bars, table }

/// How a KPI moved over the period, as a line, bars or a table; the chips
/// pick the KPI.
class HrKpiTrendsCard extends StatefulWidget {
  const HrKpiTrendsCard({super.key, required this.overview});

  final DashboardOverviewEntity overview;

  @override
  State<HrKpiTrendsCard> createState() => _HrKpiTrendsCardState();
}

class _HrKpiTrendsCardState extends State<HrKpiTrendsCard> {
  _Metric _metric = _Metric.headcount;
  _TrendView _view = _TrendView.line;

  @override
  Widget build(BuildContext context) {
    final t = context.t.hr.dashboard;
    final colors = context.colors;
    final overview = widget.overview;

    final (labels, values, color, format) = switch (_metric) {
      _Metric.headcount => (
        monthLabels(overview.hiresExits.months),
        [for (final v in overview.kpis.headcount.series) v.toDouble()],
        colors.primary,
        (double v) => '${v.round()}',
      ),
      _Metric.attendance => (
        [
          for (final d in overview.attendance.daily)
            Formatters.dayMonth(d.date),
        ],
        [for (final v in overview.kpis.attendance.series) v.toDouble()],
        colors.success,
        (double v) => '${v.toStringAsFixed(v == v.roundToDouble() ? 0 : 1)}%',
      ),
      _Metric.payroll => (
        monthLabels(overview.payrollTrend.months),
        [for (final v in overview.kpis.payroll.series) v.toDouble()],
        colors.secondary,
        (double v) => Formatters.compact(v),
      ),
    };
    // A series without a label for every point cannot be drawn.
    final usable = values.isNotEmpty && values.length == labels.length;
    final series = [
      ChartSeries(
        name: switch (_metric) {
          _Metric.headcount => t.trends.metricHeadcount,
          _Metric.attendance => t.trends.metricAttendance,
          _Metric.payroll => t.trends.metricPayroll,
        },
        color: color,
      ),
    ];

    return HrDashboardSection(
      title: t.trends.title,
      subtitle: t.trends.subtitle,
      controls: [
        ViewSelector<_Metric>(
          selected: _metric,
          onChanged: (v) => setState(() => _metric = v),
          items: [
            ChipItem(
              value: _Metric.headcount,
              label: t.trends.metricHeadcount,
              icon: Icons.groups_rounded,
            ),
            ChipItem(
              value: _Metric.attendance,
              label: t.trends.metricAttendance,
              icon: Icons.event_available_rounded,
            ),
            ChipItem(
              value: _Metric.payroll,
              label: t.trends.metricPayroll,
              icon: Icons.payments_rounded,
            ),
          ],
        ),
        ViewSelector<_TrendView>(
          selected: _view,
          onChanged: (v) => setState(() => _view = v),
          items: [
            ChipItem(
              value: _TrendView.line,
              label: t.common.viewLine,
              icon: Icons.show_chart_rounded,
            ),
            ChipItem(
              value: _TrendView.bars,
              label: t.common.viewBars,
              icon: Icons.bar_chart_rounded,
            ),
            ChipItem(
              value: _TrendView.table,
              label: t.common.viewTable,
              icon: Icons.table_rows_rounded,
            ),
          ],
        ),
      ],
      child: !usable
          ? const EmptyCardNote()
          : ViewSwitcher(
              viewKey: '$_metric-$_view',
              child: switch (_view) {
                _TrendView.line => SeriesLineView(
                  labels: labels,
                  series: series,
                  values: [values],
                  format: format,
                ),
                _TrendView.bars => SeriesBarsView(
                  labels: labels,
                  series: series,
                  values: [values],
                  format: format,
                ),
                _TrendView.table => SeriesTableView(
                  labels: labels,
                  series: series,
                  values: [values],
                  format: format,
                ),
              },
            ),
    );
  }
}
