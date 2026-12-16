/// [requestedAmount] is for hour-based types; [editedLeaveId] keeps a request
/// being edited from counting against itself.
final class LeavePreviewParams {
  const LeavePreviewParams({
    required this.leaveTypeId,
    required this.dateFrom,
    required this.dateTo,
    this.employeeId,
    this.requestedAmount,
    this.editedLeaveId,
  });

  final int leaveTypeId;
  final DateTime dateFrom;
  final DateTime dateTo;
  final int? employeeId;
  final num? requestedAmount;
  final int? editedLeaveId;
}
