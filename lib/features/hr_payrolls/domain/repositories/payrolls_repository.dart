import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_payrolls/domain/entities/payroll_entity.dart';
import 'package:orbit/features/hr_payrolls/domain/params/get_payrolls_params.dart';

abstract interface class PayrollsRepository {
  Future<ApiResult<PagedResult<PayrollEntity>>> getPayrolls(
    GetPayrollsParams params,
  );

  Future<ApiResult<PayrollEntity>> getPayroll(int payrollId);
}
