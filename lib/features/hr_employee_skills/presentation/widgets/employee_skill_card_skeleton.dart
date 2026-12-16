import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/lists/skeleton_pill.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';
import 'package:orbit/features/hr_employee_skills/presentation/widgets/employee_skill_card.dart';

/// Placeholder with the exact layout of `EmployeeSkillCard`.
class EmployeeSkillCardSkeleton extends StatelessWidget {
  const EmployeeSkillCardSkeleton({super.key});

  static const double _nameWidthFactor = 0.5;
  static const double _skillWidthFactor = 0.4;
  static const double _badgeWidth = 92;
  static const double _badgeIconSize = 14;
  static const double _categoryWidthFactor = 0.5;
  static const double _yearsWidth = 52;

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              ShimmerBox.circle(
                width: Responsive.adapt(EmployeeSkillCard.avatarSize),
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
                      style: textStyles.bodyMedium,
                      widthFactor: _skillWidthFactor,
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              SkeletonPill(width: _badgeWidth, height: badgeHeight),
            ],
          ),
          SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: SkeletonText(
                  style: textStyles.labelSmall,
                  widthFactor: _categoryWidthFactor,
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              SkeletonText(
                style: textStyles.labelSmall,
                fixedWidth: Responsive.width(_yearsWidth),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
