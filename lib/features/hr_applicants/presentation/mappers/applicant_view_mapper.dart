import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/features/hr_applicants/domain/entities/applicant_entity.dart';
import 'package:orbit/features/hr_applicants/presentation/mappers/applicant_labels.dart';
import 'package:orbit/features/hr_applicants/presentation/view_models/applicant_view_model.dart';

/// Turns a [ApplicantEntity] into the [ApplicantViewModel] shown.
abstract final class ApplicantViewMapper {
  static ApplicantViewModel map(ApplicantEntity e, Translations t) {
    final l = t.hr.applicants;
    final common = t.hr.common;
    return ApplicantViewModel(
      id: e.id,
      fullName: e.fullName.isEmpty ? common.notProvided : e.fullName,
      jobTitle: _orNotProvided(e.jobTitle, t),
      email: _orNotProvided(e.email, t),
      phone: _orNotProvided(e.phone, t),
      stageLabel: ApplicantLabels.stage(e.stage, t),
      stageTone: ApplicantLabels.stageTone(e.stage),
      interviewLabel: e.interviewDate == null
          ? l.noInterview
          : l.interviewOn(date: Formatters.crmDate(e.interviewDate!.toLocal())),
      hiredLabel: e.hiredEmployeeId == null
          ? common.dash
          : (e.hiredEmployeeCode ?? '#${e.hiredEmployeeId}'),
      notes: _orNotProvided(e.notes, t),
      createdLabel: Formatters.crmDate(e.createdAt.toLocal()),
      hasCv: e.hasCv,
    );
  }

  static String _orNotProvided(String value, Translations t) =>
      value.trim().isEmpty ? t.hr.common.notProvided : value.trim();
}
