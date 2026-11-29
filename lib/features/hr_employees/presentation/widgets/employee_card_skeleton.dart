import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/details/initials_avatar.dart';
import 'package:orbit/core/widgets/lists/skeleton_pill.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';

/// Placeholder with the exact layout of `EmployeeCard` (same card, avatar,
/// text lines, badge row and chevron), so the list does not jump when the
/// data arrives. Shown inside a `ShimmerScope`.
class EmployeeCardSkeleton extends StatelessWidget {
  const EmployeeCardSkeleton({super.key});

  static const double _nameWidthFactor = 0.55;
  static const double _subtitleWidthFactor = 0.4;
  static const double _statusPillWidth = 84;
  static const double _typePillWidth = 96;
  static const double _badgeIconSize = 14;
  static const double _chevronSize = 24;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;
    final badgeHeight =
        math.max(
          Responsive.adapt(_badgeIconSize),
          SkeletonText.lineHeight(context, textStyles.labelSmall),
        ) +
        AppSpacing.xxs * 2;

    return AppCard(
      child: Row(
        children: [
          ShimmerBox.circle(
            width: Responsive.adapt(InitialsAvatar.defaultSize),
          ),
          SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SkeletonText(
                  style: textStyles.titleMedium,
                  widthFactor: _nameWidthFactor,
                ),
                SkeletonText(
                  style: textStyles.bodySmall,
                  widthFactor: _subtitleWidthFactor,
                ),
                SizedBox(height: AppSpacing.xs),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: [
                    SkeletonPill(width: _statusPillWidth, height: badgeHeight),
                    SkeletonPill(width: _typePillWidth, height: badgeHeight),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.sm),
          SizedBox.square(dimension: Responsive.adapt(_chevronSize)),
        ],
      ),
    );
  }
}
