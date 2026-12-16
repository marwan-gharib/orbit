import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/constants/hr_leave_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_leave/data/models/leave_request_model.dart';
import 'package:orbit/features/hr_leave/data/models/leave_request_wire.dart';
import 'package:orbit/features/hr_leave/domain/params/get_leave_requests_params.dart';

class LeaveRequestsRemoteDataSource {
  const LeaveRequestsRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<PagedResult<LeaveRequestModel>> getLeaveRequests(
    GetLeaveRequestsParams params,
  ) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.hrLeaveRequests,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        HrApiKeys.searchKey: filter.search,
        HrLeaveApiKeys.mineKey: filter.mineOnly,
        HrLeaveApiKeys.toReviewKey: filter.toReviewOnly,
        ApiKeys.employeeIdKey: filter.employeeId,
        HrLeaveApiKeys.leaveTypeIdKey: filter.leaveTypeId,
        ApiKeys.statusKey: LeaveRequestWire.leaveStatusToWire(filter.status),
        HrLeaveApiKeys.approverIdKey: filter.approverId,
        HrOrgApiKeys.dateFromKey: QueryParams.date(filter.dateFrom),
        HrOrgApiKeys.dateToKey: QueryParams.date(filter.dateTo),
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: LeaveRequestModel.fromJson,
    );
  }

  Future<LeaveRequestModel> getLeaveRequest(int leaveRequestId) async {
    final body = await _client.get(
      Endpoints.hrLeaveRequests,
      queryParameters: QueryParams.compact({
        HrLeaveApiKeys.leaveIdKey: leaveRequestId,
      }),
    );
    return LeaveRequestModel.fromJson(
      JsonReader.wrapped(body, HrLeaveApiKeys.leaveRequestKey),
    );
  }
}
