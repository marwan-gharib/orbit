import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/entities/recruitment_job_entity.dart';
import 'package:orbit/features/hr_recruitment_jobs/presentation/mappers/recruitment_job_labels.dart';
import 'package:orbit/features/hr_recruitment_jobs/presentation/view_models/recruitment_job_view_model.dart';

/// Turns a [RecruitmentJobEntity] into the [RecruitmentJobViewModel] shown.
abstract final class RecruitmentJobViewMapper {
  static RecruitmentJobViewModel map(RecruitmentJobEntity e, Translations t) {
    final l = t.hr.recruitmentJobs;
    final common = t.hr.common;
    return RecruitmentJobViewModel(
      id: e.id,
      title: e.title,
      department: _orNotProvided(e.departmentName, t),
      position: _orNotProvided(e.positionTitle, t),
      openingsLabel: l.openingsCount(n: e.openings),
      recruiter: _orNotProvided(e.recruiterFullName, t),
      statusLabel: RecruitmentJobLabels.status(e.status, t),
      statusTone: RecruitmentJobLabels.statusTone(e.status),
      openedLabel: e.openedAt == null
          ? common.dash
          : Formatters.crmDate(e.openedAt!),
      closedLabel: e.closedAt == null
          ? common.dash
          : Formatters.crmDate(e.closedAt!),
      applicantsLabel: l.applicantsCount(n: e.applicantsCount),
      description: _orNotProvided(e.description, t),
      createdLabel: Formatters.crmDate(e.createdAt.toLocal()),
    );
  }

  static String _orNotProvided(String value, Translations t) =>
      value.trim().isEmpty ? t.hr.common.notProvided : value.trim();
}
