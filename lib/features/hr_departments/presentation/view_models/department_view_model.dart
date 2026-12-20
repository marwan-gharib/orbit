import 'package:orbit/core/widgets/status_badge.dart';

/// What the departments screens show: display-ready text only.
final class DepartmentViewModel {
  const DepartmentViewModel({
    required this.id,
    required this.name,
    required this.description,
    required this.managerName,
    required this.isActive,
    required this.statusLabel,
    required this.statusTone,
    required this.createdLabel,
    required this.updatedLabel,
  });

  final int id;
  final String name;
  final String description;
  final String managerName;
  final bool isActive;
  final String statusLabel;
  final AppStatus statusTone;
  final String createdLabel;
  final String updatedLabel;
}
