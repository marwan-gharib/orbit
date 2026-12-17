import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';

/// What is being done to a request.
enum LeaveAction { submit, approve, refuse, cancel, delete }

sealed class LeaveActionState extends Equatable {
  const LeaveActionState();

  @override
  List<Object?> get props => const [];
}

final class LeaveActionInitial extends LeaveActionState {
  const LeaveActionInitial();
}

final class LeaveActionInProgress extends LeaveActionState {
  const LeaveActionInProgress(this.leaveId, this.action);

  final int leaveId;
  final LeaveAction action;

  @override
  List<Object?> get props => [leaveId, action];
}

final class LeaveActionSuccess extends LeaveActionState {
  const LeaveActionSuccess(this.leaveId, this.action);

  final int leaveId;
  final LeaveAction action;

  @override
  List<Object?> get props => [leaveId, action];
}

final class LeaveActionError extends LeaveActionState {
  const LeaveActionError(this.leaveId, this.action, this.failure);

  final int leaveId;
  final LeaveAction action;
  final Failure failure;

  @override
  List<Object?> get props => [leaveId, action, failure];
}
