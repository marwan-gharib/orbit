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

enum _Section { today, trend }

enum _TrendView { line, bars, table }

String _percentText(double v) =>
    '${v.toStringAsFixed(v == v.roundToDouble() ? 0 : 1)}%';

/// Attendance: today's breakdown (donut, bars, rings or list) or the daily
/// rate over the last days (line, bars or table).
class HrAttendanceCard extends StatefulWidget {
  const HrAttendanceCard({super.key, required this.overview});

  final DashboardOverviewEntity overview;

  @override
  State<HrAttendanceCard> createState() => _HrAttendanceCardState();
}

class _HrAttendanceCardState extends State<HrAttendanceCard> {
  _Section _section = _Section.today;
  BucketView _todayView = BucketView.donut;
  _TrendView _trendView = _TrendView.line;

  @override
  Widget build(BuildContext context) {
    final t = context.t.hr.dashboard;
    final colors = context.colors;
    final attendance = widget.overview.attendance;
    final b = attendance.breakdown;

    final buckets = [
      ChartBucket(
        label: t.attendance.present,
        value: b.present.toDouble(),
        color: colors.success,
      ),
      ChartBucket(
        label: t.attendance.late,
        value: b.late.toDouble(),
        color: colors.warning,
      ),
      ChartBucket(
        label: t.attendance.onLeave,
        value: b.onLeave.toDouble(),
        color: colors.secondary,
      ),
      ChartBucket(
        label: t.attendance.absent,
        value: b.absent.toDouble(),
        color: colors.error,
      ),
      ChartBucket(
        label: t.attendance.holiday,
        value: b.holiday.toDouble(),
        color: colors.primary,
      ),
    ];
    final days = attendance.daily;
    final labels = [for (final d in days) Formatters.dayMonth(d.date)];
    final rate = [for (final d in days) d.rate.toDouble()];
    final series = [
      ChartSeries(name: t.attendance.rate, color: colors.success),
    ];

    return HrDashboardSection(
      title: t.attendance.title,
      subtitle: t.attendance.subtitle(
        checkedIn: attendance.checkedIn,
        total: attendance.totalEmployees,
        rate: _percentText(attendance.rate.toDouble()),
      ),
      controls: [
        ViewSelector<_Section>(
          selected: _section,
          onChanged: (v) => setState(() => _section = v),
          items: [
            ChipItem(
              value: _Section.today,
              label: t.attendance.sectionToday,
              icon: Icons.today_rounded,
            ),
            ChipItem(
              value: _Section.trend,
              label: t.attendance.sectionTrend,
              icon: Icons.timeline_rounded,
            ),
          ],
        ),
        if (_section == _Section.today)
          BucketsViewSelector(
            views: const [
              BucketView.donut,
              BucketView.bars,
              BucketView.rings,
              BucketView.ranking,
            ],
            selected: _todayView,
            onChanged: (v) => setState(() => _todayView = v),
          )
        else
          ViewSelector<_TrendView>(
            selected: _trendView,
            onChanged: (v) => setState(() => _trendView = v),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (attendance.isPublicHoliday)
            Padding(
              padding: EdgeInsetsDirectional.only(bottom: AppSpacing.md),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: AppRadius.borderMd,
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.all(AppSpacing.sm),
                  child: Row(
                    children: [
                      Icon(
                        Icons.celebration_rounded,
                        color: colors.onPrimaryContainer,
                      ),
                      SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          t.attendance.holidayNotice,
                          style: context.textStyles.bodySmall.copyWith(
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          if (_section == _Section.today)
            BucketsCardBody(
              buckets: buckets,
              view: _todayView,
              keepOrder: true,
              format: (v) => '${v.round()}',
            )
          else if (days.isEmpty)
            const EmptyCardNote()
          else
            ViewSwitcher(
              viewKey: _trendView,
              child: switch (_trendView) {
                _TrendView.line => SeriesLineView(
                  labels: labels,
                  series: series,
                  values: [rate],
                  format: _percentText,
                ),
                _TrendView.bars => SeriesBarsView(
                  labels: labels,
                  series: series,
                  values: [rate],
                  format: _percentText,
                ),
                _TrendView.table => SeriesTableView(
                  labels: labels,
                  series: series,
                  values: [rate],
                  format: _percentText,
                ),
              },
            ),
        ],
      ),
    );
  }
}
