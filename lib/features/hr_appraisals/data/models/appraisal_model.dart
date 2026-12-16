import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_appraisals/data/models/appraisal_wire.dart';
import 'package:orbit/features/hr_appraisals/domain/entities/appraisal_entity.dart';
import 'package:orbit/features/hr_appraisals/domain/entities/appraisal_enums.dart';

/// Wire shape of one appraisal (read-only, so no `toJson`).
final class AppraisalModel {
  const AppraisalModel({
    required this.id,
    required this.employeeId,
    this.reviewerId,
    required this.periodStart,
    required this.periodEnd,
    required this.employeeFeedback,
    required this.managerFeedback,
    this.rating,
    required this.status,
    required this.goals,
    required this.createdAt,
  });

  final int id;
  final int employeeId;
  final int? reviewerId;
  final DateTime periodStart;
  final DateTime periodEnd;
  final String employeeFeedback;
  final String managerFeedback;
  final int? rating;
  final AppraisalStatus status;
  final String goals;
  final DateTime createdAt;

  factory AppraisalModel.fromJson(Map<String, dynamic> json) => AppraisalModel(
    id: JsonReader.requiredInt(json, HrOrgApiKeys.appraisalIdKey),
    employeeId: JsonReader.requiredInt(json, ApiKeys.employeeIdKey),
    reviewerId: JsonReader.optionalInt(json, HrOrgApiKeys.reviewerIdKey),
    periodStart: JsonReader.requiredDate(json, HrOrgApiKeys.periodStartKey),
    periodEnd: JsonReader.requiredDate(json, HrOrgApiKeys.periodEndKey),
    employeeFeedback: JsonReader.stringOrEmpty(
      json,
      HrOrgApiKeys.employeeFeedbackKey,
    ),
    managerFeedback: JsonReader.stringOrEmpty(
      json,
      HrOrgApiKeys.managerFeedbackKey,
    ),
    rating: _rating(JsonReader.optionalInt(json, HrOrgApiKeys.ratingKey)),
    status: AppraisalWire.appraisalStatus(
      JsonReader.optionalString(json, ApiKeys.statusKey),
    ),
    goals: JsonReader.stringOrEmpty(json, HrOrgApiKeys.goalsKey),
    createdAt: JsonReader.requiredInstant(json, ApiKeys.createdAtKey),
  );

  /// Ratings run 1 to 5; anything else means "not rated".
  static int? _rating(int? value) =>
      value == null || value < 1 || value > 5 ? null : value;

  AppraisalEntity toEntity() => AppraisalEntity(
    id: id,
    employeeId: employeeId,
    reviewerId: reviewerId,
    periodStart: periodStart,
    periodEnd: periodEnd,
    employeeFeedback: employeeFeedback,
    managerFeedback: managerFeedback,
    rating: rating,
    status: status,
    goals: goals,
    createdAt: createdAt,
  );
}
