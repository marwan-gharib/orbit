import 'package:orbit/core/router/route_paths.dart';

/// Builds HR navigation targets so features link to each other through the
/// router (never by importing each other) and share one definition of the
/// path and query parameter names.
///
/// The `employee*` and `skill*` query parameters scope a list to one employee
/// or skill; the name is only shown on the filter chip, the id does the
/// filtering.
abstract final class HrRouteLocations {
  /// Query parameter of the skills list: only skills of this category.
  static const String categoryIdParam = 'categoryId';

  /// Query parameter of the skills list: the category's display name, shown
  /// on the filter chip.
  static const String categoryNameParam = 'categoryName';

  /// Query parameter: only records of this employee.
  static const String employeeIdParam = 'employeeId';

  /// Query parameter: the employee's display name, shown on the filter chip.
  static const String employeeNameParam = 'employeeName';

  /// Query parameter of the employee skills list: only this skill.
  static const String skillIdParam = 'skillId';

  /// Query parameter of the employee skills list: the skill's display name.
  static const String skillNameParam = 'skillName';

  /// Query parameter of the applicants list: only applicants of this job.
  static const String jobIdParam = 'jobId';

  /// Query parameter of the applicants list: the job's title, shown on the
  /// filter chip.
  static const String jobTitleParam = 'jobTitle';

  /// Query parameter of the year view of public holidays.
  static const String yearParam = 'year';

  /// Query parameter of the appraisals and payrolls lists: the status to
  /// start with, by its enum name (for example `inProgress`).
  static const String statusParam = 'status';

  /// Path parameter of the details routes.
  static const String idParam = 'id';

  static String employeeDetails(int employeeId) =>
      _withId(RoutePaths.hrEmployeeDetails, employeeId);

  static String contractDetails(int contractId) =>
      _withId(RoutePaths.hrContractDetails, contractId);

  static String documentDetails(int documentId) =>
      _withId(RoutePaths.hrDocumentDetails, documentId);

  static String historyDetails(int historyId) =>
      _withId(RoutePaths.hrHistoryDetails, historyId);

  static String workScheduleDetails(int scheduleId) =>
      _withId(RoutePaths.hrWorkScheduleDetails, scheduleId);

  static String publicHolidayDetails(int holidayId) =>
      _withId(RoutePaths.hrPublicHolidayDetails, holidayId);

  static String publicHolidaysYear(int year) =>
      _location(RoutePaths.hrPublicHolidaysYear, {yearParam: year});

  static String leaveDetails(int leaveId) =>
      _withId(RoutePaths.hrLeaveDetails, leaveId);

  static String appraisalDetails(int appraisalId) =>
      _withId(RoutePaths.hrAppraisalDetails, appraisalId);

  static String payrollDetails(int payrollId) =>
      _withId(RoutePaths.hrPayrollDetails, payrollId);

  static String applicants({int? jobId, String? jobTitle}) => _location(
    RoutePaths.hrApplicants,
    {jobIdParam: jobId, jobTitleParam: jobTitle},
  );

  static String leave({int? employeeId, String? employeeName}) => _location(
    RoutePaths.hrLeave,
    {employeeIdParam: employeeId, employeeNameParam: employeeName},
  );

  static String appraisals({
    int? employeeId,
    String? employeeName,
    String? status,
  }) => _location(RoutePaths.hrAppraisals, {
    employeeIdParam: employeeId,
    employeeNameParam: employeeName,
    statusParam: status,
  });

  static String payrolls({
    int? employeeId,
    String? employeeName,
    String? status,
  }) => _location(RoutePaths.hrPayrolls, {
    employeeIdParam: employeeId,
    employeeNameParam: employeeName,
    statusParam: status,
  });

  static String skills({int? categoryId, String? categoryName}) => _location(
    RoutePaths.hrSkills,
    {categoryIdParam: categoryId, categoryNameParam: categoryName},
  );

  static String employeeSkills({
    int? employeeId,
    String? employeeName,
    int? skillId,
    String? skillName,
  }) => _location(RoutePaths.hrEmployeeSkills, {
    employeeIdParam: employeeId,
    employeeNameParam: employeeName,
    skillIdParam: skillId,
    skillNameParam: skillName,
  });

  static String attendance({int? employeeId, String? employeeName}) =>
      _location(RoutePaths.hrAttendance, {
        employeeIdParam: employeeId,
        employeeNameParam: employeeName,
      });

  static String contracts({int? employeeId, String? employeeName}) => _location(
    RoutePaths.hrContracts,
    {employeeIdParam: employeeId, employeeNameParam: employeeName},
  );

  static String documents({int? employeeId, String? employeeName}) => _location(
    RoutePaths.hrDocuments,
    {employeeIdParam: employeeId, employeeNameParam: employeeName},
  );

  static String history({int? employeeId, String? employeeName}) => _location(
    RoutePaths.hrHistory,
    {employeeIdParam: employeeId, employeeNameParam: employeeName},
  );

  static String _withId(String pattern, int id) =>
      pattern.replaceFirst(':$idParam', '$id');

  static String _location(String path, Map<String, Object?> query) {
    final parameters = <String, String>{};
    query.forEach((name, value) {
      if (value != null && '$value'.isNotEmpty) parameters[name] = '$value';
    });
    return Uri(
      path: path,
      queryParameters: parameters.isEmpty ? null : parameters,
    ).toString();
  }
}
