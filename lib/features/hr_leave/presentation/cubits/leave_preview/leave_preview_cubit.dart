import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_preview_params.dart';
import 'package:orbit/features/hr_leave/domain/usecases/preview_leave_usecase.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_preview/leave_preview_state.dart';

/// A newer [load] always wins, so changing the dates quickly is safe.
class LeavePreviewCubit extends Cubit<LeavePreviewState> {
  LeavePreviewCubit(this._useCase) : super(const LeavePreviewInitial());

  final PreviewLeaveUseCase _useCase;
  int _requestSeq = 0;

  Future<void> load(LeavePreviewParams params) async {
    final seq = ++_requestSeq;
    emit(const LeavePreviewLoading());
    final result = await _useCase(params);
    if (isClosed || seq != _requestSeq) return;
    result.fold(
      (failure) => emit(LeavePreviewError(failure)),
      (preview) => emit(LeavePreviewSuccess(preview)),
    );
  }
}
