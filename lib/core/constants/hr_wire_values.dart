/// Enum values exactly as the HR backend sends and accepts them (ARCH-10).
///
/// Domain enums stay free of wire text; each feature's data layer maps these
/// constants to its enums and back.
abstract final class HrWireValues {
  // ---------------------------------------------------------------------------
  // Employee gender. Responses capitalize it (`Male`), queries are lowercase,
  // so parsing lower-cases first and requests send these values as they are.
  // ---------------------------------------------------------------------------
  static const String genderMale = 'male';
  static const String genderFemale = 'female';

  // ---------------------------------------------------------------------------
  // Employee employment status.
  // ---------------------------------------------------------------------------
  static const String employmentStatusActive = 'active';
  static const String employmentStatusOnLeave = 'on_leave';
  static const String employmentStatusSuspended = 'suspended';
  static const String employmentStatusTerminated = 'terminated';
  static const String employmentStatusProbation = 'probation';

  // ---------------------------------------------------------------------------
  // Employee employment type.
  // ---------------------------------------------------------------------------
  static const String employmentTypeFullTime = 'full_time';
  static const String employmentTypePartTime = 'part_time';
  static const String employmentTypeContract = 'contract';
  static const String employmentTypeIntern = 'intern';

  // ---------------------------------------------------------------------------
  // Attendance status.
  // ---------------------------------------------------------------------------
  static const String attendancePresent = 'present';
  static const String attendanceAbsent = 'absent';
  static const String attendanceLate = 'late';
  static const String attendanceHalfDay = 'half_day';
  static const String attendanceOnLeave = 'on_leave';
  static const String attendanceHoliday = 'holiday';

  // ---------------------------------------------------------------------------
  // Contract type, status and currency.
  // ---------------------------------------------------------------------------
  static const String contractTypePermanent = 'permanent';
  static const String contractTypeFixedTerm = 'fixed_term';
  static const String contractTypeTemporary = 'temporary';
  static const String contractTypeIntern = 'intern';
  static const String contractTypeContractor = 'contractor';

  static const String contractStatusDraft = 'draft';
  static const String contractStatusRunning = 'running';
  static const String contractStatusExpired = 'expired';
  static const String contractStatusTerminated = 'terminated';

  static const String currencyEgp = 'EGP';
  static const String currencyUsd = 'USD';

  // ---------------------------------------------------------------------------
  // Document type.
  // ---------------------------------------------------------------------------
  static const String documentTypeNationalId = 'national_id';
  static const String documentTypePassport = 'passport';
  static const String documentTypeContract = 'contract';
  static const String documentTypeCv = 'cv';
  static const String documentTypeCertificate = 'certificate';
  static const String documentTypeOther = 'other';

  // ---------------------------------------------------------------------------
  // Employee history change type.
  // ---------------------------------------------------------------------------
  static const String changePromotion = 'promotion';
  static const String changeTransfer = 'transfer';
  static const String changeSalaryChange = 'salary_change';
  static const String changeStatusChange = 'status_change';
  static const String changePositionChange = 'position_change';
  static const String changeOther = 'other';

  // ---------------------------------------------------------------------------
  // Employee skill level. The wire value is an integer, not text.
  // ---------------------------------------------------------------------------
  static const int skillLevelBeginner = 1;
  static const int skillLevelIntermediate = 2;
  static const int skillLevelAdvanced = 3;
  static const int skillLevelExpert = 4;
}
