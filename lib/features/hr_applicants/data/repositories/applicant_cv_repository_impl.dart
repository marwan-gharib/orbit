import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_applicants/data/datasources/remote/applicant_cv_remote_data_source.dart';
import 'package:orbit/features/hr_applicants/domain/entities/downloaded_cv_entity.dart';
import 'package:orbit/features/hr_applicants/domain/params/download_cv_params.dart';
import 'package:orbit/features/hr_applicants/domain/repositories/applicant_cv_repository.dart';

class ApplicantCvRepositoryImpl implements ApplicantCvRepository {
  const ApplicantCvRepositoryImpl(this._remote);

  final ApplicantCvRemoteDataSource _remote;

  @override
  Future<ApiResult<DownloadedCvEntity>> downloadCv(
    DownloadCvParams params,
  ) async {
    try {
      return Success(await _remote.downloadCv(params));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
