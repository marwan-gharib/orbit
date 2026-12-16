import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_unit.dart';

/// What a prospective request would count as; nothing is saved. A null
/// [balanceRemaining] means no limit.
final class LeavePreviewEntity extends Equatable {
  const LeavePreviewEntity({
    required this.employeeId,
    required this.leaveTypeId,
    required this.unit,
    required this.dateFrom,
    required this.dateTo,
    required this.countedDays,
    required this.weekendDays,
    required this.holidayDays,
    required this.requestedAmount,
    this.balanceRemaining,
    required this.hasEnoughBalance,
    required this.overlaps,
  });

  final int employeeId;
  final int leaveTypeId;
  final LeaveUnit unit;
  final DateTime dateFrom;
  final DateTime dateTo;
  final num countedDays;
  final int weekendDays;
  final int holidayDays;
  final num requestedAmount;
  final num? balanceRemaining;
  final bool hasEnoughBalance;
  final bool overlaps;

  @override
  List<Object?> get props => [
    employeeId,
    leaveTypeId,
    unit,
    dateFrom,
    dateTo,
    countedDays,
    weekendDays,
    holidayDays,
    requestedAmount,
    balanceRemaining,
    hasEnoughBalance,
    overlaps,
  ];
}
