import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_overview_model.dart';
import 'package:orbit/features/hr_dashboard/domain/params/dashboard_filter.dart';

class HrDashboardRemoteDataSource {
  const HrDashboardRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<DashboardOverviewModel> getOverview(DashboardFilter filter) async {
    final body = await _client.get(
      Endpoints.hrDashboard,
      queryParameters: QueryParams.compact({
        HrDashboardApiKeys.rangeKey: filter.rangeMonths,
        HrDashboardApiKeys.daysKey: filter.days,
        HrDashboardApiKeys.branchKey: filter.branchId,
        HrOrgApiKeys.dateKey: QueryParams.date(filter.date),
        ApiKeys.currencyKey: filter.currency,
      }),
    );
    return DashboardOverviewModel.fromJson(JsonReader.object(body));
  }
}
