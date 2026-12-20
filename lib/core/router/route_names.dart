/// Holds unique route name constants used as navigation keys.
abstract final class RouteNames {
  /// Splash screen route name.
  static const String splash = 'splash';

  /// Onboarding flow route name (placeholder for future implementation).
  static const String onboarding = 'onboarding';

  /// Login screen route name.
  static const String login = 'login';

  /// Sign-up screen route name.
  static const String signup = 'signup';

  /// Pending-approval screen route name.
  static const String pending = 'pending';

  /// Home screen route name.
  static const String home = 'home';

  /// CRM shell route name.
  static const String crm = 'crm';

  /// CRM opportunity detail route name.
  static const String crmOpportunityDetails = 'crmOpportunityDetails';

  static const String hr = 'hr';

  static const String hrEmployees = 'hrEmployees';

  static const String hrEmployeeDetails = 'hrEmployeeDetails';

  static const String hrSkillCategories = 'hrSkillCategories';

  static const String hrSkills = 'hrSkills';

  static const String hrEmployeeSkills = 'hrEmployeeSkills';

  static const String hrAttendance = 'hrAttendance';

  static const String hrContracts = 'hrContracts';

  static const String hrContractDetails = 'hrContractDetails';

  static const String hrDocuments = 'hrDocuments';

  static const String hrDocumentDetails = 'hrDocumentDetails';

  static const String hrHistory = 'hrHistory';

  static const String hrHistoryDetails = 'hrHistoryDetails';

  /// Work schedules list.
  static const String hrWorkSchedules = 'hrWorkSchedules';

  /// One work schedule.
  static const String hrWorkScheduleDetails = 'hrWorkScheduleDetails';

  /// Public holidays list.
  static const String hrPublicHolidays = 'hrPublicHolidays';

  /// One public holiday.
  static const String hrPublicHolidayDetails = 'hrPublicHolidayDetails';

  /// Public holidays of one year (`year` query parameter).
  static const String hrPublicHolidaysYear = 'hrPublicHolidaysYear';

  /// Leave requests list.
  static const String hrLeave = 'hrLeave';

  /// One leave request, with its actions.
  static const String hrLeaveDetails = 'hrLeaveDetails';

  /// New leave request form.
  static const String hrLeaveNew = 'hrLeaveNew';

  /// Leave balances of the signed-in employee.
  static const String hrLeaveBalances = 'hrLeaveBalances';

  /// Departments list.
  static const String hrDepartments = 'hrDepartments';

  /// Job positions list.
  static const String hrJobPositions = 'hrJobPositions';

  /// Recruitment jobs list.
  static const String hrRecruitmentJobs = 'hrRecruitmentJobs';

  /// Applicants list.
  static const String hrApplicants = 'hrApplicants';

  /// Appraisals list.
  static const String hrAppraisals = 'hrAppraisals';

  /// One appraisal.
  static const String hrAppraisalDetails = 'hrAppraisalDetails';

  /// Payrolls list.
  static const String hrPayrolls = 'hrPayrolls';

  /// One payroll.
  static const String hrPayrollDetails = 'hrPayrollDetails';
}
