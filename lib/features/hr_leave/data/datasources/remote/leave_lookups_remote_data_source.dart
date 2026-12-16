import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_leave_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/features/hr_leave/data/models/leave_balance_model.dart';
import 'package:orbit/features/hr_leave/data/models/leave_preview_model.dart';
import 'package:orbit/features/hr_leave/data/models/leave_type_model.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_balances_params.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_preview_params.dart';

/// Leave types, balances and the counted-days preview (all GET).
class LeaveLookupsRemoteDataSource {
  const LeaveLookupsRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<List<LeaveTypeModel>> getTypes({required bool includeInactive}) async {
    final body = await _client.get(
      Endpoints.hrLeaveTypes,
      queryParameters: {HrLeaveApiKeys.includeInactiveKey: includeInactive},
    );
    return JsonReader.objectList(
      JsonReader.object(body),
      HrLeaveApiKeys.leaveTypesKey,
      LeaveTypeModel.fromJson,
    );
  }

  Future<List<LeaveBalanceModel>> getBalances(
    LeaveBalancesParams params,
  ) async {
    final body = await _client.get(
      Endpoints.hrLeaveBalances,
      queryParameters: QueryParams.compact({
        ApiKeys.employeeIdKey: params.employeeId,
        HrOrgApiKeys.dateKey: QueryParams.date(params.date),
        HrLeaveApiKeys.leaveTypeIdKey: params.leaveTypeId,
      }),
    );
    return JsonReader.objectList(
      JsonReader.object(body),
      HrLeaveApiKeys.balancesKey,
      LeaveBalanceModel.fromJson,
    );
  }

  Future<LeavePreviewModel> preview(LeavePreviewParams params) async {
    final body = await _client.get(
      Endpoints.hrLeavePreview,
      queryParameters: QueryParams.compact({
        HrLeaveApiKeys.leaveTypeIdKey: params.leaveTypeId,
        HrOrgApiKeys.dateFromKey: QueryParams.date(params.dateFrom),
        HrOrgApiKeys.dateToKey: QueryParams.date(params.dateTo),
        ApiKeys.employeeIdKey: params.employeeId,
        HrLeaveApiKeys.requestedAmountKey: params.requestedAmount,
        HrLeaveApiKeys.leaveIdKey: params.editedLeaveId,
      }),
    );
    return LeavePreviewModel.fromJson(JsonReader.object(body));
  }
}
