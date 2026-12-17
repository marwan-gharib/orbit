import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_reader.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_bucket_entity.dart';

final class DashboardBucketModel {
  const DashboardBucketModel({
    this.key,
    required this.label,
    required this.count,
  });

  final String? key;
  final String label;
  final int count;

  factory DashboardBucketModel.fromJson(Map<String, dynamic> json) =>
      DashboardBucketModel(
        key: DashboardReader.key(json, HrDashboardApiKeys.keyKey),
        label: JsonReader.stringOrEmpty(json, ApiKeys.labelKey),
        count: JsonReader.requiredInt(json, ApiKeys.countKey),
      );

  DashboardBucketEntity toEntity() =>
      DashboardBucketEntity(key: key, label: label, count: count);
}
