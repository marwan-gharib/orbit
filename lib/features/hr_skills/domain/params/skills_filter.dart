import 'package:equatable/equatable.dart';

/// Active filters of the skills list; an unset field means "no
/// filter on it".
final class SkillsFilter extends Equatable {
  const SkillsFilter({this.skillId, this.skillCategoryId, this.name});

  final int? skillId;
  final int? skillCategoryId;
  final String? name;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  SkillsFilter copyWith({
    int? Function()? skillId,
    int? Function()? skillCategoryId,
    String? Function()? name,
  }) => SkillsFilter(
    skillId: skillId != null ? skillId() : this.skillId,
    skillCategoryId: skillCategoryId != null
        ? skillCategoryId()
        : this.skillCategoryId,
    name: name != null ? name() : this.name,
  );

  @override
  List<Object?> get props => [skillId, skillCategoryId, name];
}
