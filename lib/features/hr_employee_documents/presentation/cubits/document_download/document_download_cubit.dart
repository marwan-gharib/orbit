import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/core/utils/download_cancel_token.dart';
import 'package:orbit/core/services/file_opener_service.dart';
import 'package:orbit/features/hr_employee_documents/domain/params/download_document_params.dart';
import 'package:orbit/features/hr_employee_documents/domain/usecases/download_document_usecase.dart';
import 'package:orbit/features/hr_employee_documents/domain/usecases/open_downloaded_document_usecase.dart';
import 'package:orbit/features/hr_employee_documents/domain/usecases/share_downloaded_document_usecase.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_download_state.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_file_problem.dart';

/// Downloads one document at a time and reports progress. A second request
/// while one is running is ignored; [cancel] stops the running one and
/// returns to the initial state.
class DocumentDownloadCubit extends Cubit<DocumentDownloadState> {
  DocumentDownloadCubit(
    this._downloadDocument,
    this._openDocument,
    this._shareDocument,
  ) : super(const DocumentDownloadInitial());

  final DownloadDocumentUseCase _downloadDocument;
  final OpenDownloadedDocumentUseCase _openDocument;
  final ShareDownloadedDocumentUseCase _shareDocument;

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

  /// Opens the downloaded file with another app; a failure is reported in the
  /// success state's `problem`.
  Future<void> openFile() async {
    final current = state;
    if (current is! DocumentDownloadSuccess) return;
    final outcome = await _openDocument(current.file);
    if (isClosed) return;
    final problem = switch (outcome) {
      FileOpenOutcome.opened => null,
      FileOpenOutcome.noAppToOpen => DocumentFileProblem.noAppToOpen,
      FileOpenOutcome.fileNotFound => DocumentFileProblem.fileNotFound,
      FileOpenOutcome.permissionDenied => DocumentFileProblem.permissionDenied,
      FileOpenOutcome.failed => DocumentFileProblem.openFailed,
    };
    emit(
      DocumentDownloadSuccess(
        current.file,
        problem: problem,
        attempt: current.attempt + 1,
      ),
    );
  }

  /// Offers the downloaded file to the share sheet; a failure is reported in
  /// the success state's `problem`.
  Future<void> shareFile() async {
    final current = state;
    if (current is! DocumentDownloadSuccess) return;
    final shown = await _shareDocument(current.file);
    if (isClosed) return;
    emit(
      DocumentDownloadSuccess(
        current.file,
        problem: shown ? null : DocumentFileProblem.shareUnavailable,
        attempt: current.attempt + 1,
      ),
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
