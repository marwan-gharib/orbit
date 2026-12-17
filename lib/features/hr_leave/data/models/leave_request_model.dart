import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/constants/hr_leave_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_leave/data/models/leave_request_wire.dart';
import 'package:orbit/features/hr_leave/data/models/leave_unit_wire.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_entity.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_enums.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_unit.dart';

/// Wire shape of one leave request (read-only, so no `toJson`).
final class LeaveRequestModel {
  const LeaveRequestModel({
    required this.id,
    required this.employeeId,
    required this.employeeFirstName,
    required this.employeeLastName,
    required this.employeeCode,
    required this.leaveTypeId,
    required this.leaveTypeName,
    required this.leaveTypeCode,
    required this.unit,
    required this.dateFrom,
    required this.dateTo,
    required this.requestedAmount,
    required this.status,
    this.approverId,
    this.approverFirstName,
    this.approverLastName,
    required this.employeeComment,
    required this.reviewerComment,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final int employeeId;
  final String employeeFirstName;
  final String employeeLastName;
  final String employeeCode;
  final int leaveTypeId;
  final String leaveTypeName;
  final String leaveTypeCode;
  final LeaveUnit unit;
  final DateTime dateFrom;
  final DateTime dateTo;
  final num requestedAmount;
  final LeaveStatus status;
  final int? approverId;
  final String? approverFirstName;
  final String? approverLastName;
  final String employeeComment;
  final String reviewerComment;
  final DateTime createdAt;
  final DateTime updatedAt;

  factory LeaveRequestModel.fromJson(Map<String, dynamic> json) =>
      LeaveRequestModel(
        id: JsonReader.requiredInt(json, HrLeaveApiKeys.leaveIdKey),
        employeeId: JsonReader.requiredInt(json, ApiKeys.employeeIdKey),
        employeeFirstName: JsonReader.stringOrEmpty(
          json,
          HrApiKeys.employeeFirstNameKey,
        ),
        employeeLastName: JsonReader.stringOrEmpty(
          json,
          HrApiKeys.employeeLastNameKey,
        ),
        employeeCode: JsonReader.stringOrEmpty(
          json,
          HrApiKeys.employeeCodeNestedKey,
        ),
        leaveTypeId: JsonReader.requiredInt(
          json,
          HrLeaveApiKeys.leaveTypeIdKey,
        ),
        leaveTypeName: JsonReader.stringOrEmpty(
          json,
          HrLeaveApiKeys.leaveTypeNameKey,
        ),
        leaveTypeCode: JsonReader.stringOrEmpty(
          json,
          HrLeaveApiKeys.leaveTypeCodeKey,
        ),
        unit: LeaveUnitWire.leaveUnit(
          JsonReader.optionalString(json, HrLeaveApiKeys.leaveTypeUnitKey),
        ),
        dateFrom: JsonReader.requiredDate(json, HrOrgApiKeys.dateFromKey),
        dateTo: JsonReader.requiredDate(json, HrOrgApiKeys.dateToKey),
        requestedAmount: JsonReader.requiredNum(
          json,
          HrLeaveApiKeys.requestedAmountKey,
        ),
        status: LeaveRequestWire.leaveStatus(
          JsonReader.optionalString(json, ApiKeys.statusKey),
        ),
        approverId: JsonReader.optionalInt(json, HrLeaveApiKeys.approverIdKey),
        approverFirstName: JsonReader.optionalString(
          json,
          HrLeaveApiKeys.approverFirstNameKey,
        ),
        approverLastName: JsonReader.optionalString(
          json,
          HrLeaveApiKeys.approverLastNameKey,
        ),
        employeeComment: JsonReader.stringOrEmpty(
          json,
          HrLeaveApiKeys.employeeCommentKey,
        ),
        reviewerComment: JsonReader.stringOrEmpty(
          json,
          HrLeaveApiKeys.reviewerCommentKey,
        ),
        createdAt: JsonReader.requiredInstant(json, ApiKeys.createdAtKey),
        updatedAt: JsonReader.requiredInstant(json, ApiKeys.updatedAtKey),
      );

  LeaveRequestEntity toEntity() => LeaveRequestEntity(
    id: id,
    employeeId: employeeId,
    employeeFirstName: employeeFirstName,
    employeeLastName: employeeLastName,
    employeeCode: employeeCode,
    leaveTypeId: leaveTypeId,
    leaveTypeName: leaveTypeName,
    leaveTypeCode: leaveTypeCode,
    unit: unit,
    dateFrom: dateFrom,
    dateTo: dateTo,
    requestedAmount: requestedAmount,
    status: status,
    approverId: approverId,
    approverFirstName: approverFirstName,
    approverLastName: approverLastName,
    employeeComment: employeeComment,
    reviewerComment: reviewerComment,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}
