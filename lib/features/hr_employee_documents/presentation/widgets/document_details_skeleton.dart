import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/details/info_row_skeleton.dart';
import 'package:orbit/core/widgets/details/link_row_skeleton.dart';
import 'package:orbit/core/widgets/details/section_card_skeleton.dart';
import 'package:orbit/core/widgets/lists/skeleton_pill.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';
import 'package:orbit/features/hr_employee_documents/presentation/widgets/document_details_view.dart';
import 'package:orbit/features/hr_employee_documents/presentation/widgets/document_download_action.dart';

/// Placeholder with the exact layout of `DocumentDetailsView`.
class DocumentDetailsSkeleton extends StatelessWidget {
  const DocumentDetailsSkeleton({super.key});

  static const double _nameWidth = 180;
  static const double _employeeWidth = 120;
  static const double _typePillWidth = 84;
  static const double _expiryPillWidth = 104;
  static const double _badgeIconSize = 14;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;
    final badgeHeight =
        math.max(
          Responsive.adapt(_badgeIconSize),
          SkeletonText.lineHeight(context, textStyles.labelSmall),
        ) +
        AppSpacing.xxs * 2;
    final tile = Responsive.adapt(DocumentDetailsView.headerTileSize);

    final header = AppCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: AppRadius.borderXl,
            child: ShimmerBox(width: tile, height: tile),
          ),
          SizedBox(height: AppSpacing.md),
          SkeletonText(
            style: textStyles.headlineSmall,
            fixedWidth: Responsive.width(_nameWidth),
            alignment: Alignment.center,
          ),
          SkeletonText(
            style: textStyles.bodyMedium,
            fixedWidth: Responsive.width(_employeeWidth),
            alignment: Alignment.center,
          ),
          SizedBox(height: AppSpacing.sm),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              SkeletonPill(width: _typePillWidth, height: badgeHeight),
              SkeletonPill(width: _expiryPillWidth, height: badgeHeight),
            ],
          ),
        ],
      ),
    );

    final sections = <Widget>[
      header,
      AppCard(
        child: ShimmerBox(
          width: double.infinity,
          height: Responsive.height(DocumentDownloadAction.buttonHeight),
        ),
      ),
      const SectionCardSkeleton(
        child: Column(children: [InfoRowSkeleton(), InfoRowSkeleton()]),
      ),
      const SectionCardSkeleton(
        child: Column(children: [InfoRowSkeleton(), InfoRowSkeleton()]),
      ),
      const SectionCardSkeleton(
        child: Column(children: [InfoRowSkeleton(), InfoRowSkeleton()]),
      ),
      const SectionCardSkeleton(child: LinkRowSkeleton()),
    ];

    return ShimmerScope(
      child: ListView.separated(
        primary: false,
        physics: const NeverScrollableScrollPhysics(),
        padding: AppSpacing.page,
        itemCount: sections.length,
        separatorBuilder: (_, _) => SizedBox(height: AppSpacing.md),
        itemBuilder: (context, index) => sections[index],
      ),
    );
  }
}
