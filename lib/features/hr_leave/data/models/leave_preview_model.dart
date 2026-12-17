import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_leave_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_leave/data/models/leave_unit_wire.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_preview_entity.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_unit.dart';

/// Wire shape of the preview response.
final class LeavePreviewModel {
  const LeavePreviewModel({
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

  factory LeavePreviewModel.fromJson(
    Map<String, dynamic> json,
  ) => LeavePreviewModel(
    employeeId: JsonReader.requiredInt(json, ApiKeys.employeeIdKey),
    leaveTypeId: JsonReader.requiredInt(json, HrLeaveApiKeys.leaveTypeIdKey),
    unit: LeaveUnitWire.leaveUnit(
      JsonReader.optionalString(json, HrLeaveApiKeys.unitKey),
    ),
    dateFrom: JsonReader.requiredDate(json, HrOrgApiKeys.dateFromKey),
    dateTo: JsonReader.requiredDate(json, HrOrgApiKeys.dateToKey),
    countedDays: JsonReader.requiredNum(json, HrLeaveApiKeys.countedDaysKey),
    weekendDays: JsonReader.requiredInt(json, HrLeaveApiKeys.weekendDaysKey),
    holidayDays: JsonReader.requiredInt(json, HrLeaveApiKeys.holidayDaysKey),
    requestedAmount: JsonReader.requiredNum(
      json,
      HrLeaveApiKeys.requestedAmountKey,
    ),
    balanceRemaining: JsonReader.optionalNum(
      json,
      HrLeaveApiKeys.balanceRemainingKey,
    ),
    hasEnoughBalance: JsonReader.requiredBool(
      json,
      HrLeaveApiKeys.enoughBalanceKey,
    ),
    overlaps: JsonReader.requiredBool(json, HrLeaveApiKeys.overlapsKey),
  );

  LeavePreviewEntity toEntity() => LeavePreviewEntity(
    employeeId: employeeId,
    leaveTypeId: leaveTypeId,
    unit: unit,
    dateFrom: dateFrom,
    dateTo: dateTo,
    countedDays: countedDays,
    weekendDays: weekendDays,
    holidayDays: holidayDays,
    requestedAmount: requestedAmount,
    balanceRemaining: balanceRemaining,
    hasEnoughBalance: hasEnoughBalance,
    overlaps: overlaps,
  );
}
