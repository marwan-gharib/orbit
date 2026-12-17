import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_applicants/domain/entities/applicant_entity.dart';
import 'package:orbit/features/hr_applicants/domain/params/get_applicants_params.dart';

abstract interface class ApplicantsRepository {
  Future<ApiResult<PagedResult<ApplicantEntity>>> getApplicants(
    GetApplicantsParams params,
  );
}
