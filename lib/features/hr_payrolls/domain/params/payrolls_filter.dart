import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_payrolls/domain/entities/payroll_enums.dart';

/// Active filters of the payrolls list; an unset field means "no
/// filter on it".
final class PayrollsFilter extends Equatable {
  const PayrollsFilter({
    this.payrollId,
    this.employeeId,
    this.contractId,
    this.periodStart,
    this.periodEnd,
    this.status,
    this.currency,
    this.paymentDate,
  });

  final int? payrollId;
  final int? employeeId;
  final int? contractId;
  final DateTime? periodStart;
  final DateTime? periodEnd;
  final PayrollStatus? status;
  final String? currency;
  final DateTime? paymentDate;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  PayrollsFilter copyWith({
    int? Function()? payrollId,
    int? Function()? employeeId,
    int? Function()? contractId,
    DateTime? Function()? periodStart,
    DateTime? Function()? periodEnd,
    PayrollStatus? Function()? status,
    String? Function()? currency,
    DateTime? Function()? paymentDate,
  }) => PayrollsFilter(
    payrollId: payrollId != null ? payrollId() : this.payrollId,
    employeeId: employeeId != null ? employeeId() : this.employeeId,
    contractId: contractId != null ? contractId() : this.contractId,
    periodStart: periodStart != null ? periodStart() : this.periodStart,
    periodEnd: periodEnd != null ? periodEnd() : this.periodEnd,
    status: status != null ? status() : this.status,
    currency: currency != null ? currency() : this.currency,
    paymentDate: paymentDate != null ? paymentDate() : this.paymentDate,
  );

  @override
  List<Object?> get props => [
    payrollId,
    employeeId,
    contractId,
    periodStart,
    periodEnd,
    status,
    currency,
    paymentDate,
  ];
}
