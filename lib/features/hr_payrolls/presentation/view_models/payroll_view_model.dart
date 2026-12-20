import 'package:orbit/core/widgets/status_badge.dart';

/// What the payrolls screens show: display-ready text only.
final class PayrollViewModel {
  const PayrollViewModel({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    required this.periodLabel,
    required this.statusLabel,
    required this.statusTone,
    required this.paymentLabel,
    required this.baseSalary,
    required this.allowances,
    required this.deductions,
    required this.netPay,
    required this.maskedAmount,
    required this.createdLabel,
  });

  final int id;
  final int employeeId;
  final String employeeName;
  final String periodLabel;
  final String statusLabel;
  final AppStatus statusTone;
  final String paymentLabel;
  final String baseSalary;
  final String allowances;
  final String deductions;
  final String netPay;
  final String maskedAmount;
  final String createdLabel;
}
