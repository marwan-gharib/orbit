import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/document_type.dart';

/// Metadata of one employee document. The file itself is fetched by [id]
/// through the download use case.
final class DocumentEntity extends Equatable {
  const DocumentEntity({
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

  String get employeeFullName => '$employeeFirstName $employeeLastName'.trim();

  String get uploadedByFullName =>
      '$uploadedByFirstName $uploadedByLastName'.trim();

  @override
  List<Object?> get props => [
    id,
    employeeId,
    employeeFirstName,
    employeeLastName,
    type,
    name,
    expiryDate,
    uploadedById,
    uploadedByFirstName,
    uploadedByLastName,
    uploadedAt,
  ];
}
