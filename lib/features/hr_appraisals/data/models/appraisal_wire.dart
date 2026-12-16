import 'package:orbit/core/constants/hr_org_wire_values.dart';
import 'package:orbit/features/hr_appraisals/domain/entities/appraisal_enums.dart';

/// Maps the backend's enum values to domain enums and back. Unrecognized
/// values become `unknown`; `unknown` is never sent.
abstract final class AppraisalWire {
  static AppraisalStatus appraisalStatus(String? raw) =>
      switch (raw?.trim().toLowerCase()) {
        HrOrgWireValues.appraisalStatusDraft => AppraisalStatus.draft,
        HrOrgWireValues.appraisalStatusInProgress => AppraisalStatus.inProgress,
        HrOrgWireValues.appraisalStatusDone => AppraisalStatus.done,
        HrOrgWireValues.appraisalStatusCancelled => AppraisalStatus.cancelled,
        _ => AppraisalStatus.unknown,
      };

  static String? appraisalStatusToWire(AppraisalStatus? value) =>
      switch (value) {
        AppraisalStatus.draft => HrOrgWireValues.appraisalStatusDraft,
        AppraisalStatus.inProgress => HrOrgWireValues.appraisalStatusInProgress,
        AppraisalStatus.done => HrOrgWireValues.appraisalStatusDone,
        AppraisalStatus.cancelled => HrOrgWireValues.appraisalStatusCancelled,
        AppraisalStatus.unknown || null => null,
      };
}
