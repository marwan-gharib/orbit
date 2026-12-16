import 'package:orbit/core/services/employee_name_provider.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_payrolls/domain/entities/payroll_entity.dart';
import 'package:orbit/features/hr_payrolls/domain/params/get_payrolls_params.dart';
import 'package:orbit/features/hr_payrolls/domain/repositories/payrolls_repository.dart';

/// Loads one page and fills in employee names. Names are best effort: when
/// they cannot be resolved the page is still returned without them.
class GetPayrollsUseCase {
  const GetPayrollsUseCase(this._repository, this._employeeNames);

  final PayrollsRepository _repository;
  final EmployeeNameProvider _employeeNames;

  Future<ApiResult<PagedResult<PayrollEntity>>> call(
    GetPayrollsParams params,
  ) async {
    final result = await _repository.getPayrolls(params);
    final page = result.dataOrNull;
    if (page == null) return result;
    final names = await _employeeNames.resolve([
      for (final item in page.items) ...[item.employeeId].nonNulls,
    ]);
    final resolved = names.dataOrNull ?? const <int, String>{};
    return Success(
      page.mapItems(
        (item) => item.copyWith(employeeName: resolved[item.employeeId]),
      ),
    );
  }
}
