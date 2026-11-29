import 'package:orbit/core/constants/hr_wire_values.dart';
import 'package:orbit/features/hr_employees/domain/entities/employee_enums.dart';

/// Maps the backend's enum values to domain enums and back. Unrecognized
/// values become `unknown`; `unknown` is never sent as a filter.
abstract final class EmployeeWire {
  static EmployeeGender gender(String? raw) =>
      switch (raw?.trim().toLowerCase()) {
        HrWireValues.genderMale => EmployeeGender.male,
        HrWireValues.genderFemale => EmployeeGender.female,
        _ => EmployeeGender.unknown,
      };

  static String? genderToWire(EmployeeGender? value) => switch (value) {
    EmployeeGender.male => HrWireValues.genderMale,
    EmployeeGender.female => HrWireValues.genderFemale,
    EmployeeGender.unknown || null => null,
  };

  static EmploymentStatus employmentStatus(String? raw) =>
      switch (raw?.trim().toLowerCase()) {
        HrWireValues.employmentStatusActive => EmploymentStatus.active,
        HrWireValues.employmentStatusOnLeave => EmploymentStatus.onLeave,
        HrWireValues.employmentStatusSuspended => EmploymentStatus.suspended,
        HrWireValues.employmentStatusTerminated => EmploymentStatus.terminated,
        HrWireValues.employmentStatusProbation => EmploymentStatus.probation,
        _ => EmploymentStatus.unknown,
      };

  static String? employmentStatusToWire(EmploymentStatus? value) =>
      switch (value) {
        EmploymentStatus.active => HrWireValues.employmentStatusActive,
        EmploymentStatus.onLeave => HrWireValues.employmentStatusOnLeave,
        EmploymentStatus.suspended => HrWireValues.employmentStatusSuspended,
        EmploymentStatus.terminated => HrWireValues.employmentStatusTerminated,
        EmploymentStatus.probation => HrWireValues.employmentStatusProbation,
        EmploymentStatus.unknown || null => null,
      };

  static EmploymentType employmentType(String? raw) =>
      switch (raw?.trim().toLowerCase()) {
        HrWireValues.employmentTypeFullTime => EmploymentType.fullTime,
        HrWireValues.employmentTypePartTime => EmploymentType.partTime,
        HrWireValues.employmentTypeContract => EmploymentType.contract,
        HrWireValues.employmentTypeIntern => EmploymentType.intern,
        _ => EmploymentType.unknown,
      };

  static String? employmentTypeToWire(EmploymentType? value) => switch (value) {
    EmploymentType.fullTime => HrWireValues.employmentTypeFullTime,
    EmploymentType.partTime => HrWireValues.employmentTypePartTime,
    EmploymentType.contract => HrWireValues.employmentTypeContract,
    EmploymentType.intern => HrWireValues.employmentTypeIntern,
    EmploymentType.unknown || null => null,
  };
}
