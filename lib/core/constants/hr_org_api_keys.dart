/// Wire field names of schedules, holidays, organisation, recruitment, appraisals and payroll (ARCH-10). Names already in `ApiKeys` or
/// `HrApiKeys` are reused from there.
abstract final class HrOrgApiKeys {
  static const String lineIdKey = 'line_id';
  static const String weekdayKey = 'weekday';
  static const String startTimeKey = 'start_time';
  static const String endTimeKey = 'end_time';
  static const String breakMinutesKey = 'break_minutes';
  static const String timezoneNameKey = 'timezone_name';
  static const String hoursPerWeekKey = 'hours_per_week';
  static const String activeKey = 'active';
  static const String employeeCountKey = 'employee_count';
  static const String contractCountKey = 'contract_count';
  static const String scheduleKey = 'schedule';
  static const String linesKey = 'lines';
  static const String holidayIdKey = 'holiday_id';
  static const String dateKey = 'date';
  static const String isRecurringKey = 'is_recurring';
  static const String occursOnKey = 'occurs_on';
  static const String dateFromKey = 'date_from';
  static const String dateToKey = 'date_to';
  static const String holidayKey = 'holiday';
  static const String departmentNameKey = 'department_name';
  static const String parentDepartmentIdKey = 'parent_department_id';
  static const String expectedEmployeeCountKey = 'expected_employee_count';
  static const String jobIdKey = 'job_id';
  static const String departmentDepartmentNameKey =
      'department__department_name';
  static const String openingsKey = 'openings';
  static const String recruiterIdKey = 'recruiter_id';
  static const String recruiterFirstNameKey = 'recruiter__first_name';
  static const String recruiterLastNameKey = 'recruiter__last_name';
  static const String openedAtKey = 'opened_at';
  static const String applicantsCountKey = 'applicants_count';
  static const String applicantIdKey = 'applicant_id';
  static const String jobTitleKey = 'job__title';
  static const String interviewDateKey = 'interview_date';
  static const String hiredEmployeeIdKey = 'hired_employee_id';
  static const String hiredEmployeeEmployeeCodeKey =
      'hired_employee__employee_code';
  static const String cvDownloadUrlKey = 'cv_download_url';
  static const String interviewFromKey = 'interview_from';
  static const String interviewToKey = 'interview_to';
  static const String appraisalIdKey = 'appraisal_id';
  static const String reviewerIdKey = 'reviewer_id';
  static const String periodStartKey = 'period_start';
  static const String periodEndKey = 'period_end';
  static const String employeeFeedbackKey = 'employee_feedback';
  static const String managerFeedbackKey = 'manager_feedback';
  static const String ratingKey = 'rating';
  static const String goalsKey = 'goals';
  static const String payrollIdKey = 'payroll_id';
  static const String baseSalaryKey = 'base_salary';
  static const String allowancesKey = 'allowances';
  static const String deductionsKey = 'deductions';
  static const String netPayKey = 'net_pay';
  static const String paymentDateKey = 'payment_date';
  static const String yearKey = 'year';
}
