import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/core/utils/download_cancel_token.dart';
import 'package:orbit/features/hr_applicants/domain/params/download_cv_params.dart';
import 'package:orbit/features/hr_applicants/domain/usecases/download_cv_usecase.dart';
import 'package:orbit/features/hr_applicants/domain/usecases/open_cv_usecase.dart';
import 'package:orbit/features/hr_applicants/domain/usecases/share_cv_usecase.dart';
import 'package:orbit/features/hr_applicants/presentation/cubits/cv_download/cv_download_state.dart';

/// Downloads one CV at a time. A request made while one is running is ignored;
/// [cancel] stops it.
class CvDownloadCubit extends Cubit<CvDownloadState> {
  CvDownloadCubit(this._download, this._open, this._share)
    : super(const CvDownloadInitial());

  final DownloadCvUseCase _download;
  final OpenCvUseCase _open;
  final ShareCvUseCase _share;

  DownloadCancelToken? _token;
  int _lastReportedStep = -1;

  Future<void> download(int applicantId) async {
    if (state is CvDownloadLoading) return;
    final token = DownloadCancelToken();
    _token = token;
    _lastReportedStep = -1;
    emit(CvDownloadLoading(applicantId: applicantId));
    final result = await _download(
      DownloadCvParams(
        applicantId: applicantId,
        cancelToken: token,
        onProgress: (received, total) =>
            _onProgress(token, applicantId, received, total),
      ),
    );
    if (isClosed || !identical(_token, token)) return;
    _token = null;
    result.fold(
      (failure) => emit(
        failure is CancelledFailure
            ? const CvDownloadInitial()
            : CvDownloadError(applicantId: applicantId, failure: failure),
      ),
      (file) => emit(CvDownloadSuccess(file)),
    );
  }

  Future<void> openFile() async {
    final current = state;
    if (current is! CvDownloadSuccess) return;
    final outcome = await _open(current.file);
    if (isClosed) return;
    emit(
      CvDownloadSuccess(
        current.file,
        openOutcome: outcome,
        attempt: current.attempt + 1,
      ),
    );
  }

  Future<void> shareFile() async {
    final current = state;
    if (current is! CvDownloadSuccess) return;
    final shown = await _share(current.file);
    if (isClosed) return;
    emit(
      CvDownloadSuccess(
        current.file,
        shareFailed: !shown,
        attempt: current.attempt + 1,
      ),
    );
  }

  /// Back to idle once the screen has handled the last result.
  void reset() {
    if (state is! CvDownloadLoading) emit(const CvDownloadInitial());
  }

  void cancel() {
    final token = _token;
    if (token == null) return;
    _token = null;
    token.cancel();
    emit(const CvDownloadInitial());
  }

  /// Emits when the percentage moves, not on every network chunk.
  void _onProgress(
    DownloadCancelToken token,
    int applicantId,
    int received,
    int total,
  ) {
    if (isClosed || token.isCancelled || !identical(_token, token)) return;
    final step = total > 0
        ? received * 100 ~/ total
        : received ~/ AppConsts.downloadUnknownTotalStepBytes;
    if (step == _lastReportedStep) return;
    _lastReportedStep = step;
    emit(
      CvDownloadLoading(
        applicantId: applicantId,
        received: received,
        total: total,
      ),
    );
  }

  @override
  Future<void> close() {
    _token?.cancel();
    _token = null;
    return super.close();
  }
}
