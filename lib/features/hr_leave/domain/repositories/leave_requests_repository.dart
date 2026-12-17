import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_entity.dart';
import 'package:orbit/features/hr_leave/domain/params/get_leave_requests_params.dart';

abstract interface class LeaveRequestsRepository {
  Future<ApiResult<PagedResult<LeaveRequestEntity>>> getLeaveRequests(
    GetLeaveRequestsParams params,
  );

  Future<ApiResult<LeaveRequestEntity>> getLeaveRequest(int leaveRequestId);
}
