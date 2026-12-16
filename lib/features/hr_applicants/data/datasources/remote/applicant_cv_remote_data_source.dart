import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/constants/http_header_names.dart';
import 'package:orbit/core/helpers/download_file_names.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/network/downloaded_file.dart';
import 'package:orbit/core/services/app_directories.dart';
import 'package:orbit/features/hr_applicants/domain/entities/downloaded_cv_entity.dart';
import 'package:orbit/features/hr_applicants/domain/params/download_cv_params.dart';

/// Streams one CV into the app's private documents folder, one sub-folder per
/// applicant so files with the same name never collide.
class ApplicantCvRemoteDataSource {
  const ApplicantCvRemoteDataSource(this._client, this._directories);

  final BaseApiClient _client;
  final AppDirectories _directories;

  Future<DownloadedCvEntity> downloadCv(DownloadCvParams params) async {
    var fileName = '';
    String? mimeType;
    final file = await _client.downloadToFile(
      Endpoints.hrApplicantCv,
      queryParameters: QueryParams.compact({
        HrOrgApiKeys.applicantIdKey: params.applicantId,
      }),
      savePath: (headers) {
        mimeType = DownloadFileNames.mimeTypeOf(
          headers.firstValue(HttpHeaderNames.contentType),
        );
        fileName = _fileName(params.applicantId, headers, mimeType);
        return _directories.filePath(
          directory: [
            AppConsts.hrApplicantCvDirectory,
            '${params.applicantId}',
          ],
          fileName: fileName,
        );
      },
      onProgress: params.onProgress,
      cancelToken: params.cancelToken,
    );
    return DownloadedCvEntity(
      applicantId: params.applicantId,
      filePath: file.path,
      fileName: fileName,
      mimeType: mimeType,
    );
  }

  /// The server's name when it sends a usable one, else `cv_<id>`.
  String _fileName(int applicantId, DownloadHeaders headers, String? mimeType) {
    final sent = DownloadFileNames.fromContentDisposition(
      headers.firstValue(HttpHeaderNames.contentDisposition),
    );
    final name = sent == null ? '' : DownloadFileNames.sanitize(sent);
    return DownloadFileNames.ensureExtension(
      name.isEmpty
          ? '${AppConsts.hrApplicantCvFallbackPrefix}$applicantId'
          : name,
      mimeType,
    );
  }
}
