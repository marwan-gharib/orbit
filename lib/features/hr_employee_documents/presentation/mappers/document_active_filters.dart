import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/features/hr_employee_documents/domain/params/documents_filter.dart';
import 'package:orbit/features/hr_employee_documents/presentation/mappers/document_labels.dart';

/// The removable chips that describe a [DocumentsFilter] (the search text
/// lives in the search box, so it is not a chip).
abstract final class DocumentActiveFilters {
  static const String _employeeId = 'employee';
  static const String _typeId = 'type';
  static const String _expiryFromId = 'expiryFrom';
  static const String _expiryToId = 'expiryTo';

  /// How many filters of the filter sheet are on.
  static int sheetCount(DocumentsFilter filter) => [
    filter.documentType,
    filter.expiryDateFrom,
    filter.expiryDateTo,
  ].where((value) => value != null).length;

  static List<ActiveFilter> of(
    DocumentsFilter filter,
    Translations t,
    String? employeeName,
    void Function(DocumentsFilter filter) onChanged,
  ) {
    final l = t.hr.documents.chips;
    return [
      if (filter.employeeId != null)
        ActiveFilter(
          id: _employeeId,
          label: t.hr.common.employeeChip(
            name:
                employeeName ??
                t.hr.common.employeeFallback(id: filter.employeeId!),
          ),
          onRemoved: () => onChanged(filter.copyWith(employeeId: () => null)),
        ),
      if (filter.documentType != null)
        ActiveFilter(
          id: _typeId,
          label: l.type(value: DocumentLabels.type(filter.documentType!, t)),
          onRemoved: () => onChanged(filter.copyWith(documentType: () => null)),
        ),
      if (filter.expiryDateFrom != null)
        ActiveFilter(
          id: _expiryFromId,
          label: l.expiryFrom(date: Formatters.crmDate(filter.expiryDateFrom!)),
          onRemoved: () =>
              onChanged(filter.copyWith(expiryDateFrom: () => null)),
        ),
      if (filter.expiryDateTo != null)
        ActiveFilter(
          id: _expiryToId,
          label: l.expiryTo(date: Formatters.crmDate(filter.expiryDateTo!)),
          onRemoved: () => onChanged(filter.copyWith(expiryDateTo: () => null)),
        ),
    ];
  }
}
