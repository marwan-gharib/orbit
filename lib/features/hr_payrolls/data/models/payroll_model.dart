import 'package:orbit/core/constants/hr_org_wire_values.dart';
import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_payrolls/data/models/payroll_wire.dart';
import 'package:orbit/features/hr_payrolls/domain/entities/payroll_entity.dart';
import 'package:orbit/features/hr_payrolls/domain/entities/payroll_enums.dart';

/// Wire shape of one payroll (read-only, so no `toJson`).
final class PayrollModel {
  const PayrollModel({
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

  factory PayrollModel.fromJson(Map<String, dynamic> json) => PayrollModel(
    id: JsonReader.requiredInt(json, HrOrgApiKeys.payrollIdKey),
    employeeId: JsonReader.requiredInt(json, ApiKeys.employeeIdKey),
    contractId: JsonReader.optionalInt(json, HrApiKeys.contractIdKey),
    periodStart: JsonReader.requiredDate(json, HrOrgApiKeys.periodStartKey),
    periodEnd: JsonReader.requiredDate(json, HrOrgApiKeys.periodEndKey),
    baseSalary: JsonReader.requiredNum(json, HrOrgApiKeys.baseSalaryKey),
    allowances: JsonReader.requiredNum(json, HrOrgApiKeys.allowancesKey),
    deductions: JsonReader.requiredNum(json, HrOrgApiKeys.deductionsKey),
    netPay: JsonReader.requiredNum(json, HrOrgApiKeys.netPayKey),
    currency:
        JsonReader.optionalString(json, ApiKeys.currencyKey) ??
        HrOrgWireValues.currencyDefault,
    status: PayrollWire.payrollStatus(
      JsonReader.optionalString(json, ApiKeys.statusKey),
    ),
    paymentDate: JsonReader.optionalDate(json, HrOrgApiKeys.paymentDateKey),
    createdAt: JsonReader.requiredInstant(json, ApiKeys.createdAtKey),
  );

  PayrollEntity toEntity() => PayrollEntity(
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
  );
}
