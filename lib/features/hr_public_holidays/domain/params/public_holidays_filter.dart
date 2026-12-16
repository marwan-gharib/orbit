import 'package:equatable/equatable.dart';

/// Active filters of the public holidays list; an unset field means "no
/// filter on it".
final class PublicHolidaysFilter extends Equatable {
  const PublicHolidaysFilter({
    this.search,
    this.isRecurring,
    this.dateFrom,
    this.dateTo,
  });

  final String? search;
  final bool? isRecurring;
  final DateTime? dateFrom;
  final DateTime? dateTo;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  PublicHolidaysFilter copyWith({
    String? Function()? search,
    bool? Function()? isRecurring,
    DateTime? Function()? dateFrom,
    DateTime? Function()? dateTo,
  }) => PublicHolidaysFilter(
    search: search != null ? search() : this.search,
    isRecurring: isRecurring != null ? isRecurring() : this.isRecurring,
    dateFrom: dateFrom != null ? dateFrom() : this.dateFrom,
    dateTo: dateTo != null ? dateTo() : this.dateTo,
  );

  /// The same filter with [query] as its search text (blank clears it).
  PublicHolidaysFilter withSearch(String query) {
    final trimmed = query.trim();
    return PublicHolidaysFilter(
      search: trimmed.isEmpty ? null : trimmed,
      isRecurring: isRecurring,
      dateFrom: dateFrom,
      dateTo: dateTo,
    );
  }

  @override
  List<Object?> get props => [search, isRecurring, dateFrom, dateTo];
}
