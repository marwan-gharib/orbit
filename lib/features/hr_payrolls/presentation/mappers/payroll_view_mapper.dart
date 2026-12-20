import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/features/hr_payrolls/domain/entities/payroll_entity.dart';
import 'package:orbit/features/hr_payrolls/presentation/mappers/payroll_labels.dart';
import 'package:orbit/features/hr_payrolls/presentation/view_models/payroll_view_model.dart';

/// Turns a [PayrollEntity] into the [PayrollViewModel] shown.
abstract final class PayrollViewMapper {
  static PayrollViewModel map(PayrollEntity e, Translations t) {
    final l = t.hr.payrolls;
    final common = t.hr.common;
    return PayrollViewModel(
      id: e.id,
      employeeId: e.employeeId,
      employeeName: e.employeeName ?? common.employeeFallback(id: e.employeeId),
      periodLabel: l.period(
        start: Formatters.crmDate(e.periodStart),
        end: Formatters.crmDate(e.periodEnd),
      ),
      statusLabel: PayrollLabels.status(e.status, t),
      statusTone: PayrollLabels.statusTone(e.status),
      paymentLabel: e.paymentDate == null
          ? l.notPaidYet
          : l.paidOn(date: Formatters.crmDate(e.paymentDate!)),
      baseSalary: Formatters.money(e.baseSalary, e.currency),
      allowances: Formatters.money(e.allowances, e.currency),
      deductions: Formatters.money(e.deductions, e.currency),
      netPay: Formatters.money(e.netPay, e.currency),
      maskedAmount: '${_maskCharacter * _maskLength} ${e.currency}',
      createdLabel: Formatters.crmDate(e.createdAt.toLocal()),
    );
  }

  static const String _maskCharacter = '•';
  static const int _maskLength = 6;
}
