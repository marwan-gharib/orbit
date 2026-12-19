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
import 'package:orbit/core/widgets/status_badge.dart';

enum _PayrollView { line, bars, table }

/// The monthly payroll total as a line, bars or a table, with this month's
/// total and how many payslips are in each status.
class HrPayrollCard extends StatefulWidget {
  const HrPayrollCard({super.key, required this.overview});

  final DashboardOverviewEntity overview;

  @override
  State<HrPayrollCard> createState() => _HrPayrollCardState();
}

class _HrPayrollCardState extends State<HrPayrollCard> {
  _PayrollView _view = _PayrollView.line;

  @override
  Widget build(BuildContext context) {
    final t = context.t.hr.dashboard;
    final colors = context.colors;
    final textStyles = context.textStyles;
    final trend = widget.overview.payrollTrend;
    final current = trend.current;
    final labels = monthLabels(trend.months);
    final totals = [for (final v in trend.totals) v.toDouble()];
    final usable = labels.isNotEmpty && totals.length == labels.length;
    final series = [ChartSeries(name: trend.currency, color: colors.secondary)];
    String fmt(double v) => Formatters.compact(v);
    final statuses = current.statusCounts.entries
        .where((e) => e.value > 0)
        .toList();

    String statusLabel(String key) => switch (key) {
      'draft' => t.payroll.draft,
      'approved' => t.payroll.approved,
      'paid' => t.payroll.paid,
      'cancelled' => t.payroll.cancelled,
      _ => key,
    };
    AppStatus statusOf(String key) => switch (key) {
      'approved' => AppStatus.info,
      'paid' => AppStatus.success,
      'cancelled' => AppStatus.error,
      _ => AppStatus.warning,
    };

    return HrDashboardSection(
      title: t.payroll.title,
      subtitle: t.payroll.subtitle(currency: trend.currency),
      controls: [
        ViewSelector<_PayrollView>(
          selected: _view,
          onChanged: (v) => setState(() => _view = v),
          items: [
            ChipItem(
              value: _PayrollView.line,
              label: t.common.viewLine,
              icon: Icons.show_chart_rounded,
            ),
            ChipItem(
              value: _PayrollView.bars,
              label: t.common.viewBars,
              icon: Icons.bar_chart_rounded,
            ),
            ChipItem(
              value: _PayrollView.table,
              label: t.common.viewTable,
              icon: Icons.table_rows_rounded,
            ),
          ],
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            t.payroll.current,
            style: textStyles.labelMedium.copyWith(color: colors.textSecondary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          AnimatedCounter(
            value: current.total,
            formatter: (n) => Formatters.money(n.round(), trend.currency),
            style: textStyles.headlineSmall.copyWith(
              fontWeight: FontWeight.w700,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          if (statuses.isNotEmpty) ...[
            SizedBox(height: AppSpacing.sm),
            Text(
              t.payroll.statusLabel,
              style: textStyles.labelSmall.copyWith(
                color: colors.textSecondary,
              ),
            ),
            SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                for (final e in statuses)
                  StatusBadge(
                    label: t.payroll.statusCount(
                      label: statusLabel(e.key),
                      count: e.value,
                    ),
                    status: statusOf(e.key),
                  ),
              ],
            ),
          ],
          SizedBox(height: AppSpacing.lg),
          if (!usable)
            const EmptyCardNote()
          else
            ViewSwitcher(
              viewKey: _view,
              child: switch (_view) {
                _PayrollView.line => SeriesLineView(
                  labels: labels,
                  series: series,
                  values: [totals],
                  format: fmt,
                ),
                _PayrollView.bars => SeriesBarsView(
                  labels: labels,
                  series: series,
                  values: [totals],
                  format: fmt,
                ),
                _PayrollView.table => SeriesTableView(
                  labels: labels,
                  series: series,
                  values: [totals],
                  format: fmt,
                ),
              },
            ),
          if (trend.hasOtherCurrencies) ...[
            SizedBox(height: AppSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: textStyles.bodySmall.fontSize,
                  color: colors.warning,
                ),
                SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    t.payroll.otherCurrencies,
                    style: textStyles.bodySmall.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
