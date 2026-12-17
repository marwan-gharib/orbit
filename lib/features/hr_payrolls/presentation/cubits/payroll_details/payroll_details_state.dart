import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_payrolls/domain/entities/payroll_entity.dart';

sealed class PayrollDetailsState extends Equatable {
  const PayrollDetailsState();

  @override
  List<Object?> get props => const [];
}

final class PayrollDetailsLoading extends PayrollDetailsState {
  const PayrollDetailsLoading();
}

final class PayrollDetailsSuccess extends PayrollDetailsState {
  const PayrollDetailsSuccess(this.payroll);

  final PayrollEntity payroll;

  @override
  List<Object?> get props => [payroll];
}

final class PayrollDetailsError extends PayrollDetailsState {
  const PayrollDetailsError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
