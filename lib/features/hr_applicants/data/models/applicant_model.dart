import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_applicants/data/models/applicant_wire.dart';
import 'package:orbit/features/hr_applicants/domain/entities/applicant_entity.dart';
import 'package:orbit/features/hr_applicants/domain/entities/applicant_enums.dart';

/// Wire shape of one applicant (read-only, so no `toJson`).
final class ApplicantModel {
  const ApplicantModel({
    required this.id,
    required this.jobId,
    required this.jobTitle,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.stage,
    this.interviewDate,
    this.hiredEmployeeId,
    this.hiredEmployeeCode,
    required this.notes,
    required this.createdAt,
    this.cvDownloadUrl,
  });

  final int id;
  final int jobId;
  final String jobTitle;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final ApplicantStage stage;
  final DateTime? interviewDate;
  final int? hiredEmployeeId;
  final String? hiredEmployeeCode;
  final String notes;
  final DateTime createdAt;
  final String? cvDownloadUrl;

  factory ApplicantModel.fromJson(Map<String, dynamic> json) => ApplicantModel(
    id: JsonReader.requiredInt(json, HrOrgApiKeys.applicantIdKey),
    jobId: JsonReader.requiredInt(json, HrOrgApiKeys.jobIdKey),
    jobTitle: JsonReader.stringOrEmpty(json, HrOrgApiKeys.jobTitleKey),
    firstName: JsonReader.stringOrEmpty(json, ApiKeys.firstNameKey),
    lastName: JsonReader.stringOrEmpty(json, ApiKeys.lastNameKey),
    email: JsonReader.stringOrEmpty(json, ApiKeys.emailKey),
    phone: JsonReader.stringOrEmpty(json, ApiKeys.phoneKey),
    stage: ApplicantWire.applicantStage(
      JsonReader.optionalString(json, ApiKeys.stageKey),
    ),
    interviewDate: JsonReader.optionalInstant(
      json,
      HrOrgApiKeys.interviewDateKey,
    ),
    hiredEmployeeId: JsonReader.optionalInt(
      json,
      HrOrgApiKeys.hiredEmployeeIdKey,
    ),
    hiredEmployeeCode: JsonReader.optionalString(
      json,
      HrOrgApiKeys.hiredEmployeeEmployeeCodeKey,
    ),
    notes: JsonReader.stringOrEmpty(json, ApiKeys.notesRootKey),
    createdAt: JsonReader.requiredInstant(json, ApiKeys.createdAtKey),
    cvDownloadUrl: JsonReader.optionalString(
      json,
      HrOrgApiKeys.cvDownloadUrlKey,
    ),
  );

  ApplicantEntity toEntity() => ApplicantEntity(
    id: id,
    jobId: jobId,
    jobTitle: jobTitle,
    firstName: firstName,
    lastName: lastName,
    email: email,
    phone: phone,
    stage: stage,
    interviewDate: interviewDate,
    hiredEmployeeId: hiredEmployeeId,
    hiredEmployeeCode: hiredEmployeeCode,
    notes: notes,
    createdAt: createdAt,
    cvDownloadUrl: cvDownloadUrl,
  );
}
