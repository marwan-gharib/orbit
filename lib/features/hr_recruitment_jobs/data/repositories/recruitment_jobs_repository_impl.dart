import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_recruitment_jobs/data/datasources/remote/recruitment_jobs_remote_data_source.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/entities/recruitment_job_entity.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/params/get_recruitment_jobs_params.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/repositories/recruitment_jobs_repository.dart';

class RecruitmentJobsRepositoryImpl implements RecruitmentJobsRepository {
  const RecruitmentJobsRepositoryImpl(this._remote);

  final RecruitmentJobsRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<RecruitmentJobEntity>>> getRecruitmentJobs(
    GetRecruitmentJobsParams params,
  ) async {
    try {
      final page = await _remote.getRecruitmentJobs(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
