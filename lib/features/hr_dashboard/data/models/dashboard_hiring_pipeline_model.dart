import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_bucket_model.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_hiring_pipeline_entity.dart';

final class DashboardHiringPipelineModel {
  const DashboardHiringPipelineModel({
    required this.openJobs,
    required this.openPositions,
    required this.candidates,
    required this.stages,
  });

  final int openJobs;
  final int openPositions;
  final int candidates;
  final List<DashboardBucketModel> stages;

  factory DashboardHiringPipelineModel.fromJson(Map<String, dynamic> json) =>
      DashboardHiringPipelineModel(
        openJobs: JsonReader.requiredInt(json, HrDashboardApiKeys.openJobsKey),
        openPositions: JsonReader.requiredInt(
          json,
          HrDashboardApiKeys.openPositionsKey,
        ),
        candidates: JsonReader.requiredInt(
          json,
          HrDashboardApiKeys.candidatesKey,
        ),
        stages: JsonReader.objectList(
          json,
          HrDashboardApiKeys.stagesKey,
          DashboardBucketModel.fromJson,
        ),
      );

  DashboardHiringPipelineEntity toEntity() => DashboardHiringPipelineEntity(
    openJobs: openJobs,
    openPositions: openPositions,
    candidates: candidates,
    stages: [for (final item in stages) item.toEntity()],
  );
}
