import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_employee_skills/domain/entities/skill_level.dart';

/// A skill of one employee. [employeeName] is filled in by the use case
/// and stays null when the name could not be resolved.
final class EmployeeSkillEntity extends Equatable {
  const EmployeeSkillEntity({
    required this.id,
    required this.employeeId,
    required this.skillId,
    required this.skillName,
    required this.skillCategoryName,
    required this.level,
    required this.yearsExperience,
    this.employeeName,
  });

  final int id;
  final int employeeId;
  final int skillId;
  final String skillName;
  final String skillCategoryName;
  final SkillLevel level;
  final int yearsExperience;
  final String? employeeName;

  EmployeeSkillEntity copyWith({String? employeeName}) => EmployeeSkillEntity(
    id: id,
    employeeId: employeeId,
    skillId: skillId,
    skillName: skillName,
    skillCategoryName: skillCategoryName,
    level: level,
    yearsExperience: yearsExperience,
    employeeName: employeeName ?? this.employeeName,
  );

  @override
  List<Object?> get props => [
    id,
    employeeId,
    skillId,
    skillName,
    skillCategoryName,
    level,
    yearsExperience,
    employeeName,
  ];
}
