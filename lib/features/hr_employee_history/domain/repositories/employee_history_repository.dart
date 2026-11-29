import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employee_history/domain/entities/history_entry_entity.dart';
import 'package:orbit/features/hr_employee_history/domain/params/get_employee_history_params.dart';

abstract interface class EmployeeHistoryRepository {
  Future<ApiResult<PagedResult<HistoryEntryEntity>>> getEmployeeHistory(
    GetEmployeeHistoryParams params,
  );

  Future<ApiResult<HistoryEntryEntity>> getHistoryEntry(int historyId);
}
