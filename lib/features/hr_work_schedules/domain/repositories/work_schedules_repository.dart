import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_work_schedules/domain/entities/work_schedule_entity.dart';
import 'package:orbit/features/hr_work_schedules/domain/params/get_work_schedules_params.dart';

abstract interface class WorkSchedulesRepository {
  Future<ApiResult<PagedResult<WorkScheduleEntity>>> getWorkSchedules(
    GetWorkSchedulesParams params,
  );

  Future<ApiResult<WorkScheduleEntity>> getWorkSchedule(int workScheduleId);
}
