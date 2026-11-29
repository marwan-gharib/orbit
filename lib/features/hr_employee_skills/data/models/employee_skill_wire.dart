import 'package:orbit/core/constants/hr_wire_values.dart';
import 'package:orbit/features/hr_employee_skills/domain/entities/skill_level.dart';

/// Maps the backend's enum values to domain enums and back. Unrecognized
/// values become `unknown`; `unknown` is never sent as a filter.
abstract final class EmployeeSkillWire {
  static SkillLevel level(int? raw) => switch (raw) {
    HrWireValues.skillLevelBeginner => SkillLevel.beginner,
    HrWireValues.skillLevelIntermediate => SkillLevel.intermediate,
    HrWireValues.skillLevelAdvanced => SkillLevel.advanced,
    HrWireValues.skillLevelExpert => SkillLevel.expert,
    _ => SkillLevel.unknown,
  };

  static int? levelToWire(SkillLevel? value) => switch (value) {
    SkillLevel.beginner => HrWireValues.skillLevelBeginner,
    SkillLevel.intermediate => HrWireValues.skillLevelIntermediate,
    SkillLevel.advanced => HrWireValues.skillLevelAdvanced,
    SkillLevel.expert => HrWireValues.skillLevelExpert,
    SkillLevel.unknown || null => null,
  };
}
