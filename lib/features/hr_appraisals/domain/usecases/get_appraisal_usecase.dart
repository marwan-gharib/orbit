import 'package:orbit/core/services/employee_name_provider.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_appraisals/domain/entities/appraisal_entity.dart';
import 'package:orbit/features/hr_appraisals/domain/repositories/appraisals_repository.dart';

/// Loads one item and fills in employee names (best effort).
class GetAppraisalUseCase {
  const GetAppraisalUseCase(this._repository, this._employeeNames);

  final AppraisalsRepository _repository;
  final EmployeeNameProvider _employeeNames;

  Future<ApiResult<AppraisalEntity>> call(int appraisalId) async {
    final result = await _repository.getAppraisal(appraisalId);
    final item = result.dataOrNull;
    if (item == null) return result;
    final names = await _employeeNames.resolve(
      [item.employeeId, item.reviewerId].nonNulls,
    );
    final resolved = names.dataOrNull ?? const <int, String>{};
    return Success(
      item.copyWith(
        employeeName: resolved[item.employeeId],
        reviewerName: resolved[item.reviewerId],
      ),
    );
  }
}
