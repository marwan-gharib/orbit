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
import 'package:orbit/features/hr_applicants/presentation/view_models/applicant_view_model.dart';

/// Read-only details of one applicant, shown in a bottom sheet because the
/// API has no single-item call.
class ApplicantDetailSheet extends StatelessWidget {
  const ApplicantDetailSheet({required this.applicant, this.footer, super.key});

  final ApplicantViewModel applicant;

  /// Extra content under the details (for example an action).
  final Widget? footer;

  static const double _tileSize = 48;
  static const double _tileIconSize = 24;

  /// Opens the sheet for [applicant].
  static Future<void> show(
    BuildContext context, {
    required ApplicantViewModel applicant,
    Widget? footer,
  }) => AppBottomSheet.show<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => ApplicantDetailSheet(applicant: applicant, footer: footer),
  );

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final t = context.t;
    final l = t.hr.applicants.details;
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
                    Icons.person_rounded,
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
                        applicant.fullName,
                        style: textStyles.titleLarge,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        applicant.jobTitle,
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
                  label: applicant.stageLabel,
                  status: applicant.stageTone,
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            row(
              Icons.mail_outline_rounded,
              l.email,
              applicant.email,
              copy: true,
            ),
            row(Icons.phone_outlined, l.phone, applicant.phone, copy: true),
            row(Icons.event_rounded, l.interview, applicant.interviewLabel),
            row(Icons.badge_outlined, l.hired, applicant.hiredLabel),
            row(Icons.notes_rounded, l.notes, applicant.notes),
            row(
              Icons.add_circle_outline_rounded,
              l.applied,
              applicant.createdLabel,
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
