import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_job_positions/domain/entities/job_position_entity.dart';
import 'package:orbit/features/hr_job_positions/domain/params/get_job_positions_params.dart';
import 'package:orbit/features/hr_job_positions/domain/repositories/job_positions_repository.dart';

class GetJobPositionsUseCase {
  const GetJobPositionsUseCase(this._repository);

  final JobPositionsRepository _repository;

  Future<ApiResult<PagedResult<JobPositionEntity>>> call(
    GetJobPositionsParams params,
  ) => _repository.getJobPositions(params);
}
