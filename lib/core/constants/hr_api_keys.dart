/// Wire field names of the HR module: response fields, query filters and the
/// wrappers of single-item responses (ARCH-10).
///
/// Names shared with other modules (`employee_id`, `first_name`, `name`,
/// `status`, `count`, `results`, `page`, ...) live in `ApiKeys` and are
/// reused from there.
abstract final class HrApiKeys {
  // ---------------------------------------------------------------------------
  // Skill categories and skills.
  // ---------------------------------------------------------------------------
  static const String skillCategoryIdKey = 'skill_category_id';
  static const String skillIdKey = 'skill_id';
  static const String skillCategoryNameKey = 'skill_category__name';

  // ---------------------------------------------------------------------------
  // Employee skills.
  // ---------------------------------------------------------------------------
  static const String employeeSkillIdKey = 'employee_skill_id';
  static const String skillNameKey = 'skill__name';
  static const String skillCategoryNestedNameKey =
      'skill__skill_category__name';
  static const String levelKey = 'level';
  static const String yearsExperienceKey = 'years_experience';

  // ---------------------------------------------------------------------------
  // Attendance.
  // ---------------------------------------------------------------------------
  static const String attendanceIdKey = 'attendance_id';
  static const String attendanceDateKey = 'attendance_date';
  static const String checkInKey = 'check_in';
  static const String checkOutKey = 'check_out';
  static const String workedMinutesKey = 'worked_minutes';
  static const String overtimeMinutesKey = 'overtime_minutes';
  static const String notesKey = 'notes';

  // ---------------------------------------------------------------------------
  // Contracts.
  // ---------------------------------------------------------------------------
  static const String contractRootKey = 'contract';
  static const String contractIdKey = 'contract_id';
  static const String contractNumberKey = 'contract_number';
  static const String contractTypeKey = 'contract_type';
  static const String employeeFirstNameKey = 'employee__first_name';
  static const String employeeLastNameKey = 'employee__last_name';
  static const String startDateKey = 'start_date';
  static const String endDateKey = 'end_date';
  static const String positionIdKey = 'position_id';
  static const String positionTitleKey = 'position__title';
  static const String scheduleIdKey = 'schedule_id';
  static const String scheduleNameKey = 'schedule__name';
  static const String wageKey = 'wage';
  static const String startDateFromKey = 'start_date_from';
  static const String startDateToKey = 'start_date_to';
  static const String endDateFromKey = 'end_date_from';
  static const String endDateToKey = 'end_date_to';

  // ---------------------------------------------------------------------------
  // Documents (`file_path` and `download_url` are server-side details the app
  // never reads: a download is requested by document id).
  // ---------------------------------------------------------------------------
  static const String documentRootKey = 'document';
  static const String documentIdKey = 'document_id';
  static const String documentTypeKey = 'document_type';
  static const String documentNameKey = 'document_name';
  static const String expiryDateKey = 'expiry_date';
  static const String uploadedByIdKey = 'uploaded_by_id';
  static const String uploadedByFirstNameKey = 'uploaded_by__first_name';
  static const String uploadedByLastNameKey = 'uploaded_by__last_name';
  static const String uploadedAtKey = 'uploaded_at';
  static const String expiryDateFromKey = 'expiry_date_from';
  static const String expiryDateToKey = 'expiry_date_to';

  // ---------------------------------------------------------------------------
  // Employee history.
  // ---------------------------------------------------------------------------
  static const String historyRootKey = 'history';
  static const String historyIdKey = 'history_id';
  static const String employeeCodeNestedKey = 'employee__employee_code';
  static const String changeTypeKey = 'change_type';
  static const String oldValueKey = 'old_value';
  static const String newValueKey = 'new_value';
  static const String changeDateKey = 'change_date';
  static const String recordedByIdKey = 'recorded_by_id';
  static const String recordedByFirstNameKey = 'recorded_by__first_name';
  static const String recordedByLastNameKey = 'recorded_by__last_name';
  static const String changeDateFromKey = 'change_date_from';
  static const String changeDateToKey = 'change_date_to';

  // ---------------------------------------------------------------------------
  // Employees (`GET /auth/employee/`).
  // ---------------------------------------------------------------------------
  static const String roleNameNestedKey = 'role__role_name';
  static const String roleIdKey = 'role_id';
  static const String nationalIdKey = 'national_id';
  static const String genderKey = 'gender';
  static const String employmentStatusKey = 'employment_status';
  static const String employmentTypeKey = 'employment_type';
  static const String hireDateKey = 'hire_date';
  static const String departmentIdKey = 'department_id';
  static const String managerIdKey = 'manager_id';
  static const String branchIdKey = 'branch_id';

  // ---------------------------------------------------------------------------
  // Query-only.
  // ---------------------------------------------------------------------------
  static const String searchKey = 'search';
}
