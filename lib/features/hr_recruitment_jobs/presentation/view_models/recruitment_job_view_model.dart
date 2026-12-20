import 'package:orbit/core/widgets/status_badge.dart';

/// What the recruitment jobs screens show: display-ready text only.
final class RecruitmentJobViewModel {
  const RecruitmentJobViewModel({
    required this.id,
    required this.title,
    required this.department,
    required this.position,
    required this.openingsLabel,
    required this.recruiter,
    required this.statusLabel,
    required this.statusTone,
    required this.openedLabel,
    required this.closedLabel,
    required this.applicantsLabel,
    required this.description,
    required this.createdLabel,
  });

  final int id;
  final String title;
  final String department;
  final String position;
  final String openingsLabel;
  final String recruiter;
  final String statusLabel;
  final AppStatus statusTone;
  final String openedLabel;
  final String closedLabel;
  final String applicantsLabel;
  final String description;
  final String createdLabel;
}
