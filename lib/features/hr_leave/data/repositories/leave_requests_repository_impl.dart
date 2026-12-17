import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_leave/data/datasources/remote/leave_requests_remote_data_source.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_entity.dart';
import 'package:orbit/features/hr_leave/domain/params/get_leave_requests_params.dart';
import 'package:orbit/features/hr_leave/domain/repositories/leave_requests_repository.dart';

class LeaveRequestsRepositoryImpl implements LeaveRequestsRepository {
  const LeaveRequestsRepositoryImpl(this._remote);

  final LeaveRequestsRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<LeaveRequestEntity>>> getLeaveRequests(
    GetLeaveRequestsParams params,
  ) async {
    try {
      final page = await _remote.getLeaveRequests(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }

  @override
  Future<ApiResult<LeaveRequestEntity>> getLeaveRequest(
    int leaveRequestId,
  ) async {
    try {
      final model = await _remote.getLeaveRequest(leaveRequestId);
      return Success(model.toEntity());
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
