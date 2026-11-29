import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_employees/data/datasources/remote/employees_remote_data_source.dart';
import 'package:orbit/features/hr_employees/domain/entities/employee_entity.dart';
import 'package:orbit/features/hr_employees/domain/params/get_employees_params.dart';
import 'package:orbit/features/hr_employees/domain/repositories/employees_repository.dart';

class EmployeesRepositoryImpl implements EmployeesRepository {
  const EmployeesRepositoryImpl(this._remote);

  final EmployeesRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<EmployeeEntity>>> getEmployees(
    GetEmployeesParams params,
  ) async {
    try {
      final page = await _remote.getEmployees(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }

  @override
  Future<ApiResult<EmployeeEntity>> getEmployee(int employeeId) async {
    try {
      final model = await _remote.getEmployee(employeeId);
      return Success(model.toEntity());
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
