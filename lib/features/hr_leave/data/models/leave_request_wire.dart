import 'package:orbit/core/constants/hr_org_wire_values.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_enums.dart';

/// Maps the backend's enum values to domain enums and back. Unrecognized
/// values become `unknown`; `unknown` is never sent.
abstract final class LeaveRequestWire {
  static LeaveStatus leaveStatus(String? raw) =>
      switch (raw?.trim().toLowerCase()) {
        HrOrgWireValues.leaveStatusDraft => LeaveStatus.draft,
        HrOrgWireValues.leaveStatusSubmitted => LeaveStatus.submitted,
        HrOrgWireValues.leaveStatusApproved => LeaveStatus.approved,
        HrOrgWireValues.leaveStatusRefused => LeaveStatus.refused,
        HrOrgWireValues.leaveStatusCancelled => LeaveStatus.cancelled,
        _ => LeaveStatus.unknown,
      };

  static String? leaveStatusToWire(LeaveStatus? value) => switch (value) {
    LeaveStatus.draft => HrOrgWireValues.leaveStatusDraft,
    LeaveStatus.submitted => HrOrgWireValues.leaveStatusSubmitted,
    LeaveStatus.approved => HrOrgWireValues.leaveStatusApproved,
    LeaveStatus.refused => HrOrgWireValues.leaveStatusRefused,
    LeaveStatus.cancelled => HrOrgWireValues.leaveStatusCancelled,
    LeaveStatus.unknown || null => null,
  };
}
