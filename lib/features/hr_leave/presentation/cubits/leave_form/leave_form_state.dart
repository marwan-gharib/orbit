import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_receipt_entity.dart';

sealed class LeaveFormState extends Equatable {
  const LeaveFormState();

  @override
  List<Object?> get props => const [];
}

final class LeaveFormInitial extends LeaveFormState {
  const LeaveFormInitial();
}

final class LeaveFormSubmitting extends LeaveFormState {
  const LeaveFormSubmitting();
}

final class LeaveFormSuccess extends LeaveFormState {
  const LeaveFormSuccess(this.receipt);

  final LeaveReceiptEntity receipt;

  @override
  List<Object?> get props => [receipt];
}

final class LeaveFormError extends LeaveFormState {
  const LeaveFormError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
