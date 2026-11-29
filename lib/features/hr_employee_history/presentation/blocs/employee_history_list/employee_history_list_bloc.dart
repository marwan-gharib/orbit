import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_bloc.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employee_history/domain/entities/history_entry_entity.dart';
import 'package:orbit/features/hr_employee_history/domain/params/employee_history_filter.dart';
import 'package:orbit/features/hr_employee_history/domain/params/get_employee_history_params.dart';
import 'package:orbit/features/hr_employee_history/domain/usecases/get_employee_history_usecase.dart';

/// Paginated employee history list with search-as-you-type, so it is a
/// Bloc (STATE-1: the search is debounced). Paging, filtering, search and
/// refresh live in the base class.
final class EmployeeHistoryListBloc
    extends PagedListBloc<HistoryEntryEntity, EmployeeHistoryFilter> {
  EmployeeHistoryListBloc(this._getEmployeeHistory)
    : super(
        initialFilter: const EmployeeHistoryFilter(),
        pageSize: AppConsts.hrListPageSize,
        searchDebounce: AppConsts.hrSearchDebounce,
      );

  final GetEmployeeHistoryUseCase _getEmployeeHistory;

  @override
  Future<ApiResult<PagedResult<HistoryEntryEntity>>> fetchPage({
    required EmployeeHistoryFilter filter,
    required int page,
    required int pageSize,
  }) => _getEmployeeHistory(
    GetEmployeeHistoryParams(filter: filter, page: page, pageSize: pageSize),
  );

  @override
  EmployeeHistoryFilter withSearch(
    EmployeeHistoryFilter filter,
    String query,
  ) => filter.withSearch(query);
}
