import 'package:equatable/equatable.dart';

/// Active filters of the work schedules list; an unset field means "no
/// filter on it".
final class WorkSchedulesFilter extends Equatable {
  const WorkSchedulesFilter({this.search, this.isActive});

  final String? search;
  final bool? isActive;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  WorkSchedulesFilter copyWith({
    String? Function()? search,
    bool? Function()? isActive,
  }) => WorkSchedulesFilter(
    search: search != null ? search() : this.search,
    isActive: isActive != null ? isActive() : this.isActive,
  );

  /// The same filter with [query] as its search text (blank clears it).
  WorkSchedulesFilter withSearch(String query) {
    final trimmed = query.trim();
    return WorkSchedulesFilter(
      search: trimmed.isEmpty ? null : trimmed,
      isActive: isActive,
    );
  }

  @override
  List<Object?> get props => [search, isActive];
}
