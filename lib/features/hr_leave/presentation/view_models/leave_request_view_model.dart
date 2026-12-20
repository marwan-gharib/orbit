import 'package:orbit/core/widgets/status_badge.dart';

/// What the leave requests screens show: display-ready text only.
final class LeaveRequestViewModel {
  const LeaveRequestViewModel({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    required this.typeName,
    required this.typeCode,
    required this.periodLabel,
    required this.amountLabel,
    required this.statusLabel,
    required this.statusTone,
    required this.approverName,
    required this.employeeComment,
    required this.reviewerComment,
    required this.createdLabel,
    required this.updatedLabel,
  });

  final int id;
  final int employeeId;
  final String employeeName;
  final String typeName;
  final String typeCode;
  final String periodLabel;
  final String amountLabel;
  final String statusLabel;
  final AppStatus statusTone;
  final String approverName;
  final String employeeComment;
  final String reviewerComment;
  final String createdLabel;
  final String updatedLabel;
}
