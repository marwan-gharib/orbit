import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_attendance/domain/entities/attendance_status.dart';

/// Localized text and badge tone of [AttendanceStatus].
abstract final class AttendanceLabels {
  static String status(AttendanceStatus status, Translations t) {
    final l = t.hr.attendance.status;
    return switch (status) {
      AttendanceStatus.present => l.present,
      AttendanceStatus.absent => l.absent,
      AttendanceStatus.late => l.late,
      AttendanceStatus.halfDay => l.halfDay,
      AttendanceStatus.onLeave => l.onLeave,
      AttendanceStatus.holiday => l.holiday,
      AttendanceStatus.unknown => l.unknown,
    };
  }

  static AppStatus tone(AttendanceStatus status) => switch (status) {
    AttendanceStatus.present => AppStatus.success,
    AttendanceStatus.late => AppStatus.warning,
    AttendanceStatus.halfDay => AppStatus.warning,
    AttendanceStatus.absent => AppStatus.error,
    AttendanceStatus.onLeave => AppStatus.info,
    AttendanceStatus.holiday => AppStatus.info,
    AttendanceStatus.unknown => AppStatus.neutral,
  };
}
