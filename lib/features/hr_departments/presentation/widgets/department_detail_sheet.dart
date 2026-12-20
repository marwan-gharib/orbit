import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/details/info_row.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_departments/presentation/view_models/department_view_model.dart';

/// Read-only details of one department, shown in a bottom sheet because the
/// API has no single-item call.
class DepartmentDetailSheet extends StatelessWidget {
  const DepartmentDetailSheet({required this.department, super.key});

  final DepartmentViewModel department;

  static const double _tileSize = 48;
  static const double _tileIconSize = 24;

  /// Opens the sheet for [department].
  static Future<void> show(
    BuildContext context, {
    required DepartmentViewModel department,
  }) => AppBottomSheet.show<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => DepartmentDetailSheet(department: department),
  );

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final t = context.t;
    final l = t.hr.departments.details;
    final common = t.hr.common;
    final tile = Responsive.adapt(_tileSize);

    InfoRow row(
      IconData icon,
      String label,
      String value, {
      bool copy = false,
    }) => InfoRow(
      icon: icon,
      label: label,
      value: value,
      copiedMessage: copy ? common.copied : null,
    );

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: AppSpacing.page,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: tile,
                  height: tile,
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: AppRadius.borderLg,
                  ),
                  child: Icon(
                    Icons.apartment_rounded,
                    color: colors.onPrimaryContainer,
                    size: Responsive.adapt(_tileIconSize),
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        department.name,
                        style: textStyles.titleLarge,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        department.description,
                        style: textStyles.bodyMedium.copyWith(
                          color: colors.textSecondary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                StatusBadge(
                  label: department.statusLabel,
                  status: department.statusTone,
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            row(
              Icons.person_outline_rounded,
              l.manager,
              department.managerName,
            ),
            row(Icons.flag_outlined, l.status, department.statusLabel),
            row(
              Icons.add_circle_outline_rounded,
              l.created,
              department.createdLabel,
            ),
            row(Icons.update_rounded, l.updated, department.updatedLabel),
          ],
        ),
      ),
    );
  }
}
