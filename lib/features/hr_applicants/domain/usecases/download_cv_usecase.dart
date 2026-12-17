import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_applicants/domain/entities/downloaded_cv_entity.dart';
import 'package:orbit/features/hr_applicants/domain/params/download_cv_params.dart';
import 'package:orbit/features/hr_applicants/domain/repositories/applicant_cv_repository.dart';

class DownloadCvUseCase {
  const DownloadCvUseCase(this._repository);

  final ApplicantCvRepository _repository;

  Future<ApiResult<DownloadedCvEntity>> call(DownloadCvParams params) =>
      _repository.downloadCv(params);
}
