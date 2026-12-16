import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_leave/data/datasources/remote/leave_actions_remote_data_source.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_receipt_entity.dart';
import 'package:orbit/features/hr_leave/domain/params/change_leave_status_params.dart';
import 'package:orbit/features/hr_leave/domain/params/create_leave_request_params.dart';
import 'package:orbit/features/hr_leave/domain/repositories/leave_actions_repository.dart';

class LeaveActionsRepositoryImpl implements LeaveActionsRepository {
  const LeaveActionsRepositoryImpl(this._remote);

  final LeaveActionsRemoteDataSource _remote;

  @override
  Future<ApiResult<LeaveReceiptEntity>> create(
    CreateLeaveRequestParams params,
  ) async {
    try {
      final model = await _remote.create(params);
      return Success(model.toEntity());
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }

  @override
  Future<ApiResult<void>> changeStatus(ChangeLeaveStatusParams params) async {
    try {
      await _remote.changeStatus(
        leaveId: params.leaveId,
        status: params.status,
        reviewerComment: params.reviewerComment,
      );
      return const Success(null);
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }

  @override
  Future<ApiResult<void>> delete(int leaveId) async {
    try {
      await _remote.delete(leaveId);
      return const Success(null);
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
