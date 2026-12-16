import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_receipt_entity.dart';
import 'package:orbit/features/hr_leave/domain/params/change_leave_status_params.dart';
import 'package:orbit/features/hr_leave/domain/params/create_leave_request_params.dart';

abstract interface class LeaveActionsRepository {
  Future<ApiResult<LeaveReceiptEntity>> create(CreateLeaveRequestParams params);

  Future<ApiResult<void>> changeStatus(ChangeLeaveStatusParams params);

  Future<ApiResult<void>> delete(int leaveId);
}
