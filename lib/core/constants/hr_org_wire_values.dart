/// Enum values of the leave, recruitment, appraisal and payroll endpoints,
/// exactly as the backend sends and accepts them (ARCH-10).
abstract final class HrOrgWireValues {
  static const String recruitmentJobStatusDraft = 'draft';
  static const String recruitmentJobStatusOpen = 'open';
  static const String recruitmentJobStatusClosed = 'closed';
  static const String recruitmentJobStatusCancelled = 'cancelled';
  static const String applicantStageNew = 'new';
  static const String applicantStageScreening = 'screening';
  static const String applicantStageInterview = 'interview';
  static const String applicantStageOffer = 'offer';
  static const String applicantStageHired = 'hired';
  static const String applicantStageRefused = 'refused';
  static const String appraisalStatusDraft = 'draft';
  static const String appraisalStatusInProgress = 'in_progress';
  static const String appraisalStatusDone = 'done';
  static const String appraisalStatusCancelled = 'cancelled';
  static const String payrollStatusDraft = 'draft';
  static const String payrollStatusApproved = 'approved';
  static const String payrollStatusPaid = 'paid';
  static const String payrollStatusCancelled = 'cancelled';
  static const String currencyDefault = 'EGP';
  static const String leaveUnitDays = 'days';
  static const String leaveUnitHours = 'hours';
  static const String leaveStatusDraft = 'draft';
  static const String leaveStatusSubmitted = 'submitted';
  static const String leaveStatusApproved = 'approved';
  static const String leaveStatusRefused = 'refused';
  static const String leaveStatusCancelled = 'cancelled';
}
