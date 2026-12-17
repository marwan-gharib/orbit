import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/entities/recruitment_job_entity.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/params/get_recruitment_jobs_params.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/repositories/recruitment_jobs_repository.dart';

class GetRecruitmentJobsUseCase {
  const GetRecruitmentJobsUseCase(this._repository);

  final RecruitmentJobsRepository _repository;

  Future<ApiResult<PagedResult<RecruitmentJobEntity>>> call(
    GetRecruitmentJobsParams params,
  ) => _repository.getRecruitmentJobs(params);
}
