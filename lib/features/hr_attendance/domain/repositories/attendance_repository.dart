import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_attendance/domain/entities/attendance_entity.dart';
import 'package:orbit/features/hr_attendance/domain/params/get_attendance_params.dart';

abstract interface class AttendanceRepository {
  Future<ApiResult<PagedResult<AttendanceEntity>>> getAttendance(
    GetAttendanceParams params,
  );
}
