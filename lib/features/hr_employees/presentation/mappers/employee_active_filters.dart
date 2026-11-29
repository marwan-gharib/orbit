import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/features/hr_employees/domain/params/employees_filter.dart';
import 'package:orbit/features/hr_employees/presentation/mappers/employee_labels.dart';
import 'package:orbit/features/hr_employees/presentation/models/employee_search_field.dart';

/// The removable chips that describe an [EmployeesFilter].
abstract final class EmployeeActiveFilters {
  static const String _genderId = 'gender';
  static const String _statusId = 'status';
  static const String _typeId = 'type';
  static const String _hireDateId = 'hireDate';

  /// How many filters of the filter sheet are on (the search box shows its
  /// own state, so it is not counted).
  static int sheetCount(EmployeesFilter filter) => [
    filter.gender,
    filter.employmentStatus,
    filter.employmentType,
    filter.hireDate,
  ].where((value) => value != null).length;

  /// Chips for the search and every sheet filter that is on; removing a chip
  /// calls [onChanged] with the filter minus that value.
  static List<ActiveFilter> of(
    EmployeesFilter filter,
    Translations t,
    void Function(EmployeesFilter filter) onChanged,
  ) {
    final l = t.hr.employees.chips;
    final searchField = EmployeeSearchField.activeIn(filter);
    return [
      if (searchField != null)
        ActiveFilter(
          id: searchField.name,
          label: l.search(
            field: searchField.label(t),
            value: searchField.valueIn(filter)!,
          ),
          onRemoved: () => onChanged(searchField.applyTo(filter, null)),
        ),
      if (filter.gender != null)
        ActiveFilter(
          id: _genderId,
          label: l.gender(value: EmployeeLabels.gender(filter.gender!, t)),
          onRemoved: () => onChanged(filter.copyWith(gender: () => null)),
        ),
      if (filter.employmentStatus != null)
        ActiveFilter(
          id: _statusId,
          label: l.status(
            value: EmployeeLabels.status(filter.employmentStatus!, t),
          ),
          onRemoved: () =>
              onChanged(filter.copyWith(employmentStatus: () => null)),
        ),
      if (filter.employmentType != null)
        ActiveFilter(
          id: _typeId,
          label: l.type(value: EmployeeLabels.type(filter.employmentType!, t)),
          onRemoved: () =>
              onChanged(filter.copyWith(employmentType: () => null)),
        ),
      if (filter.hireDate != null)
        ActiveFilter(
          id: _hireDateId,
          label: l.hireDate(date: Formatters.crmDate(filter.hireDate!)),
          onRemoved: () => onChanged(filter.copyWith(hireDate: () => null)),
        ),
    ];
  }
}
