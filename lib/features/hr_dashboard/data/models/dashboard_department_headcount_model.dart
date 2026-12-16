import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_bucket_model.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_department_headcount_entity.dart';

final class DashboardDepartmentHeadcountModel {
  const DashboardDepartmentHeadcountModel({
    required this.total,
    required this.items,
  });

  final int total;
  final List<DashboardBucketModel> items;

  factory DashboardDepartmentHeadcountModel.fromJson(
    Map<String, dynamic> json,
  ) => DashboardDepartmentHeadcountModel(
    total: JsonReader.requiredInt(json, ApiKeys.totalKey),
    items: JsonReader.objectList(
      json,
      HrDashboardApiKeys.itemsKey,
      DashboardBucketModel.fromJson,
    ),
  );

  DashboardDepartmentHeadcountEntity toEntity() =>
      DashboardDepartmentHeadcountEntity(
        total: total,
        items: [for (final item in items) item.toEntity()],
      );
}
