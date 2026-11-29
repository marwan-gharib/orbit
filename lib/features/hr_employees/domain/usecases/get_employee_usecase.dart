import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_employees/domain/entities/employee_entity.dart';
import 'package:orbit/features/hr_employees/domain/repositories/employees_repository.dart';

class GetEmployeeUseCase {
  const GetEmployeeUseCase(this._repository);

  final EmployeesRepository _repository;

  Future<ApiResult<EmployeeEntity>> call(int employeeId) =>
      _repository.getEmployee(employeeId);
}
