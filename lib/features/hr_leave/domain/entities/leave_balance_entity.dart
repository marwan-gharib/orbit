import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_unit.dart';

/// Balance of one leave type. A null [remaining] means no limit.
final class LeaveBalanceEntity extends Equatable {
  const LeaveBalanceEntity({
    required this.leaveTypeId,
    required this.name,
    required this.code,
    required this.unit,
    required this.requiresAllocation,
    this.allocated,
    required this.used,
    required this.pending,
    this.remaining,
    this.validFrom,
    this.validTo,
  });

  final int leaveTypeId;
  final String name;
  final String code;
  final LeaveUnit unit;
  final bool requiresAllocation;
  final num? allocated;
  final num used;
  final num pending;
  final num? remaining;
  final DateTime? validFrom;
  final DateTime? validTo;

  @override
  List<Object?> get props => [
    leaveTypeId,
    name,
    code,
    unit,
    requiresAllocation,
    allocated,
    used,
    pending,
    remaining,
    validFrom,
    validTo,
  ];
}
