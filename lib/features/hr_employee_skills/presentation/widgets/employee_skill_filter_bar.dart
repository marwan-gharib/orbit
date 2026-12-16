import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/features/hr_employee_skills/domain/entities/skill_level.dart';
import 'package:orbit/features/hr_employee_skills/presentation/mappers/employee_skill_labels.dart';
import 'package:orbit/features/hr_employee_skills/presentation/widgets/employee_skill_years_counter.dart';

/// Header of the employee skills list: a scrollable row of level chips
/// ("All" first) and the years-of-experience counter beside it.
class EmployeeSkillFilterBar extends StatelessWidget {
  const EmployeeSkillFilterBar({
    required this.level,
    required this.years,
    required this.onLevelChanged,
    required this.onYearsChanged,
    super.key,
  });

  /// The level the list shows, or `null` for every level.
  final SkillLevel? level;

  /// The exact years of experience the list shows, or `null` for any.
  final int? years;
  final ValueChanged<SkillLevel?> onLevelChanged;
  final ValueChanged<int?> onYearsChanged;

  @override
  Widget build(BuildContext context) {
    final t = context.t;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: AnimatedChipSelector<SkillLevel?>(
            scrollable: true,
            selectedValue: level,
            onChanged: onLevelChanged,
            items: [
              ChipItem<SkillLevel?>(value: null, label: t.hr.common.all),
              for (final value in SkillLevel.values)
                if (value != SkillLevel.unknown)
                  ChipItem<SkillLevel?>(
                    value: value,
                    label: EmployeeSkillLabels.level(value, t),
                  ),
            ],
          ),
        ),
        SizedBox(width: AppSpacing.sm),
        EmployeeSkillYearsCounter(years: years, onChanged: onYearsChanged),
      ],
    );
  }
}
