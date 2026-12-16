import 'package:equatable/equatable.dart';

/// Active filters of the job positions list; an unset field means "no
/// filter on it".
final class JobPositionsFilter extends Equatable {
  const JobPositionsFilter({
    this.positionId,
    this.title,
    this.departmentId,
    this.expectedEmployeeCount,
    this.isActive,
  });

  final int? positionId;
  final String? title;
  final int? departmentId;
  final int? expectedEmployeeCount;
  final bool? isActive;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  JobPositionsFilter copyWith({
    int? Function()? positionId,
    String? Function()? title,
    int? Function()? departmentId,
    int? Function()? expectedEmployeeCount,
    bool? Function()? isActive,
  }) => JobPositionsFilter(
    positionId: positionId != null ? positionId() : this.positionId,
    title: title != null ? title() : this.title,
    departmentId: departmentId != null ? departmentId() : this.departmentId,
    expectedEmployeeCount: expectedEmployeeCount != null
        ? expectedEmployeeCount()
        : this.expectedEmployeeCount,
    isActive: isActive != null ? isActive() : this.isActive,
  );

  @override
  List<Object?> get props => [
    positionId,
    title,
    departmentId,
    expectedEmployeeCount,
    isActive,
  ];
}
