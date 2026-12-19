import 'package:flutter/material.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_overview_entity.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/dashboard_insights.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/cards/hr_kpi_card.dart';

/// 2 × 2 grid: headcount, attendance, turnover and this month's payroll,
/// each with how it changed.
class HrKpiGrid extends StatelessWidget {
  const HrKpiGrid({super.key, required this.overview});

  final DashboardOverviewEntity overview;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = context.t.hr.dashboard.kpi;
    final kpis = overview.kpis;
    final payroll = kpis.payroll;

    String pct(num v) =>
        '${v.toStringAsFixed(v == v.roundToDouble() ? 0 : 1)}%';

    final cards = [
      HrKpiCard(
        icon: Icons.groups_rounded,
        accent: colors.primary,
        label: t.headcount,
        value: kpis.headcount.value,
        formatter: (n) => '${n.round()}',
        caption: t.vsLastMonth,
        deltaText: kpis.headcount.deltaMonth == null
            ? null
            : signedNumber(kpis.headcount.deltaMonth!),
        delta: kpis.headcount.deltaMonth,
        tone: deltaTone(kpis.headcount.deltaMonth, upIsGood: true),
      ),
      HrKpiCard(
        icon: Icons.event_available_rounded,
        accent: colors.success,
        label: t.attendance,
        value: kpis.attendance.rate,
        formatter: pct,
        caption: t.checkedInHint(
          checkedIn: kpis.attendance.checkedIn,
          total: kpis.attendance.totalEmployees,
        ),
        deltaText: kpis.attendance.deltaPoints == null
            ? null
            : t.deltaPoints(value: signedNumber(kpis.attendance.deltaPoints!)),
        delta: kpis.attendance.deltaPoints,
        tone: deltaTone(kpis.attendance.deltaPoints, upIsGood: true),
      ),
      HrKpiCard(
        icon: Icons.logout_rounded,
        accent: colors.warning,
        label: t.turnover,
        value: kpis.turnover.rate,
        formatter: pct,
        caption: t.exits(n: kpis.turnover.exits),
        deltaText: kpis.turnover.deltaPoints == null
            ? null
            : t.deltaPoints(value: signedNumber(kpis.turnover.deltaPoints!)),
        delta: kpis.turnover.deltaPoints,
        tone: deltaTone(kpis.turnover.deltaPoints, upIsGood: false),
      ),
      HrKpiCard(
        icon: Icons.payments_rounded,
        accent: colors.secondary,
        label: t.payroll,
        value: payroll.total,
        formatter: (n) => Formatters.compact(n),
        caption:
            '${payroll.currency} · ${t.payrollMonth(month: Formatters.monthYear(payroll.month))}',
        deltaText: payroll.deltaPercent == null
            ? null
            : t.deltaPercent(value: signedNumber(payroll.deltaPercent!)),
        delta: payroll.deltaPercent,
        tone: deltaTone(payroll.deltaPercent, upIsGood: null),
      ),
    ];

    return Column(
      children: [
        for (var row = 0; row < cards.length; row += 2) ...[
          if (row > 0) SizedBox(height: AppSpacing.md),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: cards[row]),
                SizedBox(width: AppSpacing.md),
                Expanded(child: cards[row + 1]),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
