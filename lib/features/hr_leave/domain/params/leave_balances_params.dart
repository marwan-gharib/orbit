/// Unset fields mean: the signed-in employee, today, every type.
final class LeaveBalancesParams {
  const LeaveBalancesParams({this.employeeId, this.date, this.leaveTypeId});

  final int? employeeId;
  final DateTime? date;
  final int? leaveTypeId;
}
