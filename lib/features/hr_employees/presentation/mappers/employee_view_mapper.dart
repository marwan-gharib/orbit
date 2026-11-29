import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/features/hr_employees/domain/entities/employee_entity.dart';
import 'package:orbit/features/hr_employees/presentation/mappers/employee_labels.dart';
import 'package:orbit/features/hr_employees/presentation/view_models/employee_view_model.dart';

/// Turns an [EmployeeEntity] into the [EmployeeViewModel] the screens show
/// (ARCH-3: widgets never read entities).
abstract final class EmployeeViewMapper {
  static const String _maskCharacter = '•';
  static const int _visibleIdTail = 2;

  static EmployeeViewModel map(EmployeeEntity employee, Translations t) {
    final nationalId = _blankToNull(employee.nationalId);
    return EmployeeViewModel(
      id: employee.id,
      fullName: employee.fullName.isEmpty
          ? t.hr.common.unknown
          : employee.fullName,
      roleName: _blankToNull(employee.roleName),
      employeeCode: _blankToNull(employee.employeeCode),
      workEmail: _blankToNull(employee.workEmail),
      phone: _blankToNull(employee.phone),
      nationalId: nationalId,
      maskedNationalId: nationalId == null ? null : _mask(nationalId),
      statusLabel: EmployeeLabels.status(employee.employmentStatus, t),
      statusTone: EmployeeLabels.statusTone(employee.employmentStatus),
      typeLabel: EmployeeLabels.type(employee.employmentType, t),
      genderLabel: EmployeeLabels.gender(employee.gender, t),
      hireDateLabel: employee.hireDate == null
          ? null
          : Formatters.crmDate(employee.hireDate!),
    );
  }

  static String? _blankToNull(String value) {
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  static String _mask(String value) {
    if (value.length <= _visibleIdTail) return _maskCharacter * value.length;
    final hidden = _maskCharacter * (value.length - _visibleIdTail);
    return '$hidden${value.substring(value.length - _visibleIdTail)}';
  }
}
