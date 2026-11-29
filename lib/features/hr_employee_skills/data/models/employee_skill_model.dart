import 'package:orbit/features/hr_employee_skills/domain/entities/employee_skill_entity.dart';
import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_employee_skills/domain/entities/skill_level.dart';
import 'package:orbit/features/hr_employee_skills/data/models/employee_skill_wire.dart';

/// Wire shape of one EmployeeSkill (read-only endpoint, so no `toJson`).
final class EmployeeSkillModel {
  const EmployeeSkillModel({
    required this.id,
    required this.employeeId,
    required this.skillId,
    required this.skillName,
    required this.skillCategoryName,
    required this.level,
    required this.yearsExperience,
  });

  final int id;
  final int employeeId;
  final int skillId;
  final String skillName;
  final String skillCategoryName;
  final SkillLevel level;
  final int yearsExperience;

  factory EmployeeSkillModel.fromJson(Map<String, dynamic> json) =>
      EmployeeSkillModel(
        id: JsonReader.requiredInt(json, HrApiKeys.employeeSkillIdKey),
        employeeId: JsonReader.requiredInt(json, ApiKeys.employeeIdKey),
        skillId: JsonReader.requiredInt(json, HrApiKeys.skillIdKey),
        skillName: JsonReader.requiredString(json, HrApiKeys.skillNameKey),
        skillCategoryName: JsonReader.requiredString(
          json,
          HrApiKeys.skillCategoryNestedNameKey,
        ),
        level: EmployeeSkillWire.level(
          JsonReader.optionalInt(json, HrApiKeys.levelKey),
        ),
        yearsExperience: JsonReader.requiredInt(
          json,
          HrApiKeys.yearsExperienceKey,
        ),
      );

  EmployeeSkillEntity toEntity() => EmployeeSkillEntity(
    id: id,
    employeeId: employeeId,
    skillId: skillId,
    skillName: skillName,
    skillCategoryName: skillCategoryName,
    level: level,
    yearsExperience: yearsExperience,
  );
}
