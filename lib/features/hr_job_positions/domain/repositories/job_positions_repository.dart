import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_job_positions/domain/entities/job_position_entity.dart';
import 'package:orbit/features/hr_job_positions/domain/params/get_job_positions_params.dart';

abstract interface class JobPositionsRepository {
  Future<ApiResult<PagedResult<JobPositionEntity>>> getJobPositions(
    GetJobPositionsParams params,
  );
}
