import 'package:orbit/core/widgets/status_badge.dart';

/// What the employee skills list shows for one record.
final class EmployeeSkillViewModel {
  const EmployeeSkillViewModel({
    required this.id,
    required this.employeeName,
    required this.skillName,
    required this.categoryName,
    required this.levelLabel,
    required this.levelTone,
    required this.yearsLabel,
  });

  final int id;
  final String employeeName;
  final String skillName;
  final String categoryName;
  final String levelLabel;
  final AppStatus levelTone;

  /// 0 to 1, how far along the four proficiency levels the employee is.
  final String yearsLabel;
}
