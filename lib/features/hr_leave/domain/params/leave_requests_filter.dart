import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_enums.dart';

/// Active filters of the leave requests list; an unset field means "no
/// filter on it".
final class LeaveRequestsFilter extends Equatable {
  const LeaveRequestsFilter({
    this.search,
    this.mineOnly,
    this.toReviewOnly,
    this.employeeId,
    this.leaveTypeId,
    this.status,
    this.approverId,
    this.dateFrom,
    this.dateTo,
  });

  final String? search;
  final bool? mineOnly;
  final bool? toReviewOnly;
  final int? employeeId;
  final int? leaveTypeId;
  final LeaveStatus? status;
  final int? approverId;
  final DateTime? dateFrom;
  final DateTime? dateTo;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  LeaveRequestsFilter copyWith({
    String? Function()? search,
    bool? Function()? mineOnly,
    bool? Function()? toReviewOnly,
    int? Function()? employeeId,
    int? Function()? leaveTypeId,
    LeaveStatus? Function()? status,
    int? Function()? approverId,
    DateTime? Function()? dateFrom,
    DateTime? Function()? dateTo,
  }) => LeaveRequestsFilter(
    search: search != null ? search() : this.search,
    mineOnly: mineOnly != null ? mineOnly() : this.mineOnly,
    toReviewOnly: toReviewOnly != null ? toReviewOnly() : this.toReviewOnly,
    employeeId: employeeId != null ? employeeId() : this.employeeId,
    leaveTypeId: leaveTypeId != null ? leaveTypeId() : this.leaveTypeId,
    status: status != null ? status() : this.status,
    approverId: approverId != null ? approverId() : this.approverId,
    dateFrom: dateFrom != null ? dateFrom() : this.dateFrom,
    dateTo: dateTo != null ? dateTo() : this.dateTo,
  );

  /// The same filter with [query] as its search text (blank clears it).
  LeaveRequestsFilter withSearch(String query) {
    final trimmed = query.trim();
    return LeaveRequestsFilter(
      search: trimmed.isEmpty ? null : trimmed,
      mineOnly: mineOnly,
      toReviewOnly: toReviewOnly,
      employeeId: employeeId,
      leaveTypeId: leaveTypeId,
      status: status,
      approverId: approverId,
      dateFrom: dateFrom,
      dateTo: dateTo,
    );
  }

  @override
  List<Object?> get props => [
    search,
    mineOnly,
    toReviewOnly,
    employeeId,
    leaveTypeId,
    status,
    approverId,
    dateFrom,
    dateTo,
  ];
}
