import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/features/hr_attendance/domain/params/attendance_filter.dart';

/// The removable chips that describe an [AttendanceFilter]: only the
/// employee the list was scoped to (the day has its own strip and the status
/// its own chip row).
abstract final class AttendanceActiveFilters {
  static const String _employeeId = 'employee';

  static List<ActiveFilter> of(
    AttendanceFilter filter,
    Translations t,
    String? employeeName,
    void Function(AttendanceFilter filter) onChanged,
  ) => [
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
  ];
}
