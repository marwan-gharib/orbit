import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_work_schedules/data/datasources/remote/work_schedules_remote_data_source.dart';
import 'package:orbit/features/hr_work_schedules/domain/entities/work_schedule_entity.dart';
import 'package:orbit/features/hr_work_schedules/domain/params/get_work_schedules_params.dart';
import 'package:orbit/features/hr_work_schedules/domain/repositories/work_schedules_repository.dart';

class WorkSchedulesRepositoryImpl implements WorkSchedulesRepository {
  const WorkSchedulesRepositoryImpl(this._remote);

  final WorkSchedulesRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<WorkScheduleEntity>>> getWorkSchedules(
    GetWorkSchedulesParams params,
  ) async {
    try {
      final page = await _remote.getWorkSchedules(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }

  @override
  Future<ApiResult<WorkScheduleEntity>> getWorkSchedule(
    int workScheduleId,
  ) async {
    try {
      final model = await _remote.getWorkSchedule(workScheduleId);
      return Success(model.toEntity());
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
