import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/lists/skeleton_pill.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';
import 'package:orbit/features/hr_attendance/presentation/widgets/attendance_card.dart';

/// Placeholder with the exact layout of the collapsed `AttendanceCard`.
class AttendanceCardSkeleton extends StatelessWidget {
  const AttendanceCardSkeleton({super.key});

  static const double _nameWidthFactor = 0.5;
  static const double _dateWidthFactor = 0.35;
  static const double _badgeWidth = 76;
  static const double _badgeIconSize = 14;
  static const double _labelWidthFactor = 0.4;
  static const double _valueWidthFactor = 0.6;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;
    final badgeHeight =
        math.max(
          Responsive.adapt(_badgeIconSize),
          SkeletonText.lineHeight(context, textStyles.labelSmall),
        ) +
        AppSpacing.xxs * 2;

    Widget metric() => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        SkeletonText(
          style: textStyles.labelSmall,
          widthFactor: _labelWidthFactor,
        ),
        SkeletonText(
          style: textStyles.bodyMedium,
          widthFactor: _valueWidthFactor,
        ),
      ],
    );

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              ShimmerBox.circle(
                width: Responsive.adapt(AttendanceCard.avatarSize),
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
                      widthFactor: _dateWidthFactor,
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
              Expanded(child: metric()),
              Expanded(child: metric()),
            ],
          ),
          SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Expanded(child: metric()),
              Expanded(child: metric()),
            ],
          ),
        ],
      ),
    );
  }
}
