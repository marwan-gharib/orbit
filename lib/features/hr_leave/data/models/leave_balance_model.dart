import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_leave_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_leave/data/models/leave_unit_wire.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_balance_entity.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_unit.dart';

/// Wire shape of one balance row.
final class LeaveBalanceModel {
  const LeaveBalanceModel({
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

  factory LeaveBalanceModel.fromJson(Map<String, dynamic> json) =>
      LeaveBalanceModel(
        leaveTypeId: JsonReader.requiredInt(
          json,
          HrLeaveApiKeys.leaveTypeIdKey,
        ),
        name: JsonReader.requiredString(json, ApiKeys.nameKey),
        code: JsonReader.requiredString(json, ApiKeys.codeKey),
        unit: LeaveUnitWire.leaveUnit(
          JsonReader.optionalString(json, HrLeaveApiKeys.unitKey),
        ),
        requiresAllocation: JsonReader.requiredBool(
          json,
          HrLeaveApiKeys.requiresAllocationKey,
        ),
        allocated: JsonReader.optionalNum(json, HrLeaveApiKeys.allocatedKey),
        used: JsonReader.requiredNum(json, HrLeaveApiKeys.usedKey),
        pending: JsonReader.requiredNum(json, HrLeaveApiKeys.pendingKey),
        remaining: JsonReader.optionalNum(json, HrLeaveApiKeys.remainingKey),
        validFrom: JsonReader.optionalDate(json, HrLeaveApiKeys.validFromKey),
        validTo: JsonReader.optionalDate(json, HrLeaveApiKeys.validToKey),
      );

  LeaveBalanceEntity toEntity() => LeaveBalanceEntity(
    leaveTypeId: leaveTypeId,
    name: name,
    code: code,
    unit: unit,
    requiresAllocation: requiresAllocation,
    allocated: allocated,
    used: used,
    pending: pending,
    remaining: remaining,
    validFrom: validFrom,
    validTo: validTo,
  );
}
