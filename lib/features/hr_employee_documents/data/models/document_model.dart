import 'package:orbit/features/hr_employee_documents/domain/entities/document_entity.dart';
import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/document_type.dart';
import 'package:orbit/features/hr_employee_documents/data/models/document_wire.dart';

/// Wire shape of one Document (read-only endpoint, so no `toJson`).
final class DocumentModel {
  const DocumentModel({
    required this.id,
    required this.employeeId,
    required this.employeeFirstName,
    required this.employeeLastName,
    required this.type,
    required this.name,
    this.expiryDate,
    this.uploadedById,
    required this.uploadedByFirstName,
    required this.uploadedByLastName,
    required this.uploadedAt,
  });

  final int id;
  final int employeeId;
  final String employeeFirstName;
  final String employeeLastName;
  final DocumentType type;
  final String name;
  final DateTime? expiryDate;
  final int? uploadedById;
  final String uploadedByFirstName;
  final String uploadedByLastName;
  final DateTime uploadedAt;

  factory DocumentModel.fromJson(Map<String, dynamic> json) => DocumentModel(
    id: JsonReader.requiredInt(json, HrApiKeys.documentIdKey),
    employeeId: JsonReader.requiredInt(json, ApiKeys.employeeIdKey),
    employeeFirstName: JsonReader.stringOrEmpty(
      json,
      HrApiKeys.employeeFirstNameKey,
    ),
    employeeLastName: JsonReader.stringOrEmpty(
      json,
      HrApiKeys.employeeLastNameKey,
    ),
    type: DocumentWire.type(
      JsonReader.optionalString(json, HrApiKeys.documentTypeKey),
    ),
    name: JsonReader.requiredString(json, HrApiKeys.documentNameKey),
    expiryDate: JsonReader.optionalDate(json, HrApiKeys.expiryDateKey),
    uploadedById: JsonReader.optionalInt(json, HrApiKeys.uploadedByIdKey),
    uploadedByFirstName: JsonReader.stringOrEmpty(
      json,
      HrApiKeys.uploadedByFirstNameKey,
    ),
    uploadedByLastName: JsonReader.stringOrEmpty(
      json,
      HrApiKeys.uploadedByLastNameKey,
    ),
    uploadedAt: JsonReader.requiredInstant(json, HrApiKeys.uploadedAtKey),
  );

  DocumentEntity toEntity() => DocumentEntity(
    id: id,
    employeeId: employeeId,
    employeeFirstName: employeeFirstName,
    employeeLastName: employeeLastName,
    type: type,
    name: name,
    expiryDate: expiryDate,
    uploadedById: uploadedById,
    uploadedByFirstName: uploadedByFirstName,
    uploadedByLastName: uploadedByLastName,
    uploadedAt: uploadedAt,
  );
}
