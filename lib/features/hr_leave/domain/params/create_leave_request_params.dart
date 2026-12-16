/// A new request: saved as a draft, or submitted when [submit] is true.
/// [requestedAmount] is required for hour-based types.
final class CreateLeaveRequestParams {
  const CreateLeaveRequestParams({
    required this.leaveTypeId,
    required this.dateFrom,
    required this.dateTo,
    required this.submit,
    this.employeeId,
    this.approverId,
    this.employeeComment,
    this.requestedAmount,
  });

  final int leaveTypeId;
  final DateTime dateFrom;
  final DateTime dateTo;
  final bool submit;
  final int? employeeId;
  final int? approverId;
  final String? employeeComment;
  final num? requestedAmount;
}
