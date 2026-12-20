import 'package:orbit/core/widgets/status_badge.dart';

/// What the appraisals screens show: display-ready text only.
final class AppraisalViewModel {
  const AppraisalViewModel({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    required this.reviewerName,
    required this.periodLabel,
    required this.ratingLabel,
    required this.statusLabel,
    required this.statusTone,
    required this.goals,
    required this.employeeFeedback,
    required this.managerFeedback,
    required this.createdLabel,
  });

  final int id;
  final int employeeId;
  final String employeeName;
  final String reviewerName;
  final String periodLabel;
  final String ratingLabel;
  final String statusLabel;
  final AppStatus statusTone;
  final String goals;
  final String employeeFeedback;
  final String managerFeedback;
  final String createdLabel;
}
