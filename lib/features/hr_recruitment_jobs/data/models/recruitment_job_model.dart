import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_recruitment_jobs/data/models/recruitment_job_wire.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/entities/recruitment_job_entity.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/entities/recruitment_job_enums.dart';

/// Wire shape of one recruitment job (read-only, so no `toJson`).
final class RecruitmentJobModel {
  const RecruitmentJobModel({
    required this.id,
    required this.title,
    this.departmentId,
    required this.departmentName,
    this.positionId,
    required this.positionTitle,
    required this.openings,
    this.recruiterId,
    required this.recruiterFirstName,
    required this.recruiterLastName,
    required this.status,
    this.openedAt,
    this.closedAt,
    required this.description,
    required this.createdAt,
    required this.applicantsCount,
  });

  final int id;
  final String title;
  final int? departmentId;
  final String departmentName;
  final int? positionId;
  final String positionTitle;
  final int openings;
  final int? recruiterId;
  final String recruiterFirstName;
  final String recruiterLastName;
  final RecruitmentJobStatus status;
  final DateTime? openedAt;
  final DateTime? closedAt;
  final String description;
  final DateTime createdAt;
  final int applicantsCount;

  factory RecruitmentJobModel.fromJson(Map<String, dynamic> json) =>
      RecruitmentJobModel(
        id: JsonReader.requiredInt(json, HrOrgApiKeys.jobIdKey),
        title: JsonReader.requiredString(json, ApiKeys.titleKey),
        departmentId: JsonReader.optionalInt(json, HrApiKeys.departmentIdKey),
        departmentName: JsonReader.stringOrEmpty(
          json,
          HrOrgApiKeys.departmentDepartmentNameKey,
        ),
        positionId: JsonReader.optionalInt(json, HrApiKeys.positionIdKey),
        positionTitle: JsonReader.stringOrEmpty(
          json,
          HrApiKeys.positionTitleKey,
        ),
        openings: JsonReader.requiredInt(json, HrOrgApiKeys.openingsKey),
        recruiterId: JsonReader.optionalInt(json, HrOrgApiKeys.recruiterIdKey),
        recruiterFirstName: JsonReader.stringOrEmpty(
          json,
          HrOrgApiKeys.recruiterFirstNameKey,
        ),
        recruiterLastName: JsonReader.stringOrEmpty(
          json,
          HrOrgApiKeys.recruiterLastNameKey,
        ),
        status: RecruitmentJobWire.recruitmentJobStatus(
          JsonReader.optionalString(json, ApiKeys.statusKey),
        ),
        openedAt: JsonReader.optionalDate(json, HrOrgApiKeys.openedAtKey),
        closedAt: JsonReader.optionalDate(json, ApiKeys.closedAtKey),
        description: JsonReader.stringOrEmpty(json, ApiKeys.descriptionKey),
        createdAt: JsonReader.requiredInstant(json, ApiKeys.createdAtKey),
        applicantsCount: JsonReader.requiredInt(
          json,
          HrOrgApiKeys.applicantsCountKey,
        ),
      );

  RecruitmentJobEntity toEntity() => RecruitmentJobEntity(
    id: id,
    title: title,
    departmentId: departmentId,
    departmentName: departmentName,
    positionId: positionId,
    positionTitle: positionTitle,
    openings: openings,
    recruiterId: recruiterId,
    recruiterFirstName: recruiterFirstName,
    recruiterLastName: recruiterLastName,
    status: status,
    openedAt: openedAt,
    closedAt: closedAt,
    description: description,
    createdAt: createdAt,
    applicantsCount: applicantsCount,
  );
}
