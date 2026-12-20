import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/lists/skeleton_pill.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';
import 'package:orbit/features/hr_leave/presentation/widgets/leave_balance_card.dart';

/// Placeholder with the exact layout of `LeaveBalanceCard`.
class LeaveBalanceCardSkeleton extends StatelessWidget {
  const LeaveBalanceCardSkeleton({super.key});

  static const double _nameWidthFactor = 0.5;
  static const double _codePillWidth = 56;
  static const double _statWidthFactor = 0.7;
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

    Widget stat() => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SkeletonText(
            style: textStyles.titleSmall,
            widthFactor: _statWidthFactor,
          ),
          SkeletonText(
            style: textStyles.labelSmall,
            widthFactor: _statWidthFactor,
          ),
        ],
      ),
    );

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: SkeletonText(
                  style: textStyles.titleMedium,
                  widthFactor: _nameWidthFactor,
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              SkeletonPill(width: _codePillWidth, height: badgeHeight),
            ],
          ),
          SizedBox(height: AppSpacing.sm),
          ShimmerBox(height: Responsive.adapt(LeaveBalanceCard.barHeight)),
          SizedBox(height: AppSpacing.sm),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [stat(), stat(), stat(), stat()],
          ),
        ],
      ),
    );
  }
}
