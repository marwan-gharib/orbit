import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_appraisals/data/models/appraisal_model.dart';
import 'package:orbit/features/hr_appraisals/data/models/appraisal_wire.dart';
import 'package:orbit/features/hr_appraisals/domain/params/get_appraisals_params.dart';

class AppraisalsRemoteDataSource {
  const AppraisalsRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<PagedResult<AppraisalModel>> getAppraisals(
    GetAppraisalsParams params,
  ) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.hrAppraisals,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        HrOrgApiKeys.appraisalIdKey: filter.appraisalId,
        ApiKeys.employeeIdKey: filter.employeeId,
        HrOrgApiKeys.reviewerIdKey: filter.reviewerId,
        HrOrgApiKeys.periodStartKey: QueryParams.date(filter.periodStart),
        HrOrgApiKeys.periodEndKey: QueryParams.date(filter.periodEnd),
        ApiKeys.statusKey: AppraisalWire.appraisalStatusToWire(filter.status),
        HrOrgApiKeys.ratingKey: filter.rating,
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: AppraisalModel.fromJson,
    );
  }
}
