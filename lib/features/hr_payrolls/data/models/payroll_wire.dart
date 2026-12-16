import 'package:orbit/core/constants/hr_org_wire_values.dart';
import 'package:orbit/features/hr_payrolls/domain/entities/payroll_enums.dart';

/// Maps the backend's enum values to domain enums and back. Unrecognized
/// values become `unknown`; `unknown` is never sent.
abstract final class PayrollWire {
  static PayrollStatus payrollStatus(String? raw) =>
      switch (raw?.trim().toLowerCase()) {
        HrOrgWireValues.payrollStatusDraft => PayrollStatus.draft,
        HrOrgWireValues.payrollStatusApproved => PayrollStatus.approved,
        HrOrgWireValues.payrollStatusPaid => PayrollStatus.paid,
        HrOrgWireValues.payrollStatusCancelled => PayrollStatus.cancelled,
        _ => PayrollStatus.unknown,
      };

  static String? payrollStatusToWire(PayrollStatus? value) => switch (value) {
    PayrollStatus.draft => HrOrgWireValues.payrollStatusDraft,
    PayrollStatus.approved => HrOrgWireValues.payrollStatusApproved,
    PayrollStatus.paid => HrOrgWireValues.payrollStatusPaid,
    PayrollStatus.cancelled => HrOrgWireValues.payrollStatusCancelled,
    PayrollStatus.unknown || null => null,
  };
}
