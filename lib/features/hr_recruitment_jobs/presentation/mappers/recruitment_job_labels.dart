import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/entities/recruitment_job_enums.dart';

/// Localized text and badge tone of the recruitment jobs enums.
abstract final class RecruitmentJobLabels {
  static String status(RecruitmentJobStatus value, Translations t) {
    final l = t.hr.recruitmentJobs.status;
    return switch (value) {
      RecruitmentJobStatus.draft => l.draft,
      RecruitmentJobStatus.open => l.open,
      RecruitmentJobStatus.closed => l.closed,
      RecruitmentJobStatus.cancelled => l.cancelled,
      RecruitmentJobStatus.unknown => l.unknown,
    };
  }

  static AppStatus statusTone(RecruitmentJobStatus value) => switch (value) {
    RecruitmentJobStatus.draft => AppStatus.info,
    RecruitmentJobStatus.open => AppStatus.success,
    RecruitmentJobStatus.closed => AppStatus.warning,
    RecruitmentJobStatus.cancelled => AppStatus.error,
    RecruitmentJobStatus.unknown => AppStatus.neutral,
  };
}
