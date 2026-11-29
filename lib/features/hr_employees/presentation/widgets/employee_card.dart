import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/details/initials_avatar.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_employees/presentation/view_models/employee_view_model.dart';

/// One employee in the directory list: avatar, name, role line and the
/// status / employment type badges. Every text is clipped or wraps, so the
/// card fits any width and font scale.
///
/// Keep the layout in step with `EmployeeCardSkeleton`.
class EmployeeCard extends StatelessWidget {
  const EmployeeCard({required this.employee, required this.onTap, super.key});

  final EmployeeViewModel employee;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final common = context.t.hr.common;

    final subtitle = [
      employee.roleName,
      employee.employeeCode,
    ].whereType<String>().join(' · ');

    return TapScale(
      haptic: HapticType.light,
      onTap: onTap,
      child: AppCard(
        child: Row(
          children: [
            InitialsAvatar(name: employee.fullName),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    employee.fullName,
                    style: textStyles.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    subtitle.isEmpty ? common.notProvided : subtitle,
                    style: textStyles.bodySmall.copyWith(
                      color: colors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: AppSpacing.xs),
                  Wrap(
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
            ),
            SizedBox(width: AppSpacing.sm),
            Icon(Icons.chevron_right_rounded, color: colors.textSecondary),
          ],
        ),
      ),
    );
  }
}
