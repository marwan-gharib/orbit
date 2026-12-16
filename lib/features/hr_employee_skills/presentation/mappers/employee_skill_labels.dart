import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_employee_skills/domain/entities/skill_level.dart';

/// Localized text, badge tone and progress of [SkillLevel].
abstract final class EmployeeSkillLabels {
  static String level(SkillLevel level, Translations t) {
    final l = t.hr.employeeSkills.level;
    return switch (level) {
      SkillLevel.beginner => l.beginner,
      SkillLevel.intermediate => l.intermediate,
      SkillLevel.advanced => l.advanced,
      SkillLevel.expert => l.expert,
      SkillLevel.unknown => l.unknown,
    };
  }

  static AppStatus tone(SkillLevel level) => switch (level) {
    SkillLevel.beginner => AppStatus.neutral,
    SkillLevel.intermediate => AppStatus.info,
    SkillLevel.advanced => AppStatus.success,
    SkillLevel.expert => AppStatus.success,
    SkillLevel.unknown => AppStatus.neutral,
  };

  /// Share of the four levels reached: beginner 0.25 … expert 1.
  static double progress(SkillLevel level) => switch (level) {
    SkillLevel.beginner => 0.25,
    SkillLevel.intermediate => 0.5,
    SkillLevel.advanced => 0.75,
    SkillLevel.expert => 1,
    SkillLevel.unknown => 0,
  };
}
