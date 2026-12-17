import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_recruitment_jobs/data/models/recruitment_job_model.dart';
import 'package:orbit/features/hr_recruitment_jobs/data/models/recruitment_job_wire.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/params/get_recruitment_jobs_params.dart';

class RecruitmentJobsRemoteDataSource {
  const RecruitmentJobsRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<PagedResult<RecruitmentJobModel>> getRecruitmentJobs(
    GetRecruitmentJobsParams params,
  ) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.hrRecruitmentJobs,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        HrApiKeys.searchKey: filter.search,
        HrOrgApiKeys.jobIdKey: filter.jobId,
        ApiKeys.titleKey: filter.title,
        HrApiKeys.departmentIdKey: filter.departmentId,
        HrApiKeys.positionIdKey: filter.positionId,
        HrOrgApiKeys.recruiterIdKey: filter.recruiterId,
        ApiKeys.statusKey: RecruitmentJobWire.recruitmentJobStatusToWire(
          filter.status,
        ),
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: RecruitmentJobModel.fromJson,
    );
  }
}
