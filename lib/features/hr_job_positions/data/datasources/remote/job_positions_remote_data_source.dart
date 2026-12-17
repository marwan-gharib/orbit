import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_job_positions/data/models/job_position_model.dart';
import 'package:orbit/features/hr_job_positions/domain/params/get_job_positions_params.dart';

class JobPositionsRemoteDataSource {
  const JobPositionsRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<PagedResult<JobPositionModel>> getJobPositions(
    GetJobPositionsParams params,
  ) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.hrJobPositions,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        HrApiKeys.positionIdKey: filter.positionId,
        ApiKeys.titleKey: filter.title,
        HrApiKeys.departmentIdKey: filter.departmentId,
        HrOrgApiKeys.expectedEmployeeCountKey: filter.expectedEmployeeCount,
        HrOrgApiKeys.activeKey: filter.isActive,
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: JobPositionModel.fromJson,
    );
  }
}
