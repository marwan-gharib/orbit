import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_balances_params.dart';
import 'package:orbit/features/hr_leave/domain/usecases/get_leave_balances_usecase.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_balances/leave_balances_state.dart';

class LeaveBalancesCubit extends Cubit<LeaveBalancesState> {
  LeaveBalancesCubit(this._useCase) : super(const LeaveBalancesInitial());

  final GetLeaveBalancesUseCase _useCase;
  int _requestSeq = 0;

  Future<void> load(LeaveBalancesParams params) async {
    final seq = ++_requestSeq;
    emit(const LeaveBalancesLoading());
    final result = await _useCase(params);
    if (isClosed || seq != _requestSeq) return;
    result.fold(
      (failure) => emit(LeaveBalancesError(failure)),
      (balances) => emit(
        balances.isEmpty
            ? const LeaveBalancesEmpty()
            : LeaveBalancesSuccess(balances),
      ),
    );
  }
}
