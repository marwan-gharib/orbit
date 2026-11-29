import 'package:orbit/core/constants/hr_wire_values.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/document_type.dart';

/// Maps the backend's enum values to domain enums and back. Unrecognized
/// values become `unknown`; `unknown` is never sent as a filter.
abstract final class DocumentWire {
  static DocumentType type(String? raw) => switch (raw?.trim().toLowerCase()) {
    HrWireValues.documentTypeNationalId => DocumentType.nationalId,
    HrWireValues.documentTypePassport => DocumentType.passport,
    HrWireValues.documentTypeContract => DocumentType.contract,
    HrWireValues.documentTypeCv => DocumentType.cv,
    HrWireValues.documentTypeCertificate => DocumentType.certificate,
    HrWireValues.documentTypeOther => DocumentType.other,
    _ => DocumentType.unknown,
  };

  static String? typeToWire(DocumentType? value) => switch (value) {
    DocumentType.nationalId => HrWireValues.documentTypeNationalId,
    DocumentType.passport => HrWireValues.documentTypePassport,
    DocumentType.contract => HrWireValues.documentTypeContract,
    DocumentType.cv => HrWireValues.documentTypeCv,
    DocumentType.certificate => HrWireValues.documentTypeCertificate,
    DocumentType.other => HrWireValues.documentTypeOther,
    DocumentType.unknown || null => null,
  };
}
