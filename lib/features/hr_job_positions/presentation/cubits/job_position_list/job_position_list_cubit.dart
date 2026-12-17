import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_cubit.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_job_positions/domain/entities/job_position_entity.dart';
import 'package:orbit/features/hr_job_positions/domain/params/get_job_positions_params.dart';
import 'package:orbit/features/hr_job_positions/domain/params/job_positions_filter.dart';
import 'package:orbit/features/hr_job_positions/domain/usecases/get_job_positions_usecase.dart';

/// Paginated list with filters only, so a Cubit is enough
/// (STATE-1).
final class JobPositionListCubit
    extends PagedListCubit<JobPositionEntity, JobPositionsFilter> {
  JobPositionListCubit(this._getJobPositions)
    : super(
        initialFilter: const JobPositionsFilter(),
        pageSize: AppConsts.hrListPageSize,
      );

  final GetJobPositionsUseCase _getJobPositions;

  @override
  Future<ApiResult<PagedResult<JobPositionEntity>>> fetchPage({
    required JobPositionsFilter filter,
    required int page,
    required int pageSize,
  }) => _getJobPositions(
    GetJobPositionsParams(filter: filter, page: page, pageSize: pageSize),
  );
}
