/// Holds backend endpoint path constants in one place.
abstract final class Endpoints {
  /// Sign in with email and password; returns tokens plus the user profile.
  static const String authLogin = '/auth/login/';

  /// Create a pending account; returns no tokens.
  static const String authSignup = '/auth/signup/';

  /// Revoke the refresh token; requires the Bearer access token.
  static const String authLogout = '/auth/logout/';

  /// Exchange an existing refresh token for a fresh access token.
  static const String authRefresh = '/auth/refresh/';

  /// Check an account's employment status by email (GET with a JSON body —
  /// isolated in `AuthRemoteDataSource` so it can change in one place).
  static const String authEmployeeStatus = '/auth/get_employee_status/';

  /// Mobile SSO endpoint for Google authentication.
  static const String authSsoMobile = '/auth/sso_mobile/';

  // ---------------------------------------------------------------------------
  // CRM — interactions, customer notes and the opportunities view.
  // ---------------------------------------------------------------------------

  /// List/search/create interactions. PATCH updates one interaction; DELETE
  /// carries `interaction_id` in the request BODY, not the URL.
  static const String crmInteractions = '/crm/interactions/';

  /// List (`?customer_id=`) and create customer notes.
  static const String crmCustomerNotes = '/crm/customer-notes/';

  /// Update/delete one note — note id in the path, not the body.
  static String crmCustomerNoteById(int noteId) => '$crmCustomerNotes$noteId/';

  /// Paged opportunities view (`page`, `page_size` plus filter queries).
  static const String crmOpportunitiesView = '/crm/opportunities_view/';

  /// CRM dashboard overview: KPIs, pipeline by stage, expected closings by
  /// month, win ratio and the sales team ranking (one GET, no parameters).
  static const String crmOverview = '/crm/overview/';

  // ---------------------------------------------------------------------------
  // HR — employees, skills, attendance, contracts, documents and history.
  // Every path below is read-only (GET) and follows the API base URL as is.
  // ---------------------------------------------------------------------------

  /// Paged employee directory (`page`, `page_size` plus exact-match filters).
  static const String authEmployees = '/auth/employee/';

  /// Paged skill categories (no trailing slash — the backend route has none).
  static const String hrSkillCategories = '/hr/skill-categories';

  /// Paged skills catalog (no trailing slash).
  static const String hrSkills = '/hr/skills';

  /// Paged employee skills (no trailing slash).
  static const String hrEmployeeSkills = '/hr/employee-skills';

  /// Paged attendance records, one exact date filter at most.
  static const String hrAttendance = '/hr/attendance/';

  /// Paged contracts; with `?contract_id=` the same route returns one
  /// contract wrapped in `{contract: ...}`.
  static const String hrContracts = '/hr/contracts/';

  /// Paged document metadata; with `?document_id=` the same route returns one
  /// document wrapped in `{document: ...}`.
  static const String hrDocuments = '/hr/documents/';

  /// Binary file of one document (`?document_id=`); not JSON.
  static const String hrDocumentDownload = '/hr/documents/download/';

  /// Paged career history; with `?history_id=` the same route returns one
  /// entry wrapped in `{history: ...}`.
  static const String hrEmployeeHistory = '/hr/employee-history/';

  // HR — organisation, leave, recruitment, appraisals, payroll, dashboard.
  static const String hrWorkSchedules = '/hr/work-schedules/';
  static const String hrPublicHolidays = '/hr/public-holidays/';
  static const String hrLeaveTypes = '/hr/leave-types/';
  static const String hrLeaveBalances = '/hr/leave-balances/';
  static const String hrLeaveRequests = '/hr/leave-requests/';
  static const String hrLeavePreview = '/hr/leave-requests/preview/';
  static const String hrDepartments = '/hr/departments/';
  static const String hrJobPositions = '/hr/job-positions/';
  static const String hrRecruitmentJobs = '/hr/recruitment-jobs/';
  static const String hrApplicants = '/hr/applicants/';
  static const String hrApplicantCv = '/hr/applicants/cv/';
  static const String hrAppraisals = '/hr/appraisals/';
  static const String hrPayrolls = '/hr/payrolls/';
  static const String hrDashboard = '/hr/dashboard/';
}
