import 'package:orbit/core/constants/hr_org_wire_values.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/entities/recruitment_job_enums.dart';

/// Maps the backend's enum values to domain enums and back. Unrecognized
/// values become `unknown`; `unknown` is never sent.
abstract final class RecruitmentJobWire {
  static RecruitmentJobStatus recruitmentJobStatus(String? raw) => switch (raw
      ?.trim()
      .toLowerCase()) {
    HrOrgWireValues.recruitmentJobStatusDraft => RecruitmentJobStatus.draft,
    HrOrgWireValues.recruitmentJobStatusOpen => RecruitmentJobStatus.open,
    HrOrgWireValues.recruitmentJobStatusClosed => RecruitmentJobStatus.closed,
    HrOrgWireValues.recruitmentJobStatusCancelled =>
      RecruitmentJobStatus.cancelled,
    _ => RecruitmentJobStatus.unknown,
  };

  static String? recruitmentJobStatusToWire(RecruitmentJobStatus? value) =>
      switch (value) {
        RecruitmentJobStatus.draft => HrOrgWireValues.recruitmentJobStatusDraft,
        RecruitmentJobStatus.open => HrOrgWireValues.recruitmentJobStatusOpen,
        RecruitmentJobStatus.closed =>
          HrOrgWireValues.recruitmentJobStatusClosed,
        RecruitmentJobStatus.cancelled =>
          HrOrgWireValues.recruitmentJobStatusCancelled,
        RecruitmentJobStatus.unknown || null => null,
      };
}
