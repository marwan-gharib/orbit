import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_enums.dart';

/// What the server answers when a request is created.
final class LeaveReceiptEntity extends Equatable {
  const LeaveReceiptEntity({
    required this.leaveId,
    required this.requestedAmount,
    required this.status,
  });

  final int leaveId;
  final num requestedAmount;
  final LeaveStatus status;

  @override
  List<Object?> get props => [leaveId, requestedAmount, status];
}
