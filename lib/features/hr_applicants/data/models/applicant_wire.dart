import 'package:orbit/core/constants/hr_org_wire_values.dart';
import 'package:orbit/features/hr_applicants/domain/entities/applicant_enums.dart';

/// Maps the backend's enum values to domain enums and back. Unrecognized
/// values become `unknown`; `unknown` is never sent.
abstract final class ApplicantWire {
  static ApplicantStage applicantStage(String? raw) =>
      switch (raw?.trim().toLowerCase()) {
        HrOrgWireValues.applicantStageNew => ApplicantStage.newApplicant,
        HrOrgWireValues.applicantStageScreening => ApplicantStage.screening,
        HrOrgWireValues.applicantStageInterview => ApplicantStage.interview,
        HrOrgWireValues.applicantStageOffer => ApplicantStage.offer,
        HrOrgWireValues.applicantStageHired => ApplicantStage.hired,
        HrOrgWireValues.applicantStageRefused => ApplicantStage.refused,
        _ => ApplicantStage.unknown,
      };

  static String? applicantStageToWire(ApplicantStage? value) => switch (value) {
    ApplicantStage.newApplicant => HrOrgWireValues.applicantStageNew,
    ApplicantStage.screening => HrOrgWireValues.applicantStageScreening,
    ApplicantStage.interview => HrOrgWireValues.applicantStageInterview,
    ApplicantStage.offer => HrOrgWireValues.applicantStageOffer,
    ApplicantStage.hired => HrOrgWireValues.applicantStageHired,
    ApplicantStage.refused => HrOrgWireValues.applicantStageRefused,
    ApplicantStage.unknown || null => null,
  };
}
