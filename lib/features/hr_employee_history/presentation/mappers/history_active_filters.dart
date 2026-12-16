import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/features/hr_employee_history/domain/params/employee_history_filter.dart';
import 'package:orbit/features/hr_employee_history/presentation/mappers/history_labels.dart';

/// The removable chips that describe an [EmployeeHistoryFilter] (the search
/// text lives in the search box, so it is not a chip).
abstract final class HistoryActiveFilters {
  static const String _employeeId = 'employee';
  static const String _typeId = 'type';
  static const String _fromId = 'from';
  static const String _toId = 'to';

  /// How many filters of the filter sheet are on.
  static int sheetCount(EmployeeHistoryFilter filter) => [
    filter.changeType,
    filter.changeDateFrom,
    filter.changeDateTo,
  ].where((value) => value != null).length;

  static List<ActiveFilter> of(
    EmployeeHistoryFilter filter,
    Translations t,
    String? employeeName,
    void Function(EmployeeHistoryFilter filter) onChanged,
  ) {
    final l = t.hr.history.chips;
    return [
      if (filter.employeeId != null)
        ActiveFilter(
          id: _employeeId,
          label: t.hr.common.employeeChip(
            name:
                employeeName ??
                t.hr.common.employeeFallback(id: filter.employeeId!),
          ),
          onRemoved: () => onChanged(filter.copyWith(employeeId: () => null)),
        ),
      if (filter.changeType != null)
        ActiveFilter(
          id: _typeId,
          label: l.type(value: HistoryLabels.type(filter.changeType!, t)),
          onRemoved: () => onChanged(filter.copyWith(changeType: () => null)),
        ),
      if (filter.changeDateFrom != null)
        ActiveFilter(
          id: _fromId,
          label: l.from(date: Formatters.crmDate(filter.changeDateFrom!)),
          onRemoved: () =>
              onChanged(filter.copyWith(changeDateFrom: () => null)),
        ),
      if (filter.changeDateTo != null)
        ActiveFilter(
          id: _toId,
          label: l.to(date: Formatters.crmDate(filter.changeDateTo!)),
          onRemoved: () => onChanged(filter.copyWith(changeDateTo: () => null)),
        ),
    ];
  }
}
