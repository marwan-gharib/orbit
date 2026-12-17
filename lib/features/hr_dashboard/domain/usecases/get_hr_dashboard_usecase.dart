import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_overview_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/params/dashboard_filter.dart';
import 'package:orbit/features/hr_dashboard/domain/repositories/hr_dashboard_repository.dart';

class GetHrDashboardUseCase {
  const GetHrDashboardUseCase(this._repository);

  final HrDashboardRepository _repository;

  Future<ApiResult<DashboardOverviewEntity>> call(DashboardFilter filter) =>
      _repository.getOverview(filter);
}
