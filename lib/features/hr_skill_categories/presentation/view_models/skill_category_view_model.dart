/// What the skill category screens show.
final class SkillCategoryViewModel {
  const SkillCategoryViewModel({
    required this.id,
    required this.name,
    this.description,
  });

  final int id;
  final String name;

  /// `null` when the backend sent none.
  final String? description;
}
