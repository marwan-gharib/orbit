import 'package:equatable/equatable.dart';

/// A job position of a department.
final class JobPositionEntity extends Equatable {
  const JobPositionEntity({
    required this.id,
    required this.title,
    this.departmentId,
    required this.description,
    required this.expectedEmployeeCount,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String title;
  final int? departmentId;
  final String description;
  final int expectedEmployeeCount;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
    id,
    title,
    departmentId,
    description,
    expectedEmployeeCount,
    isActive,
    createdAt,
    updatedAt,
  ];
}
