import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_type_entity.dart';

sealed class LeaveTypesState extends Equatable {
  const LeaveTypesState();

  @override
  List<Object?> get props => const [];
}

final class LeaveTypesInitial extends LeaveTypesState {
  const LeaveTypesInitial();
}

final class LeaveTypesLoading extends LeaveTypesState {
  const LeaveTypesLoading();
}

final class LeaveTypesSuccess extends LeaveTypesState {
  const LeaveTypesSuccess(this.types);

  final List<LeaveTypeEntity> types;

  @override
  List<Object?> get props => [types];
}

final class LeaveTypesEmpty extends LeaveTypesState {
  const LeaveTypesEmpty();
}

final class LeaveTypesError extends LeaveTypesState {
  const LeaveTypesError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
