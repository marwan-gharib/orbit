import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_applicants/domain/entities/downloaded_cv_entity.dart';
import 'package:orbit/features/hr_applicants/domain/params/download_cv_params.dart';

abstract interface class ApplicantCvRepository {
  Future<ApiResult<DownloadedCvEntity>> downloadCv(DownloadCvParams params);
}
