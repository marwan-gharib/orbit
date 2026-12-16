import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/details/info_row.dart';
import 'package:orbit/core/widgets/details/initials_avatar.dart';
import 'package:orbit/core/widgets/details/section_card.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_employees/presentation/models/employee_related_section.dart';
import 'package:orbit/features/hr_employees/presentation/view_models/employee_view_model.dart';

/// Body of the employee details screen: a header card and the contact,
/// employment and personal sections. Every row is always shown (a missing
/// value reads "Not provided"), and the national id is masked until revealed.
///
/// Keep the layout in step with `EmployeeDetailsSkeleton`.
class EmployeeDetailsView extends StatelessWidget {
  const EmployeeDetailsView({
    required this.employee,
    required this.onOpenRelated,
    super.key,
  });

  static const double avatarSize = 72;
  static const double relatedIconSize = 24;

  final EmployeeViewModel employee;

  /// Called when the user opens one of the related lists.
  final ValueChanged<EmployeeRelatedSection> onOpenRelated;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.employees.details;
    final common = t.hr.common;

    InfoRow row(IconData icon, String label, String? value, {String? masked}) =>
        InfoRow(
          icon: icon,
          label: label,
          value: value ?? common.notProvided,
          maskedValue: value == null ? null : masked,
          revealTooltip: common.show,
          hideTooltip: common.hide,
          copiedMessage: value == null ? null : common.copied,
        );

    final sections = <Widget>[
      _Header(employee: employee),
      SectionCard(
        title: l.sectionContact,
        child: Column(
          children: [
            row(Icons.mail_outline_rounded, l.workEmail, employee.workEmail),
            row(Icons.phone_outlined, l.phone, employee.phone),
          ],
        ),
      ),
      SectionCard(
        title: l.sectionEmployment,
        child: Column(
          children: [
            row(Icons.tag_rounded, l.employeeCode, employee.employeeCode),
            row(Icons.work_outline_rounded, l.role, employee.roleName),
            row(Icons.schedule_rounded, l.type, employee.typeLabel),
            row(Icons.event_rounded, l.hireDate, employee.hireDateLabel),
          ],
        ),
      ),
      SectionCard(
        title: l.sectionPersonal,
        child: Column(
          children: [
            row(Icons.person_outline_rounded, l.gender, employee.genderLabel),
            row(
              Icons.badge_outlined,
              l.nationalId,
              employee.nationalId,
              masked: employee.maskedNationalId,
            ),
          ],
        ),
      ),
      SectionCard(
        title: l.sectionRelated,
        child: Column(
          children: [
            for (final section in EmployeeRelatedSection.values)
              _RelatedRow(
                section: section,
                label: section.label(t),
                onTap: () => onOpenRelated(section),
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
  const _Header({required this.employee});

  final EmployeeViewModel employee;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;

    return AppCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InitialsAvatar(
            name: employee.fullName,
            size: EmployeeDetailsView.avatarSize,
          ),
          SizedBox(height: AppSpacing.md),
          Text(
            employee.fullName,
            style: textStyles.headlineSmall,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            employee.roleName ?? context.t.hr.common.notProvided,
            style: textStyles.bodyMedium.copyWith(color: colors.textSecondary),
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
                label: employee.statusLabel,
                status: employee.statusTone,
              ),
              StatusBadge(
                label: employee.typeLabel,
                status: AppStatus.neutral,
                icon: Icons.work_outline_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RelatedRow extends StatelessWidget {
  const _RelatedRow({
    required this.section,
    required this.label,
    required this.onTap,
  });

  final EmployeeRelatedSection section;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: kMinInteractiveDimension,
          ),
          child: Row(
            children: [
              Icon(
                section.icon,
                size: Responsive.adapt(EmployeeDetailsView.relatedIconSize),
                color: colors.primary,
              ),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  label,
                  style: context.textStyles.bodyLarge,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: colors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}
