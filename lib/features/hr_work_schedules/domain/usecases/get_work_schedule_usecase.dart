import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_work_schedules/domain/entities/work_schedule_entity.dart';
import 'package:orbit/features/hr_work_schedules/domain/repositories/work_schedules_repository.dart';

class GetWorkScheduleUseCase {
  const GetWorkScheduleUseCase(this._repository);

  final WorkSchedulesRepository _repository;

  Future<ApiResult<WorkScheduleEntity>> call(int workScheduleId) =>
      _repository.getWorkSchedule(workScheduleId);
}
