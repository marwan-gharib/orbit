import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_work_schedules/domain/entities/work_schedule_entity.dart';
import 'package:orbit/features/hr_work_schedules/domain/params/get_work_schedules_params.dart';
import 'package:orbit/features/hr_work_schedules/domain/repositories/work_schedules_repository.dart';

class GetWorkSchedulesUseCase {
  const GetWorkSchedulesUseCase(this._repository);

  final WorkSchedulesRepository _repository;

  Future<ApiResult<PagedResult<WorkScheduleEntity>>> call(
    GetWorkSchedulesParams params,
  ) => _repository.getWorkSchedules(params);
}
