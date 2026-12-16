import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_type_entity.dart';
import 'package:orbit/features/hr_leave/domain/repositories/leave_lookups_repository.dart';

class GetLeaveTypesUseCase {
  const GetLeaveTypesUseCase(this._repository);

  final LeaveLookupsRepository _repository;

  Future<ApiResult<List<LeaveTypeEntity>>> call(bool includeInactive) =>
      _repository.getTypes(includeInactive);
}
