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
import 'package:orbit/features/hr_employee_documents/presentation/view_models/document_view_model.dart';
import 'package:orbit/features/hr_employee_documents/presentation/widgets/document_download_action.dart';

/// Body of the document details screen: header, the download action, the
/// document data, its validity, who uploaded it and a link to the employee.
///
/// Keep the layout in step with `DocumentDetailsSkeleton`.
class DocumentDetailsView extends StatelessWidget {
  const DocumentDetailsView({
    required this.document,
    required this.onOpenEmployee,
    super.key,
  });

  final DocumentViewModel document;
  final VoidCallback onOpenEmployee;

  static const double headerTileSize = 64;
  static const double headerIconSize = 32;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.documents.details;
    final common = t.hr.common;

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

    final sections = <Widget>[
      _Header(document: document),
      AppCard(
        child: DocumentDownloadAction(
          documentId: document.id,
          documentName: document.name,
        ),
      ),
      SectionCard(
        title: l.sectionDocument,
        child: Column(
          children: [
            row(Icons.title_rounded, l.name, document.name, copy: true),
            row(document.typeIcon, l.type, document.typeLabel),
          ],
        ),
      ),
      SectionCard(
        title: l.sectionValidity,
        child: Column(
          children: [
            row(Icons.event_rounded, l.expiryDate, document.expiryDateLabel),
            row(
              Icons.hourglass_bottom_rounded,
              l.sectionValidity,
              document.expiryLabel,
            ),
          ],
        ),
      ),
      SectionCard(
        title: l.sectionUpload,
        child: Column(
          children: [
            row(
              Icons.person_outline_rounded,
              l.uploadedBy,
              document.uploadedByName,
            ),
            row(
              Icons.cloud_upload_outlined,
              l.uploadedAt,
              document.uploadedAtLabel,
            ),
          ],
        ),
      ),
      SectionCard(
        title: l.employee,
        child: LinkRow(
          name: document.employeeName,
          semanticLabel: common.viewEmployee,
          onTap: onOpenEmployee,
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
  const _Header({required this.document});

  final DocumentViewModel document;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final tile = Responsive.adapt(DocumentDetailsView.headerTileSize);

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
              document.typeIcon,
              color: colors.onPrimaryContainer,
              size: Responsive.adapt(DocumentDetailsView.headerIconSize),
            ),
          ),
          SizedBox(height: AppSpacing.md),
          Text(
            document.name,
            style: textStyles.headlineSmall,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            document.employeeName,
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
                label: document.typeLabel,
                status: AppStatus.neutral,
                icon: document.typeIcon,
              ),
              StatusBadge(
                label: document.expiryLabel,
                status: document.expiryTone,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
