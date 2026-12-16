import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_leave_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_leave/data/models/leave_unit_wire.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_type_entity.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_unit.dart';

/// Wire shape of one leave type.
final class LeaveTypeModel {
  const LeaveTypeModel({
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

  factory LeaveTypeModel.fromJson(Map<String, dynamic> json) => LeaveTypeModel(
    id: JsonReader.requiredInt(json, HrLeaveApiKeys.leaveTypeIdKey),
    name: JsonReader.requiredString(json, ApiKeys.nameKey),
    code: JsonReader.requiredString(json, ApiKeys.codeKey),
    unit: LeaveUnitWire.leaveUnit(
      JsonReader.optionalString(json, HrLeaveApiKeys.unitKey),
    ),
    requiresAllocation: JsonReader.requiredBool(
      json,
      HrLeaveApiKeys.requiresAllocationKey,
    ),
    requiresApproval: JsonReader.requiredBool(
      json,
      HrLeaveApiKeys.requiresApprovalKey,
    ),
    isActive: JsonReader.requiredBool(json, HrLeaveApiKeys.isActiveKey),
  );

  LeaveTypeEntity toEntity() => LeaveTypeEntity(
    id: id,
    name: name,
    code: code,
    unit: unit,
    requiresAllocation: requiresAllocation,
    requiresApproval: requiresApproval,
    isActive: isActive,
  );
}
