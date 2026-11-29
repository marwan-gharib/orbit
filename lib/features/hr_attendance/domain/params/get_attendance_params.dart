import 'package:orbit/features/hr_attendance/domain/params/attendance_filter.dart';

/// One page request for the Attendance list: the active filter plus the page.
final class GetAttendanceParams {
  const GetAttendanceParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final AttendanceFilter filter;
  final int page;
  final int pageSize;
}
