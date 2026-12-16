import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/features/hr_employee_skills/domain/entities/employee_skill_entity.dart';
import 'package:orbit/features/hr_employee_skills/presentation/mappers/employee_skill_labels.dart';
import 'package:orbit/features/hr_employee_skills/presentation/view_models/employee_skill_view_model.dart';

/// Turns an [EmployeeSkillEntity] into the [EmployeeSkillViewModel] shown.
abstract final class EmployeeSkillViewMapper {
  static EmployeeSkillViewModel map(EmployeeSkillEntity skill, Translations t) {
    final category = skill.skillCategoryName.trim();
    return EmployeeSkillViewModel(
      id: skill.id,
      employeeName:
          skill.employeeName ??
          t.hr.common.employeeFallback(id: skill.employeeId),
      skillName: skill.skillName,
      categoryName: category.isEmpty ? t.hr.common.unknown : category,
      levelLabel: EmployeeSkillLabels.level(skill.level, t),
      levelTone: EmployeeSkillLabels.tone(skill.level),
      yearsLabel: t.hr.employeeSkills.years(n: skill.yearsExperience),
    );
  }
}
