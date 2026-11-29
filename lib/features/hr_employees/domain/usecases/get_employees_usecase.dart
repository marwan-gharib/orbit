import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employees/domain/entities/employee_entity.dart';
import 'package:orbit/features/hr_employees/domain/params/get_employees_params.dart';
import 'package:orbit/features/hr_employees/domain/repositories/employees_repository.dart';

class GetEmployeesUseCase {
  const GetEmployeesUseCase(this._repository);

  final EmployeesRepository _repository;

  Future<ApiResult<PagedResult<EmployeeEntity>>> call(
    GetEmployeesParams params,
  ) => _repository.getEmployees(params);
}
