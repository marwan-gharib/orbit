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
import 'package:orbit/features/hr_leave/presentation/view_models/leave_request_view_model.dart';

/// Body of the leave request details screen. Keep the layout in step with
/// `LeaveRequestDetailsSkeleton`.
class LeaveRequestDetailsView extends StatelessWidget {
  const LeaveRequestDetailsView({
    required this.leaveRequest,
    required this.onOpenEmployee,
    super.key,
  });

  final LeaveRequestViewModel leaveRequest;
  final VoidCallback onOpenEmployee;

  static const double headerTileSize = 64;
  static const double headerIconSize = 32;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.leave.details;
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
      _Header(leaveRequest: leaveRequest),
      SectionCard(
        title: l.sectionRequest,
        child: Column(
          children: [
            row(Icons.beach_access_outlined, l.type, leaveRequest.typeName),
            row(Icons.event_rounded, l.period, leaveRequest.periodLabel),
            row(Icons.timelapse_rounded, l.amount, leaveRequest.amountLabel),
            row(Icons.flag_outlined, l.status, leaveRequest.statusLabel),
          ],
        ),
      ),
      SectionCard(
        title: l.sectionReview,
        child: Column(
          children: [
            row(
              Icons.verified_user_outlined,
              l.approver,
              leaveRequest.approverName,
            ),
            row(
              Icons.comment_outlined,
              l.employeeComment,
              leaveRequest.employeeComment,
            ),
            row(
              Icons.rate_review_outlined,
              l.reviewerComment,
              leaveRequest.reviewerComment,
            ),
          ],
        ),
      ),
      SectionCard(
        title: l.employee,
        child: LinkRow(
          name: leaveRequest.employeeName,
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
              leaveRequest.createdLabel,
            ),
            row(Icons.update_rounded, l.updated, leaveRequest.updatedLabel),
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
  const _Header({required this.leaveRequest});

  final LeaveRequestViewModel leaveRequest;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tile = Responsive.adapt(LeaveRequestDetailsView.headerTileSize);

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
              Icons.beach_access_rounded,
              color: colors.onPrimaryContainer,
              size: Responsive.adapt(LeaveRequestDetailsView.headerIconSize),
            ),
          ),
          SizedBox(height: AppSpacing.md),
          Text(
            leaveRequest.typeName,
            style: context.textStyles.headlineSmall,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            leaveRequest.employeeName,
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
                label: leaveRequest.statusLabel,
                status: leaveRequest.statusTone,
              ),
              StatusBadge(
                label: leaveRequest.typeCode,
                status: AppStatus.neutral,
                icon: Icons.tag_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
