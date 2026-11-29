import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_employees/domain/entities/employee_enums.dart';

/// Active filters of the employees list; an unset field means "no
/// filter on it".
final class EmployeesFilter extends Equatable {
  const EmployeesFilter({
    this.employeeId,
    this.firstName,
    this.lastName,
    this.roleId,
    this.employeeCode,
    this.workEmail,
    this.phone,
    this.nationalId,
    this.gender,
    this.employmentStatus,
    this.employmentType,
    this.hireDate,
    this.departmentId,
    this.managerId,
    this.positionId,
    this.scheduleId,
    this.branchId,
  });

  final int? employeeId;
  final String? firstName;
  final String? lastName;
  final int? roleId;
  final String? employeeCode;
  final String? workEmail;
  final String? phone;
  final String? nationalId;
  final EmployeeGender? gender;
  final EmploymentStatus? employmentStatus;
  final EmploymentType? employmentType;
  final DateTime? hireDate;
  final int? departmentId;
  final int? managerId;
  final int? positionId;
  final int? scheduleId;
  final int? branchId;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  EmployeesFilter copyWith({
    int? Function()? employeeId,
    String? Function()? firstName,
    String? Function()? lastName,
    int? Function()? roleId,
    String? Function()? employeeCode,
    String? Function()? workEmail,
    String? Function()? phone,
    String? Function()? nationalId,
    EmployeeGender? Function()? gender,
    EmploymentStatus? Function()? employmentStatus,
    EmploymentType? Function()? employmentType,
    DateTime? Function()? hireDate,
    int? Function()? departmentId,
    int? Function()? managerId,
    int? Function()? positionId,
    int? Function()? scheduleId,
    int? Function()? branchId,
  }) => EmployeesFilter(
    employeeId: employeeId != null ? employeeId() : this.employeeId,
    firstName: firstName != null ? firstName() : this.firstName,
    lastName: lastName != null ? lastName() : this.lastName,
    roleId: roleId != null ? roleId() : this.roleId,
    employeeCode: employeeCode != null ? employeeCode() : this.employeeCode,
    workEmail: workEmail != null ? workEmail() : this.workEmail,
    phone: phone != null ? phone() : this.phone,
    nationalId: nationalId != null ? nationalId() : this.nationalId,
    gender: gender != null ? gender() : this.gender,
    employmentStatus: employmentStatus != null
        ? employmentStatus()
        : this.employmentStatus,
    employmentType: employmentType != null
        ? employmentType()
        : this.employmentType,
    hireDate: hireDate != null ? hireDate() : this.hireDate,
    departmentId: departmentId != null ? departmentId() : this.departmentId,
    managerId: managerId != null ? managerId() : this.managerId,
    positionId: positionId != null ? positionId() : this.positionId,
    scheduleId: scheduleId != null ? scheduleId() : this.scheduleId,
    branchId: branchId != null ? branchId() : this.branchId,
  );

  @override
  List<Object?> get props => [
    employeeId,
    firstName,
    lastName,
    roleId,
    employeeCode,
    workEmail,
    phone,
    nationalId,
    gender,
    employmentStatus,
    employmentType,
    hireDate,
    departmentId,
    managerId,
    positionId,
    scheduleId,
    branchId,
  ];
}
