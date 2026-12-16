import 'package:flutter/material.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/document_type.dart';

/// Localized text and icon of [DocumentType].
abstract final class DocumentLabels {
  static String type(DocumentType type, Translations t) {
    final l = t.hr.documents.type;
    return switch (type) {
      DocumentType.nationalId => l.nationalId,
      DocumentType.passport => l.passport,
      DocumentType.contract => l.contract,
      DocumentType.cv => l.cv,
      DocumentType.certificate => l.certificate,
      DocumentType.other => l.other,
      DocumentType.unknown => l.unknown,
    };
  }

  static IconData icon(DocumentType type) => switch (type) {
    DocumentType.nationalId => Icons.badge_outlined,
    DocumentType.passport => Icons.public_rounded,
    DocumentType.contract => Icons.description_outlined,
    DocumentType.cv => Icons.assignment_ind_outlined,
    DocumentType.certificate => Icons.workspace_premium_outlined,
    DocumentType.other => Icons.insert_drive_file_outlined,
    DocumentType.unknown => Icons.insert_drive_file_outlined,
  };
}
