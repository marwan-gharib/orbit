import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_employee_documents/presentation/view_models/document_view_model.dart';
import 'package:orbit/features/hr_employee_documents/presentation/widgets/document_download_button.dart';
import 'package:orbit/features/hr_employee_documents/presentation/widgets/document_download_progress.dart';

/// One document in the list: type icon, name, type and employee, expiry
/// badge, upload date and the download button (a progress bar slides open
/// below while it downloads). Tapping the card opens the document.
///
/// Keep the layout in step with `DocumentCardSkeleton`.
class DocumentCard extends StatelessWidget {
  const DocumentCard({required this.document, required this.onTap, super.key});

  final DocumentViewModel document;
  final VoidCallback onTap;

  static const double iconTileSize = 44;
  static const double iconSize = 24;
  static const double chevronSize = 24;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final tile = Responsive.adapt(iconTileSize);

    return TapScale(
      haptic: HapticType.light,
      onTap: onTap,
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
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
                    document.typeIcon,
                    color: colors.onPrimaryContainer,
                    size: Responsive.adapt(iconSize),
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        document.name,
                        style: textStyles.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '${document.typeLabel} · ${document.employeeName}',
                        style: textStyles.bodySmall.copyWith(
                          color: colors.textSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.xs),
                DocumentDownloadButton(
                  documentId: document.id,
                  documentName: document.name,
                ),
              ],
            ),
            SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                StatusBadge(
                  label: document.expiryLabel,
                  status: document.expiryTone,
                ),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    document.uploadedOnLabel,
                    style: textStyles.labelSmall.copyWith(
                      color: colors.textSecondary,
                    ),
                    textAlign: TextAlign.end,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: AppSpacing.xs),
                Icon(
                  Icons.chevron_right_rounded,
                  size: Responsive.adapt(chevronSize),
                  color: colors.textSecondary,
                ),
              ],
            ),
            DocumentDownloadProgress(documentId: document.id),
          ],
        ),
      ),
    );
  }
}
