import 'package:orbit/core/widgets/status_badge.dart';

/// What the applicants screens show: display-ready text only.
final class ApplicantViewModel {
  const ApplicantViewModel({
    required this.id,
    required this.fullName,
    required this.jobTitle,
    required this.email,
    required this.phone,
    required this.stageLabel,
    required this.stageTone,
    required this.interviewLabel,
    required this.hiredLabel,
    required this.notes,
    required this.createdLabel,
    required this.hasCv,
  });

  final int id;
  final String fullName;
  final String jobTitle;
  final String email;
  final String phone;
  final String stageLabel;
  final AppStatus stageTone;
  final String interviewLabel;
  final String hiredLabel;
  final String notes;
  final String createdLabel;
  final bool hasCv;
}
