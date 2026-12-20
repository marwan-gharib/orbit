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
import 'package:orbit/features/hr_appraisals/presentation/view_models/appraisal_view_model.dart';

/// Body of the appraisal details screen. Keep the layout in step with
/// `AppraisalDetailsSkeleton`.
class AppraisalDetailsView extends StatelessWidget {
  const AppraisalDetailsView({
    required this.appraisal,
    required this.onOpenEmployee,
    super.key,
  });

  final AppraisalViewModel appraisal;
  final VoidCallback onOpenEmployee;

  static const double headerTileSize = 64;
  static const double headerIconSize = 32;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.appraisals.details;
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
      _Header(appraisal: appraisal),
      SectionCard(
        title: l.sectionAppraisal,
        child: Column(
          children: [
            row(Icons.event_rounded, l.period, appraisal.periodLabel),
            row(Icons.flag_outlined, l.status, appraisal.statusLabel),
            row(Icons.star_rounded, l.rating, appraisal.ratingLabel),
            row(
              Icons.person_search_outlined,
              l.reviewer,
              appraisal.reviewerName,
            ),
          ],
        ),
      ),
      SectionCard(
        title: l.sectionFeedback,
        child: Column(
          children: [
            row(Icons.flag_circle_outlined, l.goals, appraisal.goals),
            row(
              Icons.record_voice_over_outlined,
              l.employeeFeedback,
              appraisal.employeeFeedback,
            ),
            row(
              Icons.supervisor_account_outlined,
              l.managerFeedback,
              appraisal.managerFeedback,
            ),
          ],
        ),
      ),
      SectionCard(
        title: l.employee,
        child: LinkRow(
          name: appraisal.employeeName,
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
              appraisal.createdLabel,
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
  const _Header({required this.appraisal});

  final AppraisalViewModel appraisal;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tile = Responsive.adapt(AppraisalDetailsView.headerTileSize);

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
              Icons.rate_review_rounded,
              color: colors.onPrimaryContainer,
              size: Responsive.adapt(AppraisalDetailsView.headerIconSize),
            ),
          ),
          SizedBox(height: AppSpacing.md),
          Text(
            appraisal.employeeName,
            style: context.textStyles.headlineSmall,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            appraisal.periodLabel,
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
                label: appraisal.statusLabel,
                status: appraisal.statusTone,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
