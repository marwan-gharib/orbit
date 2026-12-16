import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/lists/skeleton_pill.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';
import 'package:orbit/features/hr_skills/presentation/widgets/skill_card.dart';

/// Placeholder with the exact layout of `SkillCard`.
class SkillCardSkeleton extends StatelessWidget {
  const SkillCardSkeleton({super.key});

  static const double _nameWidthFactor = 0.5;
  static const double _chipWidth = 110;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;
    final tile = Responsive.adapt(SkillCard.iconTileSize);
    final chipHeight =
        math.max(
          Responsive.adapt(SkillCard.chipIconSize),
          SkeletonText.lineHeight(context, textStyles.labelSmall),
        ) +
        AppSpacing.xxs * 2;

    return AppCard(
      child: Row(
        children: [
          ClipRRect(
            borderRadius: AppRadius.borderLg,
            child: ShimmerBox(width: tile, height: tile),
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
                SizedBox(height: AppSpacing.xs),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: SkeletonPill(width: _chipWidth, height: chipHeight),
                ),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.sm),
          SizedBox.square(dimension: Responsive.adapt(SkillCard.chevronSize)),
        ],
      ),
    );
  }
}
