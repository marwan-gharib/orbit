import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_enums.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_unit.dart';

/// A leave request. Which actions the server accepts depends on [status]
/// and on who asks; the getters below cover the status part only.
final class LeaveRequestEntity extends Equatable {
  const LeaveRequestEntity({
    required this.id,
    required this.employeeId,
    required this.employeeFirstName,
    required this.employeeLastName,
    required this.employeeCode,
    required this.leaveTypeId,
    required this.leaveTypeName,
    required this.leaveTypeCode,
    required this.unit,
    required this.dateFrom,
    required this.dateTo,
    required this.requestedAmount,
    required this.status,
    this.approverId,
    this.approverFirstName,
    this.approverLastName,
    required this.employeeComment,
    required this.reviewerComment,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final int employeeId;
  final String employeeFirstName;
  final String employeeLastName;
  final String employeeCode;
  final int leaveTypeId;
  final String leaveTypeName;
  final String leaveTypeCode;
  final LeaveUnit unit;
  final DateTime dateFrom;
  final DateTime dateTo;
  final num requestedAmount;
  final LeaveStatus status;
  final int? approverId;
  final String? approverFirstName;
  final String? approverLastName;
  final String employeeComment;
  final String reviewerComment;
  final DateTime createdAt;
  final DateTime updatedAt;

  String get employeeFullName => '$employeeFirstName $employeeLastName'.trim();

  String get approverFullName =>
      '${approverFirstName ?? ''} ${approverLastName ?? ''}'.trim();

  bool get canSubmit => status == LeaveStatus.draft;

  bool get canDelete => status == LeaveStatus.draft;

  bool get canReview => status == LeaveStatus.submitted;

  bool get canCancel =>
      status == LeaveStatus.draft ||
      status == LeaveStatus.submitted ||
      status == LeaveStatus.approved;

  @override
  List<Object?> get props => [
    id,
    employeeId,
    employeeFirstName,
    employeeLastName,
    employeeCode,
    leaveTypeId,
    leaveTypeName,
    leaveTypeCode,
    unit,
    dateFrom,
    dateTo,
    requestedAmount,
    status,
    approverId,
    approverFirstName,
    approverLastName,
    employeeComment,
    reviewerComment,
    createdAt,
    updatedAt,
  ];
}
