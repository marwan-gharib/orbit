import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employee_skills/domain/entities/employee_skill_entity.dart';
import 'package:orbit/features/hr_employee_skills/domain/params/get_employee_skills_params.dart';

abstract interface class EmployeeSkillsRepository {
  Future<ApiResult<PagedResult<EmployeeSkillEntity>>> getEmployeeSkills(
    GetEmployeeSkillsParams params,
  );
}
