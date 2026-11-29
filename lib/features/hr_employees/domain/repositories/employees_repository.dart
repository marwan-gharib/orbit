import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employees/domain/entities/employee_entity.dart';
import 'package:orbit/features/hr_employees/domain/params/get_employees_params.dart';

abstract interface class EmployeesRepository {
  Future<ApiResult<PagedResult<EmployeeEntity>>> getEmployees(
    GetEmployeesParams params,
  );

  Future<ApiResult<EmployeeEntity>> getEmployee(int employeeId);
}
