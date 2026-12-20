import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/features/hr_departments/domain/params/departments_filter.dart';

/// The removable chips that describe a [DepartmentsFilter] (the search text lives
/// in the search box and the quick chips show their own selection).
abstract final class DepartmentActiveFilters {
  /// How many filters of the filter sheet are on.
  static int sheetCount(DepartmentsFilter filter) => 0;

  static List<ActiveFilter> of(
    DepartmentsFilter filter,
    Translations t,
    void Function(DepartmentsFilter filter) onChanged,
  ) {
    return [];
  }
}
