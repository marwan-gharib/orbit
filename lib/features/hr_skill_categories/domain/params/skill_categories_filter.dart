import 'package:equatable/equatable.dart';

/// Active filters of the skill categories list; an unset field means "no
/// filter on it".
final class SkillCategoriesFilter extends Equatable {
  const SkillCategoriesFilter({this.skillCategoryId, this.name});

  final int? skillCategoryId;
  final String? name;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  SkillCategoriesFilter copyWith({
    int? Function()? skillCategoryId,
    String? Function()? name,
  }) => SkillCategoriesFilter(
    skillCategoryId: skillCategoryId != null
        ? skillCategoryId()
        : this.skillCategoryId,
    name: name != null ? name() : this.name,
  );

  /// The same filter with [query] as its name search (blank clears it).
  SkillCategoriesFilter withSearch(String query) {
    final trimmed = query.trim();
    return SkillCategoriesFilter(
      skillCategoryId: skillCategoryId,
      name: trimmed.isEmpty ? null : trimmed,
    );
  }

  @override
  List<Object?> get props => [skillCategoryId, name];
}
