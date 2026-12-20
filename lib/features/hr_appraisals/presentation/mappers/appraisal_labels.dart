import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_appraisals/domain/entities/appraisal_enums.dart';

/// Localized text and badge tone of the appraisals enums.
abstract final class AppraisalLabels {
  static String status(AppraisalStatus value, Translations t) {
    final l = t.hr.appraisals.status;
    return switch (value) {
      AppraisalStatus.draft => l.draft,
      AppraisalStatus.inProgress => l.inProgress,
      AppraisalStatus.done => l.done,
      AppraisalStatus.cancelled => l.cancelled,
      AppraisalStatus.unknown => l.unknown,
    };
  }

  static AppStatus statusTone(AppraisalStatus value) => switch (value) {
    AppraisalStatus.draft => AppStatus.info,
    AppraisalStatus.inProgress => AppStatus.warning,
    AppraisalStatus.done => AppStatus.success,
    AppraisalStatus.cancelled => AppStatus.error,
    AppraisalStatus.unknown => AppStatus.neutral,
  };
}
