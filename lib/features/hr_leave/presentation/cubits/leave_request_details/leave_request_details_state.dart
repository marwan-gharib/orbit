import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_entity.dart';

sealed class LeaveRequestDetailsState extends Equatable {
  const LeaveRequestDetailsState();

  @override
  List<Object?> get props => const [];
}

final class LeaveRequestDetailsLoading extends LeaveRequestDetailsState {
  const LeaveRequestDetailsLoading();
}

final class LeaveRequestDetailsSuccess extends LeaveRequestDetailsState {
  const LeaveRequestDetailsSuccess(this.leaveRequest);

  final LeaveRequestEntity leaveRequest;

  @override
  List<Object?> get props => [leaveRequest];
}

final class LeaveRequestDetailsError extends LeaveRequestDetailsState {
  const LeaveRequestDetailsError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
