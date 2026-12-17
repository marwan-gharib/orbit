import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/features/hr_leave/domain/params/create_leave_request_params.dart';
import 'package:orbit/features/hr_leave/domain/usecases/create_leave_request_usecase.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_form/leave_form_state.dart';

/// Creates one leave request; a second save while one runs is ignored.
class LeaveFormCubit extends Cubit<LeaveFormState> {
  LeaveFormCubit(this._createRequest) : super(const LeaveFormInitial());

  final CreateLeaveRequestUseCase _createRequest;

  Future<void> save(CreateLeaveRequestParams params) async {
    if (state is LeaveFormSubmitting) return;
    emit(const LeaveFormSubmitting());
    final result = await _createRequest(params);
    if (isClosed) return;
    result.fold(
      (failure) => emit(LeaveFormError(failure)),
      (receipt) => emit(LeaveFormSuccess(receipt)),
    );
  }
}
