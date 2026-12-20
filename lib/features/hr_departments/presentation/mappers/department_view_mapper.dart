import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_departments/domain/entities/department_entity.dart';
import 'package:orbit/features/hr_departments/presentation/view_models/department_view_model.dart';

/// Turns a [DepartmentEntity] into the [DepartmentViewModel] shown.
abstract final class DepartmentViewMapper {
  static DepartmentViewModel map(DepartmentEntity e, Translations t) {
    final l = t.hr.departments;
    return DepartmentViewModel(
      id: e.id,
      name: e.name,
      description: _orNotProvided(e.description, t),
      managerName: _orNotProvided(e.managerName ?? '', t),
      isActive: e.isActive,
      statusLabel: e.isActive ? l.status.active : l.status.inactive,
      statusTone: e.isActive ? AppStatus.success : AppStatus.neutral,
      createdLabel: Formatters.crmDate(e.createdAt.toLocal()),
      updatedLabel: Formatters.crmDate(e.updatedAt.toLocal()),
    );
  }

  static String _orNotProvided(String value, Translations t) =>
      value.trim().isEmpty ? t.hr.common.notProvided : value.trim();
}
