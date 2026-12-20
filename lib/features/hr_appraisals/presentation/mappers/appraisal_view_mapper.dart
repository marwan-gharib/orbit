import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/features/hr_appraisals/domain/entities/appraisal_entity.dart';
import 'package:orbit/features/hr_appraisals/presentation/mappers/appraisal_labels.dart';
import 'package:orbit/features/hr_appraisals/presentation/view_models/appraisal_view_model.dart';

/// Turns a [AppraisalEntity] into the [AppraisalViewModel] shown.
abstract final class AppraisalViewMapper {
  static AppraisalViewModel map(AppraisalEntity e, Translations t) {
    final l = t.hr.appraisals;
    final common = t.hr.common;
    return AppraisalViewModel(
      id: e.id,
      employeeId: e.employeeId,
      employeeName: e.employeeName ?? common.employeeFallback(id: e.employeeId),
      reviewerName:
          e.reviewerName ??
          (e.reviewerId == null
              ? common.notProvided
              : common.employeeFallback(id: e.reviewerId!)),
      periodLabel: l.period(
        start: Formatters.crmDate(e.periodStart),
        end: Formatters.crmDate(e.periodEnd),
      ),
      ratingLabel: e.rating == null ? l.notRated : l.ratingValue(n: e.rating!),
      statusLabel: AppraisalLabels.status(e.status, t),
      statusTone: AppraisalLabels.statusTone(e.status),
      goals: _orNotProvided(e.goals, t),
      employeeFeedback: _orNotProvided(e.employeeFeedback, t),
      managerFeedback: _orNotProvided(e.managerFeedback, t),
      createdLabel: Formatters.crmDate(e.createdAt.toLocal()),
    );
  }

  static String _orNotProvided(String value, Translations t) =>
      value.trim().isEmpty ? t.hr.common.notProvided : value.trim();
}
