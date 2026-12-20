import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_requests_filter.dart';

/// The removable chips that describe a [LeaveRequestsFilter] (the search text lives
/// in the search box and the quick chips show their own selection).
abstract final class LeaveRequestActiveFilters {
  /// How many filters of the filter sheet are on.
  static int sheetCount(LeaveRequestsFilter filter) =>
      [filter.dateFrom, filter.dateTo].where((value) => value != null).length;

  static List<ActiveFilter> of(
    LeaveRequestsFilter filter,
    Translations t,
    String? employeeName,
    void Function(LeaveRequestsFilter filter) onChanged,
  ) {
    final l = t.hr.leave.chips;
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
      if (filter.dateFrom != null)
        ActiveFilter(
          id: 'dateFrom',
          label: l.dateFrom(date: Formatters.crmDate(filter.dateFrom!)),
          onRemoved: () => onChanged(filter.copyWith(dateFrom: () => null)),
        ),
      if (filter.dateTo != null)
        ActiveFilter(
          id: 'dateTo',
          label: l.dateTo(date: Formatters.crmDate(filter.dateTo!)),
          onRemoved: () => onChanged(filter.copyWith(dateTo: () => null)),
        ),
    ];
  }
}
