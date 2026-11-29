import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';
import 'package:orbit/features/hr_skill_categories/presentation/widgets/skill_category_card.dart';

/// Placeholder with the exact layout of `SkillCategoryCard`.
class SkillCategoryCardSkeleton extends StatelessWidget {
  const SkillCategoryCardSkeleton({super.key});

  static const double _nameWidthFactor = 0.5;
  static const double _descriptionWidthFactor = 0.85;
  static const double _descriptionTailWidthFactor = 0.55;
  static const double _chevronSize = 24;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;
    final tile = Responsive.adapt(SkillCategoryCard.iconTileSize);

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
                SkeletonText(
                  style: textStyles.bodySmall,
                  widthFactor: _descriptionWidthFactor,
                ),
                SkeletonText(
                  style: textStyles.bodySmall,
                  widthFactor: _descriptionTailWidthFactor,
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
