import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/lists/skeleton_pill.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/widgets/contract_card.dart';

/// Placeholder with the exact layout of `ContractCard`.
class ContractCardSkeleton extends StatelessWidget {
  const ContractCardSkeleton({super.key});

  static const double _numberWidthFactor = 0.5;
  static const double _employeeWidthFactor = 0.4;
  static const double _statusPillWidth = 72;
  static const double _typePillWidth = 84;
  static const double _positionWidthFactor = 0.6;
  static const double _periodWidthFactor = 0.7;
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
    final iconSize = Responsive.adapt(ContractCard.rowIconSize);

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
                      widthFactor: _numberWidthFactor,
                    ),
                    SkeletonText(
                      style: textStyles.bodyMedium,
                      widthFactor: _employeeWidthFactor,
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              SkeletonPill(width: _statusPillWidth, height: badgeHeight),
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
                  widthFactor: _positionWidthFactor,
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              SkeletonPill(width: _typePillWidth, height: badgeHeight),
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
                  widthFactor: _periodWidthFactor,
                ),
              ),
              SizedBox.square(
                dimension: Responsive.adapt(ContractCard.chevronSize),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
