import 'package:flutter/material.dart';

import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/features/hr_skills/presentation/view_models/skill_view_model.dart';

/// One skill: icon tile, name and a chip with its category. The name and the
/// category are clipped to one line each, so the card has one fixed height.
///
/// Keep the layout in step with `SkillCardSkeleton`.
class SkillCard extends StatelessWidget {
  const SkillCard({required this.skill, super.key});

  final SkillViewModel skill;

  static const double iconTileSize = 48;
  static const double iconSize = 26;
  static const double chipIconSize = 14;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final tile = Responsive.adapt(iconTileSize);

    return AppCard(
      child: Row(
        children: [
          Container(
            width: tile,
            height: tile,
            decoration: BoxDecoration(
              color: colors.successContainer,
              borderRadius: AppRadius.borderLg,
            ),
            child: Icon(
              Icons.psychology_rounded,
              color: colors.onSuccessContainer,
              size: Responsive.adapt(iconSize),
            ),
          ),
          SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  skill.name,
                  style: textStyles.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: AppSpacing.xs),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Container(
                    padding: EdgeInsetsDirectional.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xxs,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surfaceVariant,
                      borderRadius: AppRadius.borderFull,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.category_outlined,
                          size: Responsive.adapt(chipIconSize),
                          color: colors.textSecondary,
                        ),
                        SizedBox(width: AppSpacing.xxs),
                        Flexible(
                          child: Text(
                            skill.categoryName,
                            style: textStyles.labelSmall.copyWith(
                              color: colors.textSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
