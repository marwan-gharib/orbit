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
import 'package:orbit/features/hr_employment_contracts/presentation/view_models/contract_view_model.dart';

/// Body of the contract details screen: header, contract data, period, the
/// wage (hidden until revealed), a link to the employee and the record dates.
///
/// Keep the layout in step with `ContractDetailsSkeleton`.
class ContractDetailsView extends StatelessWidget {
  const ContractDetailsView({
    required this.contract,
    required this.onOpenEmployee,
    super.key,
  });

  final ContractViewModel contract;
  final VoidCallback onOpenEmployee;

  static const double headerTileSize = 64;
  static const double headerIconSize = 32;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.contracts.details;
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
      _Header(contract: contract),
      SectionCard(
        title: l.sectionContract,
        child: Column(
          children: [
            row(Icons.tag_rounded, l.number, contract.number, copy: true),
            row(Icons.badge_outlined, l.type, contract.typeLabel),
            row(Icons.flag_outlined, l.status, contract.statusLabel),
            row(Icons.work_outline_rounded, l.position, contract.positionTitle),
            row(Icons.schedule_rounded, l.schedule, contract.scheduleName),
          ],
        ),
      ),
      SectionCard(
        title: l.sectionPeriod,
        child: Column(
          children: [
            row(
              Icons.event_available_rounded,
              l.startDate,
              contract.startLabel,
            ),
            row(Icons.event_busy_rounded, l.endDate, contract.endLabel),
          ],
        ),
      ),
      SectionCard(
        title: l.sectionCompensation,
        child: row(
          Icons.payments_outlined,
          l.wage,
          contract.wage,
          copy: true,
          masked: contract.maskedWage,
        ),
      ),
      SectionCard(
        title: l.employee,
        child: LinkRow(
          name: contract.employeeName,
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
              contract.createdLabel,
            ),
            row(Icons.update_rounded, l.updated, contract.updatedLabel),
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
  const _Header({required this.contract});

  final ContractViewModel contract;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tile = Responsive.adapt(ContractDetailsView.headerTileSize);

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
              Icons.description_rounded,
              color: colors.onPrimaryContainer,
              size: Responsive.adapt(ContractDetailsView.headerIconSize),
            ),
          ),
          SizedBox(height: AppSpacing.md),
          Text(
            contract.number,
            style: context.textStyles.headlineSmall,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            contract.employeeName,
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
                label: contract.statusLabel,
                status: contract.statusTone,
              ),
              StatusBadge(
                label: contract.typeLabel,
                status: AppStatus.neutral,
                icon: Icons.badge_outlined,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
