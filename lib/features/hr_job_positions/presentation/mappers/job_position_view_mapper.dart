import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_job_positions/domain/entities/job_position_entity.dart';
import 'package:orbit/features/hr_job_positions/presentation/view_models/job_position_view_model.dart';

/// Turns a [JobPositionEntity] into the [JobPositionViewModel] shown.
abstract final class JobPositionViewMapper {
  static JobPositionViewModel map(JobPositionEntity e, Translations t) {
    final l = t.hr.jobPositions;
    return JobPositionViewModel(
      id: e.id,
      title: e.title,
      description: _orNotProvided(e.description, t),
      expectedLabel: l.expectedCount(n: e.expectedEmployeeCount),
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
