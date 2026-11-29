import 'package:orbit/core/constants/hr_wire_values.dart';
import 'package:orbit/features/hr_attendance/domain/entities/attendance_status.dart';

/// Maps the backend's enum values to domain enums and back. Unrecognized
/// values become `unknown`; `unknown` is never sent as a filter.
abstract final class AttendanceWire {
  static AttendanceStatus status(String? raw) =>
      switch (raw?.trim().toLowerCase()) {
        HrWireValues.attendancePresent => AttendanceStatus.present,
        HrWireValues.attendanceAbsent => AttendanceStatus.absent,
        HrWireValues.attendanceLate => AttendanceStatus.late,
        HrWireValues.attendanceHalfDay => AttendanceStatus.halfDay,
        HrWireValues.attendanceOnLeave => AttendanceStatus.onLeave,
        HrWireValues.attendanceHoliday => AttendanceStatus.holiday,
        _ => AttendanceStatus.unknown,
      };

  static String? statusToWire(AttendanceStatus? value) => switch (value) {
    AttendanceStatus.present => HrWireValues.attendancePresent,
    AttendanceStatus.absent => HrWireValues.attendanceAbsent,
    AttendanceStatus.late => HrWireValues.attendanceLate,
    AttendanceStatus.halfDay => HrWireValues.attendanceHalfDay,
    AttendanceStatus.onLeave => HrWireValues.attendanceOnLeave,
    AttendanceStatus.holiday => HrWireValues.attendanceHoliday,
    AttendanceStatus.unknown || null => null,
  };
}
