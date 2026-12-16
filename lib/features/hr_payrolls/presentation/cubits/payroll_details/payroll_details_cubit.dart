import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/features/hr_payrolls/domain/usecases/get_payroll_usecase.dart';
import 'package:orbit/features/hr_payrolls/presentation/cubits/payroll_details/payroll_details_state.dart';

class PayrollDetailsCubit extends Cubit<PayrollDetailsState> {
  PayrollDetailsCubit(this._getPayroll) : super(const PayrollDetailsLoading());

  final GetPayrollUseCase _getPayroll;
  int _requestSeq = 0;

  Future<void> load(int payrollId) async {
    final seq = ++_requestSeq;
    emit(const PayrollDetailsLoading());
    final result = await _getPayroll(payrollId);
    if (isClosed || seq != _requestSeq) return;
    result.fold(
      (failure) => emit(PayrollDetailsError(failure)),
      (payroll) => emit(PayrollDetailsSuccess(payroll)),
    );
  }
}
