import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_bloc.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/document_entity.dart';
import 'package:orbit/features/hr_employee_documents/domain/params/documents_filter.dart';
import 'package:orbit/features/hr_employee_documents/domain/params/get_documents_params.dart';
import 'package:orbit/features/hr_employee_documents/domain/usecases/get_documents_usecase.dart';

/// Paginated documents list with search-as-you-type, so it is a
/// Bloc (STATE-1: the search is debounced). Paging, filtering, search and
/// refresh live in the base class.
final class DocumentListBloc
    extends PagedListBloc<DocumentEntity, DocumentsFilter> {
  DocumentListBloc(this._getDocuments)
    : super(
        initialFilter: const DocumentsFilter(),
        pageSize: AppConsts.hrListPageSize,
        searchDebounce: AppConsts.hrSearchDebounce,
      );

  final GetDocumentsUseCase _getDocuments;

  @override
  Future<ApiResult<PagedResult<DocumentEntity>>> fetchPage({
    required DocumentsFilter filter,
    required int page,
    required int pageSize,
  }) => _getDocuments(
    GetDocumentsParams(filter: filter, page: page, pageSize: pageSize),
  );

  @override
  DocumentsFilter withSearch(DocumentsFilter filter, String query) =>
      filter.withSearch(query);
}
