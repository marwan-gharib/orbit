import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/features/hr_work_schedules/domain/params/work_schedules_filter.dart';

/// The removable chips that describe a [WorkSchedulesFilter] (the search text lives
/// in the search box and the quick chips show their own selection).
abstract final class WorkScheduleActiveFilters {
  /// How many filters of the filter sheet are on.
  static int sheetCount(WorkSchedulesFilter filter) => 0;

  static List<ActiveFilter> of(
    WorkSchedulesFilter filter,
    Translations t,
    void Function(WorkSchedulesFilter filter) onChanged,
  ) {
    return [];
  }
}
