import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_work_schedules/domain/entities/work_schedule_entity.dart';

sealed class WorkScheduleDetailsState extends Equatable {
  const WorkScheduleDetailsState();

  @override
  List<Object?> get props => const [];
}

final class WorkScheduleDetailsLoading extends WorkScheduleDetailsState {
  const WorkScheduleDetailsLoading();
}

final class WorkScheduleDetailsSuccess extends WorkScheduleDetailsState {
  const WorkScheduleDetailsSuccess(this.workSchedule);

  final WorkScheduleEntity workSchedule;

  @override
  List<Object?> get props => [workSchedule];
}

final class WorkScheduleDetailsError extends WorkScheduleDetailsState {
  const WorkScheduleDetailsError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
