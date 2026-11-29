import 'package:orbit/features/hr_employee_documents/domain/params/documents_filter.dart';

/// One page request for the Documents list: the active filter plus the page.
final class GetDocumentsParams {
  const GetDocumentsParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final DocumentsFilter filter;
  final int page;
  final int pageSize;
}
