import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_bucket_model.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_workforce_mix_entity.dart';

final class DashboardWorkforceMixModel {
  const DashboardWorkforceMixModel({
    required this.total,
    required this.employmentType,
    required this.gender,
    required this.status,
    required this.branch,
  });

  final int total;
  final List<DashboardBucketModel> employmentType;
  final List<DashboardBucketModel> gender;
  final List<DashboardBucketModel> status;
  final List<DashboardBucketModel> branch;

  factory DashboardWorkforceMixModel.fromJson(Map<String, dynamic> json) =>
      DashboardWorkforceMixModel(
        total: JsonReader.requiredInt(json, ApiKeys.totalKey),
        employmentType: JsonReader.objectList(
          json,
          HrApiKeys.employmentTypeKey,
          DashboardBucketModel.fromJson,
        ),
        gender: JsonReader.objectList(
          json,
          HrApiKeys.genderKey,
          DashboardBucketModel.fromJson,
        ),
        status: JsonReader.objectList(
          json,
          ApiKeys.statusKey,
          DashboardBucketModel.fromJson,
        ),
        branch: JsonReader.objectList(
          json,
          HrDashboardApiKeys.branchKey,
          DashboardBucketModel.fromJson,
        ),
      );

  DashboardWorkforceMixEntity toEntity() => DashboardWorkforceMixEntity(
    total: total,
    employmentType: [for (final item in employmentType) item.toEntity()],
    gender: [for (final item in gender) item.toEntity()],
    status: [for (final item in status) item.toEntity()],
    branch: [for (final item in branch) item.toEntity()],
  );
}
