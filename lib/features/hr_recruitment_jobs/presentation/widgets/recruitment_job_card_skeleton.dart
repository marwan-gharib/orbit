import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/lists/skeleton_pill.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';
import 'package:orbit/features/hr_recruitment_jobs/presentation/widgets/recruitment_job_card.dart';

/// Placeholder with the exact layout of `RecruitmentJobCard`.
class RecruitmentJobCardSkeleton extends StatelessWidget {
  const RecruitmentJobCardSkeleton({super.key});

  static const double _titleWidthFactor = 0.5;
  static const double _subtitleWidthFactor = 0.4;
  static const double _badgePillWidth = 72;
  static const double _row0WidthFactor = 0.6;
  static const double _row1WidthFactor = 0.7;
  static const double _row1PillWidth = 84;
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
    final iconSize = Responsive.adapt(RecruitmentJobCard.rowIconSize);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SkeletonText(
                      style: textStyles.titleMedium,
                      widthFactor: _titleWidthFactor,
                    ),
                    SkeletonText(
                      style: textStyles.bodyMedium,
                      widthFactor: _subtitleWidthFactor,
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              SkeletonPill(width: _badgePillWidth, height: badgeHeight),
            ],
          ),
          SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              ShimmerBox.circle(width: iconSize),
              SizedBox(width: AppSpacing.xs),
              Expanded(
                child: SkeletonText(
                  style: textStyles.bodySmall,
                  widthFactor: _row0WidthFactor,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              ShimmerBox.circle(width: iconSize),
              SizedBox(width: AppSpacing.xs),
              Expanded(
                child: SkeletonText(
                  style: textStyles.bodySmall,
                  widthFactor: _row1WidthFactor,
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              SkeletonPill(width: _row1PillWidth, height: badgeHeight),
              SizedBox.square(
                dimension: Responsive.adapt(RecruitmentJobCard.chevronSize),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
