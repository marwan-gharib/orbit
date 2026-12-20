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
import 'package:orbit/core/widgets/details/section_card.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_work_schedules/presentation/view_models/work_schedule_view_model.dart';
import 'package:orbit/features/hr_work_schedules/presentation/widgets/work_schedule_line_row.dart';

/// Body of the work schedule details screen. Keep the layout in step with
/// `WorkScheduleDetailsSkeleton`.
class WorkScheduleDetailsView extends StatelessWidget {
  const WorkScheduleDetailsView({required this.workSchedule, super.key});

  final WorkScheduleViewModel workSchedule;

  static const double headerTileSize = 64;
  static const double headerIconSize = 32;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.workSchedules.details;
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
      _Header(workSchedule: workSchedule),
      SectionCard(
        title: l.sectionSchedule,
        child: Column(
          children: [
            row(Icons.badge_outlined, l.name, workSchedule.name),
            row(Icons.public_rounded, l.timezone, workSchedule.timezone),
            row(Icons.timelapse_rounded, l.hours, workSchedule.hoursLabel),
            row(Icons.flag_outlined, l.status, workSchedule.statusLabel),
          ],
        ),
      ),
      SectionCard(
        title: l.sectionUsage,
        child: Column(
          children: [
            row(Icons.groups_rounded, l.employees, workSchedule.employeesLabel),
            row(
              Icons.description_outlined,
              l.contracts,
              workSchedule.contractsLabel,
            ),
          ],
        ),
      ),
      SectionCard(
        title: l.sectionDays,
        child: workSchedule.lines.isEmpty
            ? Text(l.noDays)
            : Column(
                children: [
                  for (final line in workSchedule.lines)
                    WorkScheduleLineRow(line: line),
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
  const _Header({required this.workSchedule});

  final WorkScheduleViewModel workSchedule;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tile = Responsive.adapt(WorkScheduleDetailsView.headerTileSize);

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
              Icons.calendar_view_week_rounded,
              color: colors.onPrimaryContainer,
              size: Responsive.adapt(WorkScheduleDetailsView.headerIconSize),
            ),
          ),
          SizedBox(height: AppSpacing.md),
          Text(
            workSchedule.name,
            style: context.textStyles.headlineSmall,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            workSchedule.timezone,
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
                label: workSchedule.statusLabel,
                status: workSchedule.statusTone,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
