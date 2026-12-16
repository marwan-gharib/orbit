import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/document_entity.dart';
import 'package:orbit/features/hr_employee_documents/presentation/mappers/document_labels.dart';
import 'package:orbit/features/hr_employee_documents/presentation/view_models/document_view_model.dart';

/// Turns a [DocumentEntity] into the [DocumentViewModel] shown, including how
/// close the document is to expiring.
abstract final class DocumentViewMapper {
  static DocumentViewModel map(
    DocumentEntity document,
    Translations t, {
    DateTime? now,
  }) {
    final l = t.hr.documents;
    final common = t.hr.common;
    final (expiryLabel, expiryTone) = _expiry(document.expiryDate, t, now);
    final uploader = document.uploadedByFullName;

    return DocumentViewModel(
      id: document.id,
      name: document.name,
      typeLabel: DocumentLabels.type(document.type, t),
      typeIcon: DocumentLabels.icon(document.type),
      employeeId: document.employeeId,
      employeeName: document.employeeFullName.isEmpty
          ? common.employeeFallback(id: document.employeeId)
          : document.employeeFullName,
      expiryLabel: expiryLabel,
      expiryTone: expiryTone,
      expiryDateLabel: document.expiryDate == null
          ? l.expiry.none
          : Formatters.crmDate(document.expiryDate!),
      uploadedByLabel: uploader.isEmpty
          ? common.notProvided
          : l.uploadedBy(name: uploader),
      uploadedByName: uploader.isEmpty ? common.notProvided : uploader,
      uploadedOnLabel: l.uploadedOn(
        date: Formatters.crmDate(document.uploadedAt.toLocal()),
      ),
      uploadedAtLabel: Formatters.crmDate(document.uploadedAt.toLocal()),
    );
  }

  static (String, AppStatus) _expiry(
    DateTime? expiry,
    Translations t,
    DateTime? now,
  ) {
    final l = t.hr.documents.expiry;
    if (expiry == null) return (l.none, AppStatus.neutral);
    final current = now ?? DateTime.now();
    final today = DateTime.utc(current.year, current.month, current.day);
    final days = expiry.difference(today).inDays;
    if (days < 0) return (l.expired, AppStatus.error);
    if (days <= AppConsts.hrDocumentExpirySoonDays) {
      return (l.expiresSoon(n: days), AppStatus.warning);
    }
    return (l.valid(date: Formatters.crmDate(expiry)), AppStatus.success);
  }
}
