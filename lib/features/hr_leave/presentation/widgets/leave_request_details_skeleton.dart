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
import 'package:orbit/features/hr_leave/presentation/widgets/leave_request_details_view.dart';

/// Placeholder with the exact layout of `LeaveRequestDetailsView`.
class LeaveRequestDetailsSkeleton extends StatelessWidget {
  const LeaveRequestDetailsSkeleton({super.key});

  static const double _titleWidthFactor = 0.6;
  static const double _subtitleWidthFactor = 0.4;
  static const double _badge0Width = 72;
  static const double _badge1Width = 84;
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
    final tile = Responsive.adapt(LeaveRequestDetailsView.headerTileSize);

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
            widthFactor: _titleWidthFactor,
            alignment: Alignment.center,
          ),
          SkeletonText(
            style: textStyles.bodyMedium,
            widthFactor: _subtitleWidthFactor,
            alignment: Alignment.center,
          ),
          SizedBox(height: AppSpacing.sm),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              SkeletonPill(width: _badge0Width, height: badgeHeight),
              SkeletonPill(width: _badge1Width, height: badgeHeight),
            ],
          ),
        ],
      ),
    );

    final sections = <Widget>[
      header,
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
          children: [InfoRowSkeleton(), InfoRowSkeleton(), InfoRowSkeleton()],
        ),
      ),
      const SectionCardSkeleton(child: LinkRowSkeleton()),
      const SectionCardSkeleton(
        child: Column(children: [InfoRowSkeleton(), InfoRowSkeleton()]),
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
