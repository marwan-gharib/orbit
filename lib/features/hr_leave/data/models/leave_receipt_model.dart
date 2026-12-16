import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_leave_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_leave/data/models/leave_request_wire.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_receipt_entity.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_enums.dart';

/// Wire shape of the create response.
final class LeaveReceiptModel {
  const LeaveReceiptModel({
    required this.leaveId,
    required this.requestedAmount,
    required this.status,
  });

  final int leaveId;
  final num requestedAmount;
  final LeaveStatus status;

  factory LeaveReceiptModel.fromJson(Map<String, dynamic> json) =>
      LeaveReceiptModel(
        leaveId: JsonReader.requiredInt(json, HrLeaveApiKeys.leaveIdKey),
        requestedAmount: JsonReader.requiredNum(
          json,
          HrLeaveApiKeys.requestedAmountKey,
        ),
        status: LeaveRequestWire.leaveStatus(
          JsonReader.optionalString(json, ApiKeys.statusKey),
        ),
      );

  LeaveReceiptEntity toEntity() => LeaveReceiptEntity(
    leaveId: leaveId,
    requestedAmount: requestedAmount,
    status: status,
  );
}
