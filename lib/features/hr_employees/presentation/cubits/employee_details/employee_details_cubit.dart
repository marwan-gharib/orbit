import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/features/hr_employees/domain/usecases/get_employee_usecase.dart';
import 'package:orbit/features/hr_employees/presentation/cubits/employee_details/employee_details_state.dart';

class EmployeeDetailsCubit extends Cubit<EmployeeDetailsState> {
  EmployeeDetailsCubit(this._getEmployee)
    : super(const EmployeeDetailsLoading());

  final GetEmployeeUseCase _getEmployee;

  Future<void> load(int employeeId) async {
    emit(const EmployeeDetailsLoading());
    final result = await _getEmployee(employeeId);
    if (isClosed) return;
    result.fold(
      (failure) => emit(EmployeeDetailsError(failure)),
      (employee) => emit(EmployeeDetailsSuccess(employee)),
    );
  }
}
