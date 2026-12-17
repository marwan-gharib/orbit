import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_entity.dart';
import 'package:orbit/features/hr_leave/domain/params/get_leave_requests_params.dart';
import 'package:orbit/features/hr_leave/domain/repositories/leave_requests_repository.dart';

class GetLeaveRequestsUseCase {
  const GetLeaveRequestsUseCase(this._repository);

  final LeaveRequestsRepository _repository;

  Future<ApiResult<PagedResult<LeaveRequestEntity>>> call(
    GetLeaveRequestsParams params,
  ) => _repository.getLeaveRequests(params);
}
