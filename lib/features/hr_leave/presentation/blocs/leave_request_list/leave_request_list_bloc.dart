import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_bloc.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_entity.dart';
import 'package:orbit/features/hr_leave/domain/params/get_leave_requests_params.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_requests_filter.dart';
import 'package:orbit/features/hr_leave/domain/usecases/get_leave_requests_usecase.dart';

/// Paginated list with search-as-you-type, so it is a Bloc
/// (STATE-1: the search is debounced).
final class LeaveRequestListBloc
    extends PagedListBloc<LeaveRequestEntity, LeaveRequestsFilter> {
  LeaveRequestListBloc(this._getLeaveRequests)
    : super(
        initialFilter: const LeaveRequestsFilter(),
        pageSize: AppConsts.hrListPageSize,
        searchDebounce: AppConsts.hrSearchDebounce,
      );

  final GetLeaveRequestsUseCase _getLeaveRequests;

  @override
  Future<ApiResult<PagedResult<LeaveRequestEntity>>> fetchPage({
    required LeaveRequestsFilter filter,
    required int page,
    required int pageSize,
  }) => _getLeaveRequests(
    GetLeaveRequestsParams(filter: filter, page: page, pageSize: pageSize),
  );

  @override
  LeaveRequestsFilter withSearch(LeaveRequestsFilter filter, String query) =>
      filter.withSearch(query);
}
