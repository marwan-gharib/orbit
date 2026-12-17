import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_entity.dart';
import 'package:orbit/features/hr_leave/domain/repositories/leave_requests_repository.dart';

class GetLeaveRequestUseCase {
  const GetLeaveRequestUseCase(this._repository);

  final LeaveRequestsRepository _repository;

  Future<ApiResult<LeaveRequestEntity>> call(int leaveRequestId) =>
      _repository.getLeaveRequest(leaveRequestId);
}
