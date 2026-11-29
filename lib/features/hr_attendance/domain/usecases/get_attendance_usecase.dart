import 'package:orbit/core/services/employee_name_provider.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_attendance/domain/entities/attendance_entity.dart';
import 'package:orbit/features/hr_attendance/domain/params/get_attendance_params.dart';
import 'package:orbit/features/hr_attendance/domain/repositories/attendance_repository.dart';

/// Loads one page of attendance and fills in each employee's name.
///
/// Names are best effort: when they cannot be resolved the page is still
/// returned, with `employeeName` left empty.
class GetAttendanceUseCase {
  const GetAttendanceUseCase(this._repository, this._employeeNames);

  final AttendanceRepository _repository;
  final EmployeeNameProvider _employeeNames;

  Future<ApiResult<PagedResult<AttendanceEntity>>> call(
    GetAttendanceParams params,
  ) async {
    final result = await _repository.getAttendance(params);
    final page = result.dataOrNull;
    if (page == null) return result;
    final names = await _employeeNames.resolve(
      page.items.map((item) => item.employeeId),
    );
    final resolved = names.dataOrNull ?? const <int, String>{};
    return Success(
      page.mapItems(
        (item) => item.copyWith(employeeName: resolved[item.employeeId]),
      ),
    );
  }
}
