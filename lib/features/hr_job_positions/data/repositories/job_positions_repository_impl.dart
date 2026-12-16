import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_job_positions/data/datasources/remote/job_positions_remote_data_source.dart';
import 'package:orbit/features/hr_job_positions/domain/entities/job_position_entity.dart';
import 'package:orbit/features/hr_job_positions/domain/params/get_job_positions_params.dart';
import 'package:orbit/features/hr_job_positions/domain/repositories/job_positions_repository.dart';

class JobPositionsRepositoryImpl implements JobPositionsRepository {
  const JobPositionsRepositoryImpl(this._remote);

  final JobPositionsRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<JobPositionEntity>>> getJobPositions(
    GetJobPositionsParams params,
  ) async {
    try {
      final page = await _remote.getJobPositions(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
