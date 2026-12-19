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

enum _FlowView { bars, line, net, table }

/// Hires against exits month by month (grouped bars, lines, the net change
/// or a table), with the period totals on top.
class HrHiresExitsCard extends StatefulWidget {
  const HrHiresExitsCard({super.key, required this.overview});

  final DashboardOverviewEntity overview;

  @override
  State<HrHiresExitsCard> createState() => _HrHiresExitsCardState();
}

class _HrHiresExitsCardState extends State<HrHiresExitsCard> {
  _FlowView _view = _FlowView.bars;

  @override
  Widget build(BuildContext context) {
    final t = context.t.hr.dashboard;
    final colors = context.colors;
    final data = widget.overview.hiresExits;
    final labels = monthLabels(data.months);
    final hires = [for (final v in data.hires) v.toDouble()];
    final exits = [for (final v in data.exits) v.toDouble()];
    final usable =
        labels.isNotEmpty &&
        hires.length == labels.length &&
        exits.length == labels.length;
    final net = usable
        ? [for (var i = 0; i < labels.length; i++) hires[i] - exits[i]]
        : <double>[];
    final both = [
      ChartSeries(name: t.hiresExits.hires, color: colors.success),
      ChartSeries(name: t.hiresExits.exits, color: colors.error),
    ];
    final netSeries = [
      ChartSeries(name: t.hiresExits.net, color: colors.primary),
    ];
    String fmt(double v) => '${v.round()}';

    return HrDashboardSection(
      title: t.hiresExits.title,
      subtitle: t.hiresExits.subtitle,
      controls: [
        ViewSelector<_FlowView>(
          selected: _view,
          onChanged: (v) => setState(() => _view = v),
          items: [
            ChipItem(
              value: _FlowView.bars,
              label: t.common.viewBars,
              icon: Icons.bar_chart_rounded,
            ),
            ChipItem(
              value: _FlowView.line,
              label: t.common.viewLine,
              icon: Icons.show_chart_rounded,
            ),
            ChipItem(
              value: _FlowView.net,
              label: t.common.viewNet,
              icon: Icons.swap_vert_rounded,
            ),
            ChipItem(
              value: _FlowView.table,
              label: t.common.viewTable,
              icon: Icons.table_rows_rounded,
            ),
          ],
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
                  child: _Total(
                    label: t.hiresExits.hires,
                    value: data.totals.hires,
                    color: colors.success,
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _Total(
                    label: t.hiresExits.exits,
                    value: data.totals.exits,
                    color: colors.error,
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _Total(
                    label: t.hiresExits.totalNet,
                    value: data.totals.net,
                    color: data.totals.net >= 0 ? colors.primary : colors.error,
                    signed: true,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.lg),
          if (!usable)
            const EmptyCardNote()
          else
            ViewSwitcher(
              viewKey: _view,
              child: switch (_view) {
                _FlowView.bars => SeriesBarsView(
                  labels: labels,
                  series: both,
                  values: [hires, exits],
                  format: fmt,
                ),
                _FlowView.line => SeriesLineView(
                  labels: labels,
                  series: both,
                  values: [hires, exits],
                  format: fmt,
                ),
                _FlowView.net => SeriesBarsView(
                  labels: labels,
                  series: netSeries,
                  values: [net],
                  format: (v) => signedNumber(v),
                  groupColors: [
                    for (final v in net) v >= 0 ? colors.success : colors.error,
                  ],
                ),
                _FlowView.table => SeriesTableView(
                  labels: labels,
                  series: both,
                  values: [hires, exits],
                  format: fmt,
                ),
              },
            ),
        ],
      ),
    );
  }
}

class _Total extends StatelessWidget {
  const _Total({
    required this.label,
    required this.value,
    required this.color,
    this.signed = false,
  });

  final String label;
  final int value;
  final Color color;
  final bool signed;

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
              formatter: (n) => signed ? signedNumber(n) : '${n.round()}',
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
