import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_applicants/domain/entities/applicant_entity.dart';
import 'package:orbit/features/hr_applicants/domain/params/get_applicants_params.dart';
import 'package:orbit/features/hr_applicants/domain/repositories/applicants_repository.dart';

class GetApplicantsUseCase {
  const GetApplicantsUseCase(this._repository);

  final ApplicantsRepository _repository;

  Future<ApiResult<PagedResult<ApplicantEntity>>> call(
    GetApplicantsParams params,
  ) => _repository.getApplicants(params);
}
