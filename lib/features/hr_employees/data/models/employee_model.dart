import 'package:orbit/features/hr_employees/domain/entities/employee_entity.dart';
import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_employees/domain/entities/employee_enums.dart';
import 'package:orbit/features/hr_employees/data/models/employee_wire.dart';

/// Wire shape of one Employee (read-only endpoint, so no `toJson`).
final class EmployeeModel {
  const EmployeeModel({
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

  factory EmployeeModel.fromJson(Map<String, dynamic> json) => EmployeeModel(
    id: JsonReader.requiredInt(json, ApiKeys.employeeIdKey),
    firstName: JsonReader.requiredString(json, ApiKeys.firstNameKey),
    lastName: JsonReader.requiredString(json, ApiKeys.lastNameKey),
    roleName: JsonReader.stringOrEmpty(json, HrApiKeys.roleNameNestedKey),
    employeeCode: JsonReader.stringOrEmpty(json, ApiKeys.employeeCodeKey),
    workEmail: JsonReader.stringOrEmpty(json, ApiKeys.workEmailKey),
    phone: JsonReader.stringOrEmpty(json, ApiKeys.phoneKey),
    nationalId: JsonReader.stringOrEmpty(json, HrApiKeys.nationalIdKey),
    gender: EmployeeWire.gender(
      JsonReader.optionalString(json, HrApiKeys.genderKey),
    ),
    employmentStatus: EmployeeWire.employmentStatus(
      JsonReader.optionalString(json, HrApiKeys.employmentStatusKey),
    ),
    employmentType: EmployeeWire.employmentType(
      JsonReader.optionalString(json, HrApiKeys.employmentTypeKey),
    ),
    hireDate: JsonReader.optionalDate(json, HrApiKeys.hireDateKey),
    departmentId: JsonReader.optionalInt(json, HrApiKeys.departmentIdKey),
    managerId: JsonReader.optionalInt(json, HrApiKeys.managerIdKey),
    positionId: JsonReader.optionalInt(json, HrApiKeys.positionIdKey),
    scheduleId: JsonReader.optionalInt(json, HrApiKeys.scheduleIdKey),
    branchId: JsonReader.optionalInt(json, HrApiKeys.branchIdKey),
  );

  EmployeeEntity toEntity() => EmployeeEntity(
    id: id,
    firstName: firstName,
    lastName: lastName,
    roleName: roleName,
    employeeCode: employeeCode,
    workEmail: workEmail,
    phone: phone,
    nationalId: nationalId,
    gender: gender,
    employmentStatus: employmentStatus,
    employmentType: employmentType,
    hireDate: hireDate,
    departmentId: departmentId,
    managerId: managerId,
    positionId: positionId,
    scheduleId: scheduleId,
    branchId: branchId,
  );
}
