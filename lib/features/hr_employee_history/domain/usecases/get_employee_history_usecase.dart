import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employee_history/domain/entities/history_entry_entity.dart';
import 'package:orbit/features/hr_employee_history/domain/params/get_employee_history_params.dart';
import 'package:orbit/features/hr_employee_history/domain/repositories/employee_history_repository.dart';

class GetEmployeeHistoryUseCase {
  const GetEmployeeHistoryUseCase(this._repository);

  final EmployeeHistoryRepository _repository;

  Future<ApiResult<PagedResult<HistoryEntryEntity>>> call(
    GetEmployeeHistoryParams params,
  ) => _repository.getEmployeeHistory(params);
}
