import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/features/hr_appraisals/domain/usecases/get_appraisal_usecase.dart';
import 'package:orbit/features/hr_appraisals/presentation/cubits/appraisal_details/appraisal_details_state.dart';

class AppraisalDetailsCubit extends Cubit<AppraisalDetailsState> {
  AppraisalDetailsCubit(this._getAppraisal)
    : super(const AppraisalDetailsLoading());

  final GetAppraisalUseCase _getAppraisal;
  int _requestSeq = 0;

  Future<void> load(int appraisalId) async {
    final seq = ++_requestSeq;
    emit(const AppraisalDetailsLoading());
    final result = await _getAppraisal(appraisalId);
    if (isClosed || seq != _requestSeq) return;
    result.fold(
      (failure) => emit(AppraisalDetailsError(failure)),
      (appraisal) => emit(AppraisalDetailsSuccess(appraisal)),
    );
  }
}
