import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/features/hr_work_schedules/domain/usecases/get_work_schedule_usecase.dart';
import 'package:orbit/features/hr_work_schedules/presentation/cubits/work_schedule_details/work_schedule_details_state.dart';

class WorkScheduleDetailsCubit extends Cubit<WorkScheduleDetailsState> {
  WorkScheduleDetailsCubit(this._getWorkSchedule)
    : super(const WorkScheduleDetailsLoading());

  final GetWorkScheduleUseCase _getWorkSchedule;
  int _requestSeq = 0;

  Future<void> load(int workScheduleId) async {
    final seq = ++_requestSeq;
    emit(const WorkScheduleDetailsLoading());
    final result = await _getWorkSchedule(workScheduleId);
    if (isClosed || seq != _requestSeq) return;
    result.fold(
      (failure) => emit(WorkScheduleDetailsError(failure)),
      (workSchedule) => emit(WorkScheduleDetailsSuccess(workSchedule)),
    );
  }
}
