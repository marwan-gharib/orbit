import 'package:equatable/equatable.dart';

/// Active filters of the departments list; an unset field means "no
/// filter on it".
final class DepartmentsFilter extends Equatable {
  const DepartmentsFilter({
    this.departmentId,
    this.name,
    this.parentId,
    this.managerId,
    this.isActive,
  });

  final int? departmentId;
  final String? name;
  final int? parentId;
  final int? managerId;
  final bool? isActive;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  DepartmentsFilter copyWith({
    int? Function()? departmentId,
    String? Function()? name,
    int? Function()? parentId,
    int? Function()? managerId,
    bool? Function()? isActive,
  }) => DepartmentsFilter(
    departmentId: departmentId != null ? departmentId() : this.departmentId,
    name: name != null ? name() : this.name,
    parentId: parentId != null ? parentId() : this.parentId,
    managerId: managerId != null ? managerId() : this.managerId,
    isActive: isActive != null ? isActive() : this.isActive,
  );

  @override
  List<Object?> get props => [
    departmentId,
    name,
    parentId,
    managerId,
    isActive,
  ];
}
