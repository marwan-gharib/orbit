import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_bloc.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_work_schedules/domain/entities/work_schedule_entity.dart';
import 'package:orbit/features/hr_work_schedules/domain/params/get_work_schedules_params.dart';
import 'package:orbit/features/hr_work_schedules/domain/params/work_schedules_filter.dart';
import 'package:orbit/features/hr_work_schedules/domain/usecases/get_work_schedules_usecase.dart';

/// Paginated list with search-as-you-type, so it is a Bloc
/// (STATE-1: the search is debounced).
final class WorkScheduleListBloc
    extends PagedListBloc<WorkScheduleEntity, WorkSchedulesFilter> {
  WorkScheduleListBloc(this._getWorkSchedules)
    : super(
        initialFilter: const WorkSchedulesFilter(),
        pageSize: AppConsts.hrListPageSize,
        searchDebounce: AppConsts.hrSearchDebounce,
      );

  final GetWorkSchedulesUseCase _getWorkSchedules;

  @override
  Future<ApiResult<PagedResult<WorkScheduleEntity>>> fetchPage({
    required WorkSchedulesFilter filter,
    required int page,
    required int pageSize,
  }) => _getWorkSchedules(
    GetWorkSchedulesParams(filter: filter, page: page, pageSize: pageSize),
  );

  @override
  WorkSchedulesFilter withSearch(WorkSchedulesFilter filter, String query) =>
      filter.withSearch(query);
}
