import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_employee_skills/domain/entities/skill_level.dart';

/// Active filters of the employee skills list; an unset field means "no
/// filter on it".
final class EmployeeSkillsFilter extends Equatable {
  const EmployeeSkillsFilter({
    this.employeeSkillId,
    this.employeeId,
    this.skillId,
    this.level,
    this.yearsExperience,
  });

  final int? employeeSkillId;
  final int? employeeId;
  final int? skillId;
  final SkillLevel? level;
  final int? yearsExperience;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  EmployeeSkillsFilter copyWith({
    int? Function()? employeeSkillId,
    int? Function()? employeeId,
    int? Function()? skillId,
    SkillLevel? Function()? level,
    int? Function()? yearsExperience,
  }) => EmployeeSkillsFilter(
    employeeSkillId: employeeSkillId != null
        ? employeeSkillId()
        : this.employeeSkillId,
    employeeId: employeeId != null ? employeeId() : this.employeeId,
    skillId: skillId != null ? skillId() : this.skillId,
    level: level != null ? level() : this.level,
    yearsExperience: yearsExperience != null
        ? yearsExperience()
        : this.yearsExperience,
  );

  @override
  List<Object?> get props => [
    employeeSkillId,
    employeeId,
    skillId,
    level,
    yearsExperience,
  ];
}
