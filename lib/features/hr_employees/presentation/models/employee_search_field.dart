import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/features/hr_employees/domain/params/employees_filter.dart';

/// Which employee field the search box matches. The directory has no free
/// text search, so the box looks for an exact value in one chosen field.
enum EmployeeSearchField {
  firstName,
  lastName,
  employeeCode,
  workEmail,
  phone,
  nationalId;

  String label(Translations t) {
    final l = t.hr.employees.searchFields;
    return switch (this) {
      EmployeeSearchField.firstName => l.firstName,
      EmployeeSearchField.lastName => l.lastName,
      EmployeeSearchField.employeeCode => l.employeeCode,
      EmployeeSearchField.workEmail => l.workEmail,
      EmployeeSearchField.phone => l.phone,
      EmployeeSearchField.nationalId => l.nationalId,
    };
  }

  /// This field's value in [filter], or `null`.
  String? valueIn(EmployeesFilter filter) => switch (this) {
    EmployeeSearchField.firstName => filter.firstName,
    EmployeeSearchField.lastName => filter.lastName,
    EmployeeSearchField.employeeCode => filter.employeeCode,
    EmployeeSearchField.workEmail => filter.workEmail,
    EmployeeSearchField.phone => filter.phone,
    EmployeeSearchField.nationalId => filter.nationalId,
  };

  /// [filter] searching [value] in this field only (the other search fields
  /// are cleared); a blank [value] clears the search.
  EmployeesFilter applyTo(EmployeesFilter filter, String? value) {
    final text = value?.trim();
    final effective = (text == null || text.isEmpty) ? null : text;
    String? pick(EmployeeSearchField field) => field == this ? effective : null;
    return filter.copyWith(
      firstName: () => pick(EmployeeSearchField.firstName),
      lastName: () => pick(EmployeeSearchField.lastName),
      employeeCode: () => pick(EmployeeSearchField.employeeCode),
      workEmail: () => pick(EmployeeSearchField.workEmail),
      phone: () => pick(EmployeeSearchField.phone),
      nationalId: () => pick(EmployeeSearchField.nationalId),
    );
  }

  /// The field currently searched in [filter], or `null` when none is.
  static EmployeeSearchField? activeIn(EmployeesFilter filter) {
    for (final field in EmployeeSearchField.values) {
      if (field.valueIn(filter) != null) return field;
    }
    return null;
  }
}
