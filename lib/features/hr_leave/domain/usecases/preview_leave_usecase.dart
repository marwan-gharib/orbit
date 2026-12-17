import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_preview_entity.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_preview_params.dart';
import 'package:orbit/features/hr_leave/domain/repositories/leave_lookups_repository.dart';

class PreviewLeaveUseCase {
  const PreviewLeaveUseCase(this._repository);

  final LeaveLookupsRepository _repository;

  Future<ApiResult<LeavePreviewEntity>> call(LeavePreviewParams params) =>
      _repository.preview(params);
}
