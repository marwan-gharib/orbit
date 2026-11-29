import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_employees/domain/entities/employee_entity.dart';

sealed class EmployeeDetailsState extends Equatable {
  const EmployeeDetailsState();

  @override
  List<Object?> get props => const [];
}

final class EmployeeDetailsLoading extends EmployeeDetailsState {
  const EmployeeDetailsLoading();
}

final class EmployeeDetailsSuccess extends EmployeeDetailsState {
  const EmployeeDetailsSuccess(this.employee);

  final EmployeeEntity employee;

  @override
  List<Object?> get props => [employee];
}

final class EmployeeDetailsError extends EmployeeDetailsState {
  const EmployeeDetailsError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
