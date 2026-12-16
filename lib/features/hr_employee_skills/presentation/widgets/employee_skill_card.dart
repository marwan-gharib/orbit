import 'package:flutter/material.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/details/initials_avatar.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_employee_skills/presentation/view_models/employee_skill_view_model.dart';

/// One employee's skill: who, which skill, a level badge with a progress bar,
/// the skill's category and the years of experience.
///
/// Keep the layout in step with `EmployeeSkillCardSkeleton`.
class EmployeeSkillCard extends StatelessWidget {
  const EmployeeSkillCard({required this.skill, super.key});

  final EmployeeSkillViewModel skill;

  static const double avatarSize = 40;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              InitialsAvatar(name: skill.employeeName, size: avatarSize),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      skill.employeeName,
                      style: textStyles.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      skill.skillName,
                      style: textStyles.bodyMedium.copyWith(
                        color: colors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              StatusBadge(label: skill.levelLabel, status: skill.levelTone),
            ],
          ),
          SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: Text(
                  skill.categoryName,
                  style: textStyles.labelSmall.copyWith(
                    color: colors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              Text(
                skill.yearsLabel,
                style: textStyles.labelSmall.copyWith(
                  color: colors.textSecondary,
                ),
                maxLines: 1,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
