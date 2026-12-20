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
import 'package:orbit/features/hr_recruitment_jobs/presentation/view_models/recruitment_job_view_model.dart';

/// Read-only details of one recruitment job, shown in a bottom sheet because the
/// API has no single-item call.
class RecruitmentJobDetailSheet extends StatelessWidget {
  const RecruitmentJobDetailSheet({
    required this.recruitmentJob,
    this.footer,
    super.key,
  });

  final RecruitmentJobViewModel recruitmentJob;

  /// Extra content under the details (for example an action).
  final Widget? footer;

  static const double _tileSize = 48;
  static const double _tileIconSize = 24;

  /// Opens the sheet for [recruitmentJob].
  static Future<void> show(
    BuildContext context, {
    required RecruitmentJobViewModel recruitmentJob,
    Widget? footer,
  }) => AppBottomSheet.show<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => RecruitmentJobDetailSheet(
      recruitmentJob: recruitmentJob,
      footer: footer,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final t = context.t;
    final l = t.hr.recruitmentJobs.details;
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
                    Icons.campaign_rounded,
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
                        recruitmentJob.title,
                        style: textStyles.titleLarge,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        recruitmentJob.department,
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
                  label: recruitmentJob.statusLabel,
                  status: recruitmentJob.statusTone,
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            row(
              Icons.work_outline_rounded,
              l.position,
              recruitmentJob.position,
            ),
            row(
              Icons.event_seat_outlined,
              l.openings,
              recruitmentJob.openingsLabel,
            ),
            row(
              Icons.person_outline_rounded,
              l.recruiter,
              recruitmentJob.recruiter,
            ),
            row(
              Icons.people_alt_outlined,
              l.applicants,
              recruitmentJob.applicantsLabel,
            ),
            row(
              Icons.event_available_rounded,
              l.opened,
              recruitmentJob.openedLabel,
            ),
            row(Icons.event_busy_rounded, l.closed, recruitmentJob.closedLabel),
            row(Icons.notes_rounded, l.description, recruitmentJob.description),
            row(
              Icons.add_circle_outline_rounded,
              l.created,
              recruitmentJob.createdLabel,
            ),
            if (footer case final footer?) ...[
              SizedBox(height: AppSpacing.md),
              footer,
            ],
          ],
        ),
      ),
    );
  }
}
