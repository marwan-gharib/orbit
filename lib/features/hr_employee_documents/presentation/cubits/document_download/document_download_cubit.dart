import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/core/utils/download_cancel_token.dart';
import 'package:orbit/features/hr_employee_documents/domain/params/download_document_params.dart';
import 'package:orbit/features/hr_employee_documents/domain/usecases/download_document_usecase.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_download_state.dart';

/// Downloads one document at a time and reports progress. A second request
/// while one is running is ignored; [cancel] stops the running one and
/// returns to the initial state.
class DocumentDownloadCubit extends Cubit<DocumentDownloadState> {
  DocumentDownloadCubit(this._downloadDocument)
    : super(const DocumentDownloadInitial());

  final DownloadDocumentUseCase _downloadDocument;

  DownloadCancelToken? _token;
  int _lastReportedStep = -1;

  /// [documentName] is the file name used when the server sends none.
  Future<void> download({required int documentId, String? documentName}) async {
    if (state is DocumentDownloadLoading) return;
    final token = DownloadCancelToken();
    _token = token;
    _lastReportedStep = -1;
    emit(DocumentDownloadLoading(documentId: documentId));

    final result = await _downloadDocument(
      DownloadDocumentParams(
        documentId: documentId,
        documentName: documentName,
        cancelToken: token,
        onProgress: (received, total) =>
            _onProgress(token, documentId, received, total),
      ),
    );
    // A newer download (or cancel) took over: this result is stale.
    if (isClosed || !identical(_token, token)) return;
    _token = null;
    result.fold(
      (failure) => emit(
        failure is CancelledFailure
            ? const DocumentDownloadInitial()
            : DocumentDownloadError(documentId: documentId, failure: failure),
      ),
      (file) => emit(DocumentDownloadSuccess(file)),
    );
  }

  /// Stops the running download, if any.
  void cancel() {
    final token = _token;
    if (token == null) return;
    _token = null;
    token.cancel();
    emit(const DocumentDownloadInitial());
  }

  /// Back to the initial state after a success or an error was shown.
  void reset() {
    if (state is! DocumentDownloadLoading) {
      emit(const DocumentDownloadInitial());
    }
  }

  /// Emits when the percentage moves (or every few bytes when the total is
  /// unknown), not on every network chunk.
  void _onProgress(
    DownloadCancelToken token,
    int documentId,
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
      DocumentDownloadLoading(
        documentId: documentId,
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
