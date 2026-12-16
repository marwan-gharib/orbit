import 'package:orbit/features/hr_leave/domain/entities/leave_request_enums.dart';

/// Moves a request to [status] (submit, approve, refuse or cancel).
final class ChangeLeaveStatusParams {
  const ChangeLeaveStatusParams({
    required this.leaveId,
    required this.status,
    this.reviewerComment,
  });

  final int leaveId;
  final LeaveStatus status;
  final String? reviewerComment;
}
