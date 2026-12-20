import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/params/recruitment_jobs_filter.dart';

/// The removable chips that describe a [RecruitmentJobsFilter] (the search text lives
/// in the search box and the quick chips show their own selection).
abstract final class RecruitmentJobActiveFilters {
  /// How many filters of the filter sheet are on.
  static int sheetCount(RecruitmentJobsFilter filter) => 0;

  static List<ActiveFilter> of(
    RecruitmentJobsFilter filter,
    Translations t,
    void Function(RecruitmentJobsFilter filter) onChanged,
  ) {
    return [];
  }
}
