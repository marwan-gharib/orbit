import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_balance_entity.dart';

sealed class LeaveBalancesState extends Equatable {
  const LeaveBalancesState();

  @override
  List<Object?> get props => const [];
}

final class LeaveBalancesInitial extends LeaveBalancesState {
  const LeaveBalancesInitial();
}

final class LeaveBalancesLoading extends LeaveBalancesState {
  const LeaveBalancesLoading();
}

final class LeaveBalancesSuccess extends LeaveBalancesState {
  const LeaveBalancesSuccess(this.balances);

  final List<LeaveBalanceEntity> balances;

  @override
  List<Object?> get props => [balances];
}

final class LeaveBalancesEmpty extends LeaveBalancesState {
  const LeaveBalancesEmpty();
}

final class LeaveBalancesError extends LeaveBalancesState {
  const LeaveBalancesError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
