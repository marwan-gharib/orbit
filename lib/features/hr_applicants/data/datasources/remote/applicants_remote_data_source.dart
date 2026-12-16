import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_applicants/data/models/applicant_model.dart';
import 'package:orbit/features/hr_applicants/data/models/applicant_wire.dart';
import 'package:orbit/features/hr_applicants/domain/params/get_applicants_params.dart';

class ApplicantsRemoteDataSource {
  const ApplicantsRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<PagedResult<ApplicantModel>> getApplicants(
    GetApplicantsParams params,
  ) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.hrApplicants,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        HrApiKeys.searchKey: filter.search,
        HrOrgApiKeys.jobIdKey: filter.jobId,
        ApiKeys.stageKey: ApplicantWire.applicantStageToWire(filter.stage),
        HrOrgApiKeys.hiredEmployeeIdKey: filter.hiredEmployeeId,
        HrOrgApiKeys.interviewFromKey: QueryParams.date(filter.interviewFrom),
        HrOrgApiKeys.interviewToKey: QueryParams.date(filter.interviewTo),
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: ApplicantModel.fromJson,
    );
  }
}
