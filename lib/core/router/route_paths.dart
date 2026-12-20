/// Holds canonical route path strings used for navigation.
abstract final class RoutePaths {
  /// Splash screen - entry point of the app.
  static const String splash = '/splash';

  /// Onboarding flow (placeholder for future implementation).
  static const String onboarding = '/onboarding';

  /// Login screen.
  static const String login = '/login';

  /// Sign-up screen.
  static const String signup = '/signup';

  /// Pending-approval screen (account created, awaiting an admin decision).
  static const String pending = '/pending';

  /// Home screen (main app after auth).
  static const String home = '/home';

  /// CRM shell route path.
  static const String crm = '/crm';

  /// CRM opportunity detail route path.
  static const String crmOpportunityDetails = '/crm/opportunities/:id';

  static const String hr = '/hr';

  static const String hrEmployees = '/hr/employees';

  static const String hrEmployeeDetails = '/hr/employees/:id';

  static const String hrSkillCategories = '/hr/skill-categories';

  static const String hrSkills = '/hr/skills';

  static const String hrEmployeeSkills = '/hr/employee-skills';

  static const String hrAttendance = '/hr/attendance';

  static const String hrContracts = '/hr/contracts';

  static const String hrContractDetails = '/hr/contracts/:id';

  static const String hrDocuments = '/hr/documents';

  static const String hrDocumentDetails = '/hr/documents/:id';

  static const String hrHistory = '/hr/history';

  static const String hrHistoryDetails = '/hr/history/:id';

  /// Work schedules list.
  static const String hrWorkSchedules = '/hr/work-schedules';

  /// One work schedule.
  static const String hrWorkScheduleDetails = '/hr/work-schedules/:id';

  /// Public holidays list.
  static const String hrPublicHolidays = '/hr/public-holidays';

  /// One public holiday.
  static const String hrPublicHolidayDetails = '/hr/public-holidays/:id';

  /// Public holidays of one year (`year` query parameter).
  static const String hrPublicHolidaysYear = '/hr/public-holidays-year';

  /// Leave requests list.
  static const String hrLeave = '/hr/leave';

  /// One leave request, with its actions.
  static const String hrLeaveDetails = '/hr/leave/:id';

  /// New leave request form.
  static const String hrLeaveNew = '/hr/leave-new';

  /// Leave balances of the signed-in employee.
  static const String hrLeaveBalances = '/hr/leave-balances';

  /// Departments list.
  static const String hrDepartments = '/hr/departments';

  /// Job positions list.
  static const String hrJobPositions = '/hr/job-positions';

  /// Recruitment jobs list.
  static const String hrRecruitmentJobs = '/hr/recruitment-jobs';

  /// Applicants list.
  static const String hrApplicants = '/hr/applicants';

  /// Appraisals list.
  static const String hrAppraisals = '/hr/appraisals';

  /// One appraisal.
  static const String hrAppraisalDetails = '/hr/appraisals/:id';

  /// Payrolls list.
  static const String hrPayrolls = '/hr/payrolls';

  /// One payroll.
  static const String hrPayrollDetails = '/hr/payrolls/:id';
}
