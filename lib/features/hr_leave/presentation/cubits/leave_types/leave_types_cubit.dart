import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/features/hr_leave/domain/usecases/get_leave_types_usecase.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_types/leave_types_state.dart';

class LeaveTypesCubit extends Cubit<LeaveTypesState> {
  LeaveTypesCubit(this._useCase) : super(const LeaveTypesInitial());

  final GetLeaveTypesUseCase _useCase;
  int _requestSeq = 0;

  Future<void> load({bool includeInactive = false}) async {
    final seq = ++_requestSeq;
    emit(const LeaveTypesLoading());
    final result = await _useCase(includeInactive);
    if (isClosed || seq != _requestSeq) return;
    result.fold(
      (failure) => emit(LeaveTypesError(failure)),
      (types) => emit(
        types.isEmpty ? const LeaveTypesEmpty() : LeaveTypesSuccess(types),
      ),
    );
  }
}
