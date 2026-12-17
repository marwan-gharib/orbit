import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_receipt_entity.dart';
import 'package:orbit/features/hr_leave/domain/params/create_leave_request_params.dart';
import 'package:orbit/features/hr_leave/domain/repositories/leave_actions_repository.dart';

class CreateLeaveRequestUseCase {
  const CreateLeaveRequestUseCase(this._repository);

  final LeaveActionsRepository _repository;

  Future<ApiResult<LeaveReceiptEntity>> call(CreateLeaveRequestParams params) =>
      _repository.create(params);
}
