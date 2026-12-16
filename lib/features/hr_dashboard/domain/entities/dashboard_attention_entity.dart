import 'package:equatable/equatable.dart';

final class DashboardAttentionEntity extends Equatable {
  const DashboardAttentionEntity({
    required this.pendingRegistrations,
    required this.documentsExpiring,
    required this.contractsEnding,
    required this.appraisalsInProgress,
    required this.payrollDrafts,
    required this.total,
  });

  final int pendingRegistrations;
  final int documentsExpiring;
  final int contractsEnding;
  final int appraisalsInProgress;
  final int payrollDrafts;
  final int total;

  @override
  List<Object?> get props => [
    pendingRegistrations,
    documentsExpiring,
    contractsEnding,
    appraisalsInProgress,
    payrollDrafts,
    total,
  ];
}
