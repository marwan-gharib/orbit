import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_employee_history/data/datasources/remote/employee_history_remote_data_source.dart';
import 'package:orbit/features/hr_employee_history/domain/entities/history_entry_entity.dart';
import 'package:orbit/features/hr_employee_history/domain/params/get_employee_history_params.dart';
import 'package:orbit/features/hr_employee_history/domain/repositories/employee_history_repository.dart';

class EmployeeHistoryRepositoryImpl implements EmployeeHistoryRepository {
  const EmployeeHistoryRepositoryImpl(this._remote);

  final EmployeeHistoryRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<HistoryEntryEntity>>> getEmployeeHistory(
    GetEmployeeHistoryParams params,
  ) async {
    try {
      final page = await _remote.getEmployeeHistory(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }

  @override
  Future<ApiResult<HistoryEntryEntity>> getHistoryEntry(int historyId) async {
    try {
      final model = await _remote.getHistoryEntry(historyId);
      return Success(model.toEntity());
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
