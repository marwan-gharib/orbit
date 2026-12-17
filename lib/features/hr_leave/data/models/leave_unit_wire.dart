import 'package:orbit/core/constants/hr_org_wire_values.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_unit.dart';

/// Maps the backend's enum values to domain enums and back. Unrecognized
/// values become `unknown`; `unknown` is never sent.
abstract final class LeaveUnitWire {
  static LeaveUnit leaveUnit(String? raw) =>
      switch (raw?.trim().toLowerCase()) {
        HrOrgWireValues.leaveUnitDays => LeaveUnit.days,
        HrOrgWireValues.leaveUnitHours => LeaveUnit.hours,
        _ => LeaveUnit.unknown,
      };

  static String? leaveUnitToWire(LeaveUnit? value) => switch (value) {
    LeaveUnit.days => HrOrgWireValues.leaveUnitDays,
    LeaveUnit.hours => HrOrgWireValues.leaveUnitHours,
    LeaveUnit.unknown || null => null,
  };
}
