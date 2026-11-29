import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/lists/fixed_lines_text.dart';
import 'package:orbit/features/hr_skill_categories/presentation/view_models/skill_category_view_model.dart';

/// One skill category: icon tile, name and a two-line description. Tapping it
/// opens the skills of the category.
///
/// Keep the layout in step with `SkillCategoryCardSkeleton`.
class SkillCategoryCard extends StatelessWidget {
  const SkillCategoryCard({
    required this.category,
    required this.onTap,
    super.key,
  });

  final SkillCategoryViewModel category;
  final VoidCallback onTap;

  static const double iconTileSize = 48;
  static const double iconSize = 26;
  static const int descriptionLines = 2;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final l = context.t.hr.skillCategories;
    final tile = Responsive.adapt(iconTileSize);

    return Semantics(
      label: l.viewSkills(name: category.name),
      button: true,
      excludeSemantics: true,
      child: TapScale(
        haptic: HapticType.light,
        onTap: onTap,
        child: AppCard(
          child: Row(
            children: [
              Container(
                width: tile,
                height: tile,
                decoration: BoxDecoration(
                  color: colors.secondaryContainer,
                  borderRadius: AppRadius.borderLg,
                ),
                child: Icon(
                  Icons.category_rounded,
                  color: colors.onSecondaryContainer,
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
                      category.name,
                      style: textStyles.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    FixedLinesText(
                      category.description ?? l.noDescription,
                      style: textStyles.bodySmall.copyWith(
                        color: colors.textSecondary,
                      ),
                      lines: descriptionLines,
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              Icon(Icons.chevron_right_rounded, color: colors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}
