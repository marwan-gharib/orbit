import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_unit.dart';

/// A kind of leave. [code] is its short identifier.
final class LeaveTypeEntity extends Equatable {
  const LeaveTypeEntity({
    required this.id,
    required this.name,
    required this.code,
    required this.unit,
    required this.requiresAllocation,
    required this.requiresApproval,
    required this.isActive,
  });

  final int id;
  final String name;
  final String code;
  final LeaveUnit unit;
  final bool requiresAllocation;
  final bool requiresApproval;
  final bool isActive;

  @override
  List<Object?> get props => [
    id,
    name,
    code,
    unit,
    requiresAllocation,
    requiresApproval,
    isActive,
  ];
}
