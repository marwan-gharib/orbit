import 'package:equatable/equatable.dart';

/// A department. [managerName] is filled in by the use case when it can be
/// resolved.
final class DepartmentEntity extends Equatable {
  const DepartmentEntity({
    required this.id,
    required this.name,
    required this.description,
    this.parentId,
    this.managerId,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    this.managerName,
  });

  final int id;
  final String name;
  final String description;
  final int? parentId;
  final int? managerId;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? managerName;

  DepartmentEntity copyWith({String? managerName}) => DepartmentEntity(
    id: id,
    name: name,
    description: description,
    parentId: parentId,
    managerId: managerId,
    isActive: isActive,
    createdAt: createdAt,
    updatedAt: updatedAt,
    managerName: managerName ?? this.managerName,
  );

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    parentId,
    managerId,
    isActive,
    createdAt,
    updatedAt,
    managerName,
  ];
}
