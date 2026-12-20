import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/details/info_row.dart';
import 'package:orbit/core/widgets/details/link_row.dart';
import 'package:orbit/core/widgets/details/section_card.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_payrolls/presentation/view_models/payroll_view_model.dart';

/// Body of the payroll details screen. Keep the layout in step with
/// `PayrollDetailsSkeleton`.
class PayrollDetailsView extends StatelessWidget {
  const PayrollDetailsView({
    required this.payroll,
    required this.onOpenEmployee,
    super.key,
  });

  final PayrollViewModel payroll;
  final VoidCallback onOpenEmployee;

  static const double headerTileSize = 64;
  static const double headerIconSize = 32;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.payrolls.details;
    final common = t.hr.common;

    InfoRow row(
      IconData icon,
      String label,
      String value, {
      bool copy = false,
      String? masked,
    }) => InfoRow(
      icon: icon,
      label: label,
      value: value,
      maskedValue: masked,
      revealTooltip: common.show,
      hideTooltip: common.hide,
      copiedMessage: copy ? common.copied : null,
    );

    final sections = <Widget>[
      _Header(payroll: payroll),
      SectionCard(
        title: l.sectionPayroll,
        child: Column(
          children: [
            row(Icons.event_rounded, l.period, payroll.periodLabel),
            row(Icons.flag_outlined, l.status, payroll.statusLabel),
            row(
              Icons.event_available_outlined,
              l.payment,
              payroll.paymentLabel,
            ),
          ],
        ),
      ),
      SectionCard(
        title: l.sectionAmounts,
        child: Column(
          children: [
            row(
              Icons.payments_outlined,
              l.baseSalary,
              payroll.baseSalary,
              copy: true,
              masked: payroll.maskedAmount,
            ),
            row(
              Icons.add_card_outlined,
              l.allowances,
              payroll.allowances,
              copy: true,
              masked: payroll.maskedAmount,
            ),
            row(
              Icons.remove_circle_outline_rounded,
              l.deductions,
              payroll.deductions,
              copy: true,
              masked: payroll.maskedAmount,
            ),
            row(
              Icons.account_balance_wallet_outlined,
              l.netPay,
              payroll.netPay,
              copy: true,
              masked: payroll.maskedAmount,
            ),
          ],
        ),
      ),
      SectionCard(
        title: l.employee,
        child: LinkRow(
          name: payroll.employeeName,
          semanticLabel: common.viewEmployee,
          onTap: onOpenEmployee,
        ),
      ),
      SectionCard(
        title: l.sectionRecord,
        child: Column(
          children: [
            row(
              Icons.add_circle_outline_rounded,
              l.created,
              payroll.createdLabel,
            ),
          ],
        ),
      ),
    ];

    return ListView.separated(
      primary: false,
      padding: AppSpacing.page,
      itemCount: sections.length,
      separatorBuilder: (_, _) => SizedBox(height: AppSpacing.md),
      itemBuilder: (context, index) =>
          StaggeredListItem(index: index, child: sections[index]),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.payroll});

  final PayrollViewModel payroll;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tile = Responsive.adapt(PayrollDetailsView.headerTileSize);

    return AppCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: tile,
            height: tile,
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: AppRadius.borderXl,
            ),
            child: Icon(
              Icons.receipt_long_rounded,
              color: colors.onPrimaryContainer,
              size: Responsive.adapt(PayrollDetailsView.headerIconSize),
            ),
          ),
          SizedBox(height: AppSpacing.md),
          Text(
            payroll.employeeName,
            style: context.textStyles.headlineSmall,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            payroll.periodLabel,
            style: context.textStyles.bodyMedium.copyWith(
              color: colors.textSecondary,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: AppSpacing.sm),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              StatusBadge(
                label: payroll.statusLabel,
                status: payroll.statusTone,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
