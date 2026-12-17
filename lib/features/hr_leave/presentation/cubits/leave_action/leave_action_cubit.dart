import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_enums.dart';
import 'package:orbit/features/hr_leave/domain/params/change_leave_status_params.dart';
import 'package:orbit/features/hr_leave/domain/usecases/change_leave_status_usecase.dart';
import 'package:orbit/features/hr_leave/domain/usecases/delete_leave_request_usecase.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_action/leave_action_state.dart';

/// Runs one action on a leave request at a time; taps made while it runs are
/// ignored so nothing is sent twice.
class LeaveActionCubit extends Cubit<LeaveActionState> {
  LeaveActionCubit(this._changeStatus, this._deleteRequest)
    : super(const LeaveActionInitial());

  final ChangeLeaveStatusUseCase _changeStatus;
  final DeleteLeaveRequestUseCase _deleteRequest;

  Future<void> submit(int leaveId) =>
      _move(leaveId, LeaveAction.submit, LeaveStatus.submitted);

  Future<void> approve(int leaveId, {String? comment}) =>
      _move(leaveId, LeaveAction.approve, LeaveStatus.approved, comment);

  Future<void> refuse(int leaveId, {String? comment}) =>
      _move(leaveId, LeaveAction.refuse, LeaveStatus.refused, comment);

  Future<void> cancel(int leaveId) =>
      _move(leaveId, LeaveAction.cancel, LeaveStatus.cancelled);

  Future<void> delete(int leaveId) =>
      _run(leaveId, LeaveAction.delete, () => _deleteRequest(leaveId));

  Future<void> _move(
    int leaveId,
    LeaveAction action,
    LeaveStatus status, [
    String? comment,
  ]) => _run(
    leaveId,
    action,
    () => _changeStatus(
      ChangeLeaveStatusParams(
        leaveId: leaveId,
        status: status,
        reviewerComment: comment,
      ),
    ),
  );

  Future<void> _run(
    int leaveId,
    LeaveAction action,
    Future<ApiResult<void>> Function() send,
  ) async {
    if (state is LeaveActionInProgress) return;
    emit(LeaveActionInProgress(leaveId, action));
    final result = await send();
    if (isClosed) return;
    result.fold(
      (failure) => emit(LeaveActionError(leaveId, action, failure)),
      (_) => emit(LeaveActionSuccess(leaveId, action)),
    );
  }
}
