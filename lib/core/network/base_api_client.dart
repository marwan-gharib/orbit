import 'package:orbit/core/network/downloaded_file.dart';
import 'package:orbit/core/utils/download_cancel_token.dart';

/// Client-agnostic HTTP contract. Implementations must return the decoded
/// response body and throw only `AppException` subtypes — never a raw
/// Dio/platform error.
abstract interface class BaseApiClient {
  /// [data] is a request body on GET, for the occasional API designed that
  /// way. Kept as an explicit parameter so switching such an endpoint to a
  /// query param or POST later happens in one place.
  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    Map<String, Object>? extra,
    Object? data,
  });

  Future<dynamic> post(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    Map<String, Object>? extra,
  });

  Future<dynamic> put(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    Map<String, Object>? extra,
  });

  Future<dynamic> patch(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    Map<String, Object>? extra,
  });

  Future<dynamic> delete(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    Map<String, Object>? extra,
  });

  /// Streams the response body of a GET straight to a file instead of
  /// buffering it, reporting progress and honoring cancellation. The target
  /// path comes from [savePath] once the response headers are known; a failed
  /// or cancelled download leaves no partial file behind. Errors surface as
  /// `AppException` subtypes like every other verb.
  Future<DownloadedFile> downloadToFile(
    String path, {
    required DownloadPathBuilder savePath,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    Map<String, Object>? extra,
    DownloadProgressCallback? onProgress,
    DownloadCancelToken? cancelToken,
  });
}
