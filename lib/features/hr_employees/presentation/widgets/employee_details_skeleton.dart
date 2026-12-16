import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/details/info_row_skeleton.dart';
import 'package:orbit/core/widgets/details/section_card_skeleton.dart';
import 'package:orbit/core/widgets/lists/skeleton_pill.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';
import 'package:orbit/features/hr_employees/presentation/models/employee_related_section.dart';
import 'package:orbit/features/hr_employees/presentation/widgets/employee_details_view.dart';

/// Placeholder with the exact layout of `EmployeeDetailsView`: same header
/// card, same three sections with the same number of rows.
class EmployeeDetailsSkeleton extends StatelessWidget {
  const EmployeeDetailsSkeleton({super.key});

  static const double _nameWidth = 180;
  static const double _roleWidth = 120;
  static const double _statusPillWidth = 84;
  static const double _typePillWidth = 96;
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

    final header = AppCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ShimmerBox.circle(
            width: Responsive.adapt(EmployeeDetailsView.avatarSize),
          ),
          SizedBox(height: AppSpacing.md),
          SkeletonText(
            style: textStyles.headlineSmall,
            fixedWidth: Responsive.width(_nameWidth),
            alignment: Alignment.center,
          ),
          SkeletonText(
            style: textStyles.bodyMedium,
            fixedWidth: Responsive.width(_roleWidth),
            alignment: Alignment.center,
          ),
          SizedBox(height: AppSpacing.sm),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              SkeletonPill(width: _statusPillWidth, height: badgeHeight),
              SkeletonPill(width: _typePillWidth, height: badgeHeight),
            ],
          ),
        ],
      ),
    );

    final sections = <Widget>[
      header,
      const SectionCardSkeleton(
        child: Column(children: [InfoRowSkeleton(), InfoRowSkeleton()]),
      ),
      const SectionCardSkeleton(
        child: Column(
          children: [
            InfoRowSkeleton(),
            InfoRowSkeleton(),
            InfoRowSkeleton(),
            InfoRowSkeleton(),
          ],
        ),
      ),
      const SectionCardSkeleton(
        child: Column(
          children: [
            InfoRowSkeleton(),
            InfoRowSkeleton(hasTrailingAction: true),
          ],
        ),
      ),
      SectionCardSkeleton(
        child: Column(
          children: [
            for (final _ in EmployeeRelatedSection.values)
              _RelatedRowSkeleton(textStyle: textStyles.bodyLarge),
          ],
        ),
      ),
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

class _RelatedRowSkeleton extends StatelessWidget {
  const _RelatedRowSkeleton({required this.textStyle});

  final TextStyle textStyle;

  static const double _labelWidthFactor = 0.4;
  static const double _chevronSize = 24;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: kMinInteractiveDimension),
    child: Row(
      children: [
        ShimmerBox.circle(
          width: Responsive.adapt(EmployeeDetailsView.relatedIconSize),
        ),
        SizedBox(width: AppSpacing.md),
        Expanded(
          child: SkeletonText(style: textStyle, widthFactor: _labelWidthFactor),
        ),
        SizedBox.square(dimension: Responsive.adapt(_chevronSize)),
      ],
    ),
  );
}
