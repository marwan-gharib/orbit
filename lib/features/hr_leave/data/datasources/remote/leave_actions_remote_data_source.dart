import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_leave_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/features/hr_leave/data/models/leave_receipt_model.dart';
import 'package:orbit/features/hr_leave/data/models/leave_request_wire.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_enums.dart';
import 'package:orbit/features/hr_leave/domain/params/create_leave_request_params.dart';

/// Writes of the leave requests endpoint.
class LeaveActionsRemoteDataSource {
  const LeaveActionsRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<LeaveReceiptModel> create(CreateLeaveRequestParams params) async {
    final body = await _client.post(
      Endpoints.hrLeaveRequests,
      data: QueryParams.compact({
        HrLeaveApiKeys.leaveTypeIdKey: params.leaveTypeId,
        HrOrgApiKeys.dateFromKey: QueryParams.date(params.dateFrom),
        HrOrgApiKeys.dateToKey: QueryParams.date(params.dateTo),
        ApiKeys.statusKey: LeaveRequestWire.leaveStatusToWire(
          params.submit ? LeaveStatus.submitted : LeaveStatus.draft,
        ),
        ApiKeys.employeeIdKey: params.employeeId,
        HrLeaveApiKeys.approverIdKey: params.approverId,
        HrLeaveApiKeys.employeeCommentKey: params.employeeComment,
        HrLeaveApiKeys.requestedAmountKey: params.requestedAmount,
      }),
    );
    return LeaveReceiptModel.fromJson(JsonReader.object(body));
  }

  Future<void> changeStatus({
    required int leaveId,
    required LeaveStatus status,
    String? reviewerComment,
  }) async {
    await _client.patch(
      Endpoints.hrLeaveRequests,
      data: QueryParams.compact({
        HrLeaveApiKeys.leaveIdKey: leaveId,
        ApiKeys.statusKey: LeaveRequestWire.leaveStatusToWire(status),
        HrLeaveApiKeys.reviewerCommentKey: reviewerComment,
      }),
    );
  }

  /// The id goes in the request body, not the URL.
  Future<void> delete(int leaveId) async {
    await _client.delete(
      Endpoints.hrLeaveRequests,
      data: {HrLeaveApiKeys.leaveIdKey: leaveId},
    );
  }
}
