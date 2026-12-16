import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_leave/domain/params/change_leave_status_params.dart';
import 'package:orbit/features/hr_leave/domain/repositories/leave_actions_repository.dart';

class ChangeLeaveStatusUseCase {
  const ChangeLeaveStatusUseCase(this._repository);

  final LeaveActionsRepository _repository;

  Future<ApiResult<void>> call(ChangeLeaveStatusParams params) =>
      _repository.changeStatus(params);
}
