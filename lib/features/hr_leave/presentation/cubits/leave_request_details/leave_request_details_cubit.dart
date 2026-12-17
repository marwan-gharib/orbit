import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/features/hr_leave/domain/usecases/get_leave_request_usecase.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_request_details/leave_request_details_state.dart';

class LeaveRequestDetailsCubit extends Cubit<LeaveRequestDetailsState> {
  LeaveRequestDetailsCubit(this._getLeaveRequest)
    : super(const LeaveRequestDetailsLoading());

  final GetLeaveRequestUseCase _getLeaveRequest;
  int _requestSeq = 0;

  Future<void> load(int leaveRequestId) async {
    final seq = ++_requestSeq;
    emit(const LeaveRequestDetailsLoading());
    final result = await _getLeaveRequest(leaveRequestId);
    if (isClosed || seq != _requestSeq) return;
    result.fold(
      (failure) => emit(LeaveRequestDetailsError(failure)),
      (leaveRequest) => emit(LeaveRequestDetailsSuccess(leaveRequest)),
    );
  }
}
