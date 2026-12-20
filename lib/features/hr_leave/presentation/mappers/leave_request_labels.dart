import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_enums.dart';

/// Localized text and badge tone of the leave requests enums.
abstract final class LeaveRequestLabels {
  static String status(LeaveStatus value, Translations t) {
    final l = t.hr.leave.status;
    return switch (value) {
      LeaveStatus.draft => l.draft,
      LeaveStatus.submitted => l.submitted,
      LeaveStatus.approved => l.approved,
      LeaveStatus.refused => l.refused,
      LeaveStatus.cancelled => l.cancelled,
      LeaveStatus.unknown => l.unknown,
    };
  }

  static AppStatus statusTone(LeaveStatus value) => switch (value) {
    LeaveStatus.draft => AppStatus.info,
    LeaveStatus.submitted => AppStatus.warning,
    LeaveStatus.approved => AppStatus.success,
    LeaveStatus.refused => AppStatus.error,
    LeaveStatus.cancelled => AppStatus.neutral,
    LeaveStatus.unknown => AppStatus.neutral,
  };
}
