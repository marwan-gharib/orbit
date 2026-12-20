import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/features/hr_job_positions/domain/params/job_positions_filter.dart';

/// The removable chips that describe a [JobPositionsFilter] (the search text lives
/// in the search box and the quick chips show their own selection).
abstract final class JobPositionActiveFilters {
  /// How many filters of the filter sheet are on.
  static int sheetCount(JobPositionsFilter filter) => 0;

  static List<ActiveFilter> of(
    JobPositionsFilter filter,
    Translations t,
    void Function(JobPositionsFilter filter) onChanged,
  ) {
    return [];
  }
}
