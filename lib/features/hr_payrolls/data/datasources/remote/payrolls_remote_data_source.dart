import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_payrolls/data/models/payroll_model.dart';
import 'package:orbit/features/hr_payrolls/data/models/payroll_wire.dart';
import 'package:orbit/features/hr_payrolls/domain/params/get_payrolls_params.dart';

class PayrollsRemoteDataSource {
  const PayrollsRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<PagedResult<PayrollModel>> getPayrolls(
    GetPayrollsParams params,
  ) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.hrPayrolls,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        HrOrgApiKeys.payrollIdKey: filter.payrollId,
        ApiKeys.employeeIdKey: filter.employeeId,
        HrApiKeys.contractIdKey: filter.contractId,
        HrOrgApiKeys.periodStartKey: QueryParams.date(filter.periodStart),
        HrOrgApiKeys.periodEndKey: QueryParams.date(filter.periodEnd),
        ApiKeys.statusKey: PayrollWire.payrollStatusToWire(filter.status),
        ApiKeys.currencyKey: filter.currency,
        HrOrgApiKeys.paymentDateKey: QueryParams.date(filter.paymentDate),
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: PayrollModel.fromJson,
    );
  }
}
