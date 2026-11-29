import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_employee_history/domain/entities/history_entry_entity.dart';
import 'package:orbit/features/hr_employee_history/domain/repositories/employee_history_repository.dart';

class GetHistoryEntryUseCase {
  const GetHistoryEntryUseCase(this._repository);

  final EmployeeHistoryRepository _repository;

  Future<ApiResult<HistoryEntryEntity>> call(int historyId) =>
      _repository.getHistoryEntry(historyId);
}
