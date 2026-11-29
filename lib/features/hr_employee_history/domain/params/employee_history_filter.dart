import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_employee_history/domain/entities/change_type.dart';

/// Active filters of the employee history list; an unset field means "no
/// filter on it".
final class EmployeeHistoryFilter extends Equatable {
  const EmployeeHistoryFilter({
    this.search,
    this.employeeId,
    this.changeType,
    this.recordedById,
    this.changeDateFrom,
    this.changeDateTo,
  });

  final String? search;
  final int? employeeId;
  final ChangeType? changeType;
  final int? recordedById;
  final DateTime? changeDateFrom;
  final DateTime? changeDateTo;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  EmployeeHistoryFilter copyWith({
    String? Function()? search,
    int? Function()? employeeId,
    ChangeType? Function()? changeType,
    int? Function()? recordedById,
    DateTime? Function()? changeDateFrom,
    DateTime? Function()? changeDateTo,
  }) => EmployeeHistoryFilter(
    search: search != null ? search() : this.search,
    employeeId: employeeId != null ? employeeId() : this.employeeId,
    changeType: changeType != null ? changeType() : this.changeType,
    recordedById: recordedById != null ? recordedById() : this.recordedById,
    changeDateFrom: changeDateFrom != null
        ? changeDateFrom()
        : this.changeDateFrom,
    changeDateTo: changeDateTo != null ? changeDateTo() : this.changeDateTo,
  );

  /// The same filter with [query] as its search text (blank clears it).
  EmployeeHistoryFilter withSearch(String query) {
    final trimmed = query.trim();
    return EmployeeHistoryFilter(
      search: trimmed.isEmpty ? null : trimmed,
      employeeId: employeeId,
      changeType: changeType,
      recordedById: recordedById,
      changeDateFrom: changeDateFrom,
      changeDateTo: changeDateTo,
    );
  }

  @override
  List<Object?> get props => [
    search,
    employeeId,
    changeType,
    recordedById,
    changeDateFrom,
    changeDateTo,
  ];
}
