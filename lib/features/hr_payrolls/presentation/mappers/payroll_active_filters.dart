import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/features/hr_payrolls/domain/params/payrolls_filter.dart';

/// The removable chips that describe a [PayrollsFilter] (the search text lives
/// in the search box and the quick chips show their own selection).
abstract final class PayrollActiveFilters {
  /// How many filters of the filter sheet are on.
  static int sheetCount(PayrollsFilter filter) => 0;

  static List<ActiveFilter> of(
    PayrollsFilter filter,
    Translations t,
    String? employeeName,
    void Function(PayrollsFilter filter) onChanged,
  ) {
    return [
      if (filter.employeeId != null)
        ActiveFilter(
          id: 'employee',
          label: t.hr.common.employeeChip(
            name:
                employeeName ??
                t.hr.common.employeeFallback(id: filter.employeeId!),
          ),
          onRemoved: () => onChanged(filter.copyWith(employeeId: () => null)),
        ),
    ];
  }
}
