import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/public_holidays_filter.dart';

/// The removable chips that describe a [PublicHolidaysFilter] (the search text lives
/// in the search box and the quick chips show their own selection).
abstract final class PublicHolidayActiveFilters {
  /// How many filters of the filter sheet are on.
  static int sheetCount(PublicHolidaysFilter filter) => [
    filter.isRecurring,
    filter.dateFrom,
    filter.dateTo,
  ].where((value) => value != null).length;

  static List<ActiveFilter> of(
    PublicHolidaysFilter filter,
    Translations t,
    void Function(PublicHolidaysFilter filter) onChanged,
  ) {
    final l = t.hr.publicHolidays.chips;
    return [
      if (filter.isRecurring != null)
        ActiveFilter(
          id: 'isRecurring',
          label: l.recurring(
            value: filter.isRecurring!
                ? t.hr.publicHolidays.filter.recurringOption
                : t.hr.publicHolidays.filter.oneOffOption,
          ),
          onRemoved: () => onChanged(filter.copyWith(isRecurring: () => null)),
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
