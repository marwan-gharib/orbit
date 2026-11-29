import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/document_type.dart';

/// Active filters of the documents list; an unset field means "no
/// filter on it".
final class DocumentsFilter extends Equatable {
  const DocumentsFilter({
    this.search,
    this.employeeId,
    this.documentType,
    this.uploadedById,
    this.expiryDateFrom,
    this.expiryDateTo,
  });

  final String? search;
  final int? employeeId;
  final DocumentType? documentType;
  final int? uploadedById;
  final DateTime? expiryDateFrom;
  final DateTime? expiryDateTo;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  DocumentsFilter copyWith({
    String? Function()? search,
    int? Function()? employeeId,
    DocumentType? Function()? documentType,
    int? Function()? uploadedById,
    DateTime? Function()? expiryDateFrom,
    DateTime? Function()? expiryDateTo,
  }) => DocumentsFilter(
    search: search != null ? search() : this.search,
    employeeId: employeeId != null ? employeeId() : this.employeeId,
    documentType: documentType != null ? documentType() : this.documentType,
    uploadedById: uploadedById != null ? uploadedById() : this.uploadedById,
    expiryDateFrom: expiryDateFrom != null
        ? expiryDateFrom()
        : this.expiryDateFrom,
    expiryDateTo: expiryDateTo != null ? expiryDateTo() : this.expiryDateTo,
  );

  /// The same filter with [query] as its search text (blank clears it).
  DocumentsFilter withSearch(String query) {
    final trimmed = query.trim();
    return DocumentsFilter(
      search: trimmed.isEmpty ? null : trimmed,
      employeeId: employeeId,
      documentType: documentType,
      uploadedById: uploadedById,
      expiryDateFrom: expiryDateFrom,
      expiryDateTo: expiryDateTo,
    );
  }

  @override
  List<Object?> get props => [
    search,
    employeeId,
    documentType,
    uploadedById,
    expiryDateFrom,
    expiryDateTo,
  ];
}
