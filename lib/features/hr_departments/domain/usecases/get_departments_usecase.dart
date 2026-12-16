import 'package:orbit/core/services/employee_name_provider.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_departments/domain/entities/department_entity.dart';
import 'package:orbit/features/hr_departments/domain/params/get_departments_params.dart';
import 'package:orbit/features/hr_departments/domain/repositories/departments_repository.dart';

/// Loads one page and fills in employee names. Names are best effort: when
/// they cannot be resolved the page is still returned without them.
class GetDepartmentsUseCase {
  const GetDepartmentsUseCase(this._repository, this._employeeNames);

  final DepartmentsRepository _repository;
  final EmployeeNameProvider _employeeNames;

  Future<ApiResult<PagedResult<DepartmentEntity>>> call(
    GetDepartmentsParams params,
  ) async {
    final result = await _repository.getDepartments(params);
    final page = result.dataOrNull;
    if (page == null) return result;
    final names = await _employeeNames.resolve([
      for (final item in page.items) ...[item.managerId].nonNulls,
    ]);
    final resolved = names.dataOrNull ?? const <int, String>{};
    return Success(
      page.mapItems(
        (item) => item.copyWith(managerName: resolved[item.managerId]),
      ),
    );
  }
}
