import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/features/hr_appraisals/domain/params/appraisals_filter.dart';

/// The removable chips that describe a [AppraisalsFilter] (the search text lives
/// in the search box and the quick chips show their own selection).
abstract final class AppraisalActiveFilters {
  /// How many filters of the filter sheet are on.
  static int sheetCount(AppraisalsFilter filter) =>
      [filter.rating].where((value) => value != null).length;

  static List<ActiveFilter> of(
    AppraisalsFilter filter,
    Translations t,
    String? employeeName,
    void Function(AppraisalsFilter filter) onChanged,
  ) {
    final l = t.hr.appraisals.chips;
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
      if (filter.rating != null)
        ActiveFilter(
          id: 'rating',
          label: l.rating(
            value: t.hr.appraisals.filter.ratingOption(n: filter.rating!),
          ),
          onRemoved: () => onChanged(filter.copyWith(rating: () => null)),
        ),
    ];
  }
}
