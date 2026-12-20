import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/features/hr_applicants/domain/params/applicants_filter.dart';

/// The removable chips that describe a [ApplicantsFilter] (the search text lives
/// in the search box and the quick chips show their own selection).
abstract final class ApplicantActiveFilters {
  /// How many filters of the filter sheet are on.
  static int sheetCount(ApplicantsFilter filter) => [
    filter.interviewFrom,
    filter.interviewTo,
  ].where((value) => value != null).length;

  static List<ActiveFilter> of(
    ApplicantsFilter filter,
    Translations t,
    String? jobTitle,
    void Function(ApplicantsFilter filter) onChanged,
  ) {
    final l = t.hr.applicants.chips;
    return [
      if (filter.jobId != null)
        ActiveFilter(
          id: 'job',
          label: l.jobChip(name: jobTitle ?? t.hr.common.notProvided),
          onRemoved: () => onChanged(filter.copyWith(jobId: () => null)),
        ),
      if (filter.interviewFrom != null)
        ActiveFilter(
          id: 'interviewFrom',
          label: l.interviewFrom(
            date: Formatters.crmDate(filter.interviewFrom!),
          ),
          onRemoved: () =>
              onChanged(filter.copyWith(interviewFrom: () => null)),
        ),
      if (filter.interviewTo != null)
        ActiveFilter(
          id: 'interviewTo',
          label: l.interviewTo(date: Formatters.crmDate(filter.interviewTo!)),
          onRemoved: () => onChanged(filter.copyWith(interviewTo: () => null)),
        ),
    ];
  }
}
