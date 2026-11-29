import 'package:orbit/core/widgets/status_badge.dart';

/// What the employee screens show: display-ready text, no domain types.
/// Blank values are `null` so a widget can show its "not provided" text and
/// skip copying.
final class EmployeeViewModel {
  const EmployeeViewModel({
    required this.id,
    required this.fullName,
    required this.statusLabel,
    required this.statusTone,
    required this.typeLabel,
    required this.genderLabel,
    this.roleName,
    this.employeeCode,
    this.workEmail,
    this.phone,
    this.nationalId,
    this.maskedNationalId,
    this.hireDateLabel,
  });

  final int id;
  final String fullName;
  final String? roleName;
  final String? employeeCode;
  final String? workEmail;
  final String? phone;
  final String? nationalId;

  /// [nationalId] with all but the last digits hidden.
  final String? maskedNationalId;
  final String statusLabel;
  final AppStatus statusTone;
  final String typeLabel;
  final String genderLabel;
  final String? hireDateLabel;
}
