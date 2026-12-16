import 'package:flutter/material.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/router/hr_route_locations.dart';

/// The other HR lists that can be opened for one employee from the details
/// screen.
enum EmployeeRelatedSection {
  attendance,
  skills,
  contracts,
  documents,
  history;

  String label(Translations t) {
    final l = t.hr.employees.details.related;
    return switch (this) {
      EmployeeRelatedSection.attendance => l.attendance,
      EmployeeRelatedSection.skills => l.skills,
      EmployeeRelatedSection.contracts => l.contracts,
      EmployeeRelatedSection.documents => l.documents,
      EmployeeRelatedSection.history => l.history,
    };
  }

  IconData get icon => switch (this) {
    EmployeeRelatedSection.attendance => Icons.event_available_outlined,
    EmployeeRelatedSection.skills => Icons.psychology_outlined,
    EmployeeRelatedSection.contracts => Icons.description_outlined,
    EmployeeRelatedSection.documents => Icons.folder_open_outlined,
    EmployeeRelatedSection.history => Icons.history_rounded,
  };

  /// The route of this list scoped to the employee. The name only labels the
  /// filter chip there.
  String location(int employeeId, String employeeName) => switch (this) {
    EmployeeRelatedSection.attendance => HrRouteLocations.attendance(
      employeeId: employeeId,
      employeeName: employeeName,
    ),
    EmployeeRelatedSection.skills => HrRouteLocations.employeeSkills(
      employeeId: employeeId,
      employeeName: employeeName,
    ),
    EmployeeRelatedSection.contracts => HrRouteLocations.contracts(
      employeeId: employeeId,
      employeeName: employeeName,
    ),
    EmployeeRelatedSection.documents => HrRouteLocations.documents(
      employeeId: employeeId,
      employeeName: employeeName,
    ),
    EmployeeRelatedSection.history => HrRouteLocations.history(
      employeeId: employeeId,
      employeeName: employeeName,
    ),
  };
}
