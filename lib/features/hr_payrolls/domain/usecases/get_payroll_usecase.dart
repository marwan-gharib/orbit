import 'package:orbit/core/services/employee_name_provider.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_payrolls/domain/entities/payroll_entity.dart';
import 'package:orbit/features/hr_payrolls/domain/repositories/payrolls_repository.dart';

/// Loads one item and fills in employee names (best effort).
class GetPayrollUseCase {
  const GetPayrollUseCase(this._repository, this._employeeNames);

  final PayrollsRepository _repository;
  final EmployeeNameProvider _employeeNames;

  Future<ApiResult<PayrollEntity>> call(int payrollId) async {
    final result = await _repository.getPayroll(payrollId);
    final item = result.dataOrNull;
    if (item == null) return result;
    final names = await _employeeNames.resolve([item.employeeId].nonNulls);
    final resolved = names.dataOrNull ?? const <int, String>{};
    return Success(item.copyWith(employeeName: resolved[item.employeeId]));
  }
}
