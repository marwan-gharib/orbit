import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_applicants/domain/entities/applicant_enums.dart';

/// Localized text and badge tone of the applicants enums.
abstract final class ApplicantLabels {
  static String stage(ApplicantStage value, Translations t) {
    final l = t.hr.applicants.stage;
    return switch (value) {
      ApplicantStage.newApplicant => l.newApplicant,
      ApplicantStage.screening => l.screening,
      ApplicantStage.interview => l.interview,
      ApplicantStage.offer => l.offer,
      ApplicantStage.hired => l.hired,
      ApplicantStage.refused => l.refused,
      ApplicantStage.unknown => l.unknown,
    };
  }

  static AppStatus stageTone(ApplicantStage value) => switch (value) {
    ApplicantStage.newApplicant => AppStatus.info,
    ApplicantStage.screening => AppStatus.info,
    ApplicantStage.interview => AppStatus.warning,
    ApplicantStage.offer => AppStatus.warning,
    ApplicantStage.hired => AppStatus.success,
    ApplicantStage.refused => AppStatus.error,
    ApplicantStage.unknown => AppStatus.neutral,
  };
}
