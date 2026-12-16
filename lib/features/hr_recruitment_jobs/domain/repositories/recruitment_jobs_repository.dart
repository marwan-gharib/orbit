import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/entities/recruitment_job_entity.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/params/get_recruitment_jobs_params.dart';

abstract interface class RecruitmentJobsRepository {
  Future<ApiResult<PagedResult<RecruitmentJobEntity>>> getRecruitmentJobs(
    GetRecruitmentJobsParams params,
  );
}
