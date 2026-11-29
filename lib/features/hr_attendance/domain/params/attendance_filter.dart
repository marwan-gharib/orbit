import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_attendance/domain/entities/attendance_status.dart';

/// Active filters of the attendance list; an unset field means "no
/// filter on it".
final class AttendanceFilter extends Equatable {
  const AttendanceFilter({
    this.attendanceId,
    this.employeeId,
    this.attendanceDate,
    this.status,
  });

  final int? attendanceId;
  final int? employeeId;
  final DateTime? attendanceDate;
  final AttendanceStatus? status;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  AttendanceFilter copyWith({
    int? Function()? attendanceId,
    int? Function()? employeeId,
    DateTime? Function()? attendanceDate,
    AttendanceStatus? Function()? status,
  }) => AttendanceFilter(
    attendanceId: attendanceId != null ? attendanceId() : this.attendanceId,
    employeeId: employeeId != null ? employeeId() : this.employeeId,
    attendanceDate: attendanceDate != null
        ? attendanceDate()
        : this.attendanceDate,
    status: status != null ? status() : this.status,
  );

  @override
  List<Object?> get props => [attendanceId, employeeId, attendanceDate, status];
}
