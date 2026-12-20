import 'package:orbit/core/widgets/status_badge.dart';

/// What the job positions screens show: display-ready text only.
final class JobPositionViewModel {
  const JobPositionViewModel({
    required this.id,
    required this.title,
    required this.description,
    required this.expectedLabel,
    required this.isActive,
    required this.statusLabel,
    required this.statusTone,
    required this.createdLabel,
    required this.updatedLabel,
  });

  final int id;
  final String title;
  final String description;
  final String expectedLabel;
  final bool isActive;
  final String statusLabel;
  final AppStatus statusTone;
  final String createdLabel;
  final String updatedLabel;
}
