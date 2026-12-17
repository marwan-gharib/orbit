import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_dashboard/data/datasources/remote/hr_dashboard_remote_data_source.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_overview_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/params/dashboard_filter.dart';
import 'package:orbit/features/hr_dashboard/domain/repositories/hr_dashboard_repository.dart';

class HrDashboardRepositoryImpl implements HrDashboardRepository {
  const HrDashboardRepositoryImpl(this._remote);

  final HrDashboardRemoteDataSource _remote;

  @override
  Future<ApiResult<DashboardOverviewEntity>> getOverview(
    DashboardFilter filter,
  ) async {
    try {
      final model = await _remote.getOverview(filter);
      return Success(model.toEntity());
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
