import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_leave/domain/repositories/leave_actions_repository.dart';

class DeleteLeaveRequestUseCase {
  const DeleteLeaveRequestUseCase(this._repository);

  final LeaveActionsRepository _repository;

  Future<ApiResult<void>> call(int leaveId) => _repository.delete(leaveId);
}
