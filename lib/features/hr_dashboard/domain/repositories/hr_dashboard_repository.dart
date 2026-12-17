import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_overview_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/params/dashboard_filter.dart';

abstract interface class HrDashboardRepository {
  Future<ApiResult<DashboardOverviewEntity>> getOverview(
    DashboardFilter filter,
  );
}
