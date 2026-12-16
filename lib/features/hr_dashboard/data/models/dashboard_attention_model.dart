import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_attention_entity.dart';

final class DashboardAttentionModel {
  const DashboardAttentionModel({
    required this.pendingRegistrations,
    required this.documentsExpiring,
    required this.contractsEnding,
    required this.appraisalsInProgress,
    required this.payrollDrafts,
    required this.total,
  });

  final int pendingRegistrations;
  final int documentsExpiring;
  final int contractsEnding;
  final int appraisalsInProgress;
  final int payrollDrafts;
  final int total;

  factory DashboardAttentionModel.fromJson(Map<String, dynamic> json) =>
      DashboardAttentionModel(
        pendingRegistrations: JsonReader.requiredInt(
          json,
          HrDashboardApiKeys.registrationRequestsPendingKey,
        ),
        documentsExpiring: JsonReader.requiredInt(
          json,
          HrDashboardApiKeys.documentsExpiringKey,
        ),
        contractsEnding: JsonReader.requiredInt(
          json,
          HrDashboardApiKeys.contractsEndingKey,
        ),
        appraisalsInProgress: JsonReader.requiredInt(
          json,
          HrDashboardApiKeys.appraisalsInProgressKey,
        ),
        payrollDrafts: JsonReader.requiredInt(
          json,
          HrDashboardApiKeys.payrollDraftsKey,
        ),
        total: JsonReader.requiredInt(json, ApiKeys.totalKey),
      );

  DashboardAttentionEntity toEntity() => DashboardAttentionEntity(
    pendingRegistrations: pendingRegistrations,
    documentsExpiring: documentsExpiring,
    contractsEnding: contractsEnding,
    appraisalsInProgress: appraisalsInProgress,
    payrollDrafts: payrollDrafts,
    total: total,
  );
}
