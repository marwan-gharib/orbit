import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_applicants/data/datasources/remote/applicants_remote_data_source.dart';
import 'package:orbit/features/hr_applicants/domain/entities/applicant_entity.dart';
import 'package:orbit/features/hr_applicants/domain/params/get_applicants_params.dart';
import 'package:orbit/features/hr_applicants/domain/repositories/applicants_repository.dart';

class ApplicantsRepositoryImpl implements ApplicantsRepository {
  const ApplicantsRepositoryImpl(this._remote);

  final ApplicantsRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<ApplicantEntity>>> getApplicants(
    GetApplicantsParams params,
  ) async {
    try {
      final page = await _remote.getApplicants(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
