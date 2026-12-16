import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/features/hr_employee_skills/domain/params/employee_skills_filter.dart';

/// The removable chips that describe an [EmployeeSkillsFilter]: the employee
/// and the skill the list was opened for (level and years have their own
/// controls above the list).
abstract final class EmployeeSkillActiveFilters {
  static const String _employeeId = 'employee';
  static const String _skillId = 'skill';

  static List<ActiveFilter> of(
    EmployeeSkillsFilter filter,
    Translations t, {
    required String? employeeName,
    required String? skillName,
    required void Function(EmployeeSkillsFilter filter) onChanged,
  }) {
    final l = t.hr.employeeSkills.chips;
    return [
      if (filter.employeeId != null)
        ActiveFilter(
          id: _employeeId,
          label: t.hr.common.employeeChip(
            name:
                employeeName ??
                t.hr.common.employeeFallback(id: filter.employeeId!),
          ),
          onRemoved: () => onChanged(filter.copyWith(employeeId: () => null)),
        ),
      if (filter.skillId != null)
        ActiveFilter(
          id: _skillId,
          label: l.skill(name: skillName ?? '#${filter.skillId}'),
          onRemoved: () => onChanged(filter.copyWith(skillId: () => null)),
        ),
    ];
  }
}
