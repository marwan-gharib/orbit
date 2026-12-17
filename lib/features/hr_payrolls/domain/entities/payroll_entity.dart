import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_payrolls/domain/entities/payroll_enums.dart';

/// One payroll record; the amounts are sensitive financial data.
/// [currency] is a 3-letter code. [employeeName] is filled in by the use case
/// when it can be resolved.
final class PayrollEntity extends Equatable {
  const PayrollEntity({
    required this.id,
    required this.employeeId,
    this.contractId,
    required this.periodStart,
    required this.periodEnd,
    required this.baseSalary,
    required this.allowances,
    required this.deductions,
    required this.netPay,
    required this.currency,
    required this.status,
    this.paymentDate,
    required this.createdAt,
    this.employeeName,
  });

  final int id;
  final int employeeId;
  final int? contractId;
  final DateTime periodStart;
  final DateTime periodEnd;
  final num baseSalary;
  final num allowances;
  final num deductions;
  final num netPay;
  final String currency;
  final PayrollStatus status;
  final DateTime? paymentDate;
  final DateTime createdAt;
  final String? employeeName;

  PayrollEntity copyWith({String? employeeName}) => PayrollEntity(
    id: id,
    employeeId: employeeId,
    contractId: contractId,
    periodStart: periodStart,
    periodEnd: periodEnd,
    baseSalary: baseSalary,
    allowances: allowances,
    deductions: deductions,
    netPay: netPay,
    currency: currency,
    status: status,
    paymentDate: paymentDate,
    createdAt: createdAt,
    employeeName: employeeName ?? this.employeeName,
  );

  @override
  List<Object?> get props => [
    id,
    employeeId,
    contractId,
    periodStart,
    periodEnd,
    baseSalary,
    allowances,
    deductions,
    netPay,
    currency,
    status,
    paymentDate,
    createdAt,
    employeeName,
  ];
}
