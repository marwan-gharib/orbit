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
}
