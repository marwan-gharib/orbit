import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_bloc.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/entities/recruitment_job_entity.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/params/get_recruitment_jobs_params.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/params/recruitment_jobs_filter.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/usecases/get_recruitment_jobs_usecase.dart';

/// Paginated list with search-as-you-type, so it is a Bloc
/// (STATE-1: the search is debounced).
final class RecruitmentJobListBloc
    extends PagedListBloc<RecruitmentJobEntity, RecruitmentJobsFilter> {
  RecruitmentJobListBloc(this._getRecruitmentJobs)
    : super(
        initialFilter: const RecruitmentJobsFilter(),
        pageSize: AppConsts.hrListPageSize,
        searchDebounce: AppConsts.hrSearchDebounce,
      );

  final GetRecruitmentJobsUseCase _getRecruitmentJobs;

  @override
  Future<ApiResult<PagedResult<RecruitmentJobEntity>>> fetchPage({
    required RecruitmentJobsFilter filter,
    required int page,
    required int pageSize,
  }) => _getRecruitmentJobs(
    GetRecruitmentJobsParams(filter: filter, page: page, pageSize: pageSize),
  );

  @override
  RecruitmentJobsFilter withSearch(
    RecruitmentJobsFilter filter,
    String query,
  ) => filter.withSearch(query);
}
