import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_employees/domain/entities/employee_enums.dart';

/// Localized text and badge tone of the employee enums.
abstract final class EmployeeLabels {
  static String gender(EmployeeGender gender, Translations t) {
    final l = t.hr.employees.gender;
    return switch (gender) {
      EmployeeGender.male => l.male,
      EmployeeGender.female => l.female,
      EmployeeGender.unknown => l.unknown,
    };
  }

  static String status(EmploymentStatus status, Translations t) {
    final l = t.hr.employees.status;
    return switch (status) {
      EmploymentStatus.active => l.active,
      EmploymentStatus.onLeave => l.onLeave,
      EmploymentStatus.suspended => l.suspended,
      EmploymentStatus.terminated => l.terminated,
      EmploymentStatus.probation => l.probation,
      EmploymentStatus.unknown => l.unknown,
    };
  }

  static AppStatus statusTone(EmploymentStatus status) => switch (status) {
    EmploymentStatus.active => AppStatus.success,
    EmploymentStatus.onLeave => AppStatus.info,
    EmploymentStatus.probation => AppStatus.warning,
    EmploymentStatus.suspended => AppStatus.warning,
    EmploymentStatus.terminated => AppStatus.error,
    EmploymentStatus.unknown => AppStatus.neutral,
  };

  static String type(EmploymentType type, Translations t) {
    final l = t.hr.employees.type;
    return switch (type) {
      EmploymentType.fullTime => l.fullTime,
      EmploymentType.partTime => l.partTime,
      EmploymentType.contract => l.contract,
      EmploymentType.intern => l.intern,
      EmploymentType.unknown => l.unknown,
    };
  }
}
