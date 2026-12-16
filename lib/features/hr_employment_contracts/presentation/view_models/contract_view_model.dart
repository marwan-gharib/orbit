import 'package:orbit/core/widgets/status_badge.dart';

/// What the contract screens show: display-ready text only.
final class ContractViewModel {
  const ContractViewModel({
    required this.id,
    required this.number,
    required this.employeeId,
    required this.employeeName,
    required this.positionTitle,
    required this.scheduleName,
    required this.typeLabel,
    required this.statusLabel,
    required this.statusTone,
    required this.periodLabel,
    required this.startLabel,
    required this.endLabel,
    required this.wage,
    required this.maskedWage,
    required this.createdLabel,
    required this.updatedLabel,
  });

  final int id;
  final String number;
  final int employeeId;
  final String employeeName;
  final String positionTitle;
  final String scheduleName;
  final String typeLabel;
  final String statusLabel;
  final AppStatus statusTone;

  /// "1 Jan 2024 – Open-ended" style summary used by the list card.
  final String periodLabel;
  final String startLabel;
  final String endLabel;

  /// The wage with its currency, and the same hidden behind dots.
  final String wage;
  final String maskedWage;
  final String createdLabel;
  final String updatedLabel;
}
