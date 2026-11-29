import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/features/hr_employee_documents/domain/usecases/get_document_usecase.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_details/document_details_state.dart';

class DocumentDetailsCubit extends Cubit<DocumentDetailsState> {
  DocumentDetailsCubit(this._getDocument)
    : super(const DocumentDetailsLoading());

  final GetDocumentUseCase _getDocument;

  Future<void> load(int documentId) async {
    emit(const DocumentDetailsLoading());
    final result = await _getDocument(documentId);
    if (isClosed) return;
    result.fold(
      (failure) => emit(DocumentDetailsError(failure)),
      (document) => emit(DocumentDetailsSuccess(document)),
    );
  }
}
