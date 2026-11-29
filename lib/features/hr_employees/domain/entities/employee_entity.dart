import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_employees/domain/entities/employee_enums.dart';

/// A person in the employee directory. [phone] and [nationalId] are
/// sensitive personal data. The role is exposed by name only: the backend
/// sends no role id.
final class EmployeeEntity extends Equatable {
  const EmployeeEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.roleName,
    required this.employeeCode,
    required this.workEmail,
    required this.phone,
    required this.nationalId,
    required this.gender,
    required this.employmentStatus,
    required this.employmentType,
    this.hireDate,
    this.departmentId,
    this.managerId,
    this.positionId,
    this.scheduleId,
    this.branchId,
  });

  final int id;
  final String firstName;
  final String lastName;
  final String roleName;
  final String employeeCode;
  final String workEmail;
  final String phone;
  final String nationalId;
  final EmployeeGender gender;
  final EmploymentStatus employmentStatus;
  final EmploymentType employmentType;
  final DateTime? hireDate;
  final int? departmentId;
  final int? managerId;
  final int? positionId;
  final int? scheduleId;
  final int? branchId;

  String get fullName => '$firstName $lastName'.trim();

  @override
  List<Object?> get props => [
    id,
    firstName,
    lastName,
    roleName,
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
