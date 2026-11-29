import 'package:orbit/core/services/employee_name_provider.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_employee_skills/domain/entities/employee_skill_entity.dart';
import 'package:orbit/features/hr_employee_skills/domain/params/get_employee_skills_params.dart';
import 'package:orbit/features/hr_employee_skills/domain/repositories/employee_skills_repository.dart';

/// Loads one page of employee skills and fills in each employee's name.
///
/// Names are best effort: when they cannot be resolved the page is still
/// returned, with `employeeName` left empty.
class GetEmployeeSkillsUseCase {
  const GetEmployeeSkillsUseCase(this._repository, this._employeeNames);

  final EmployeeSkillsRepository _repository;
  final EmployeeNameProvider _employeeNames;

  Future<ApiResult<PagedResult<EmployeeSkillEntity>>> call(
    GetEmployeeSkillsParams params,
  ) async {
    final result = await _repository.getEmployeeSkills(params);
    final page = result.dataOrNull;
    if (page == null) return result;
    final names = await _employeeNames.resolve(
      page.items.map((item) => item.employeeId),
    );
    final resolved = names.dataOrNull ?? const <int, String>{};
    return Success(
      page.mapItems(
        (item) => item.copyWith(employeeName: resolved[item.employeeId]),
      ),
    );
  }
}
