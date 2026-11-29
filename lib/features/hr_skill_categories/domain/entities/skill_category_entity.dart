import 'package:equatable/equatable.dart';

final class SkillCategoryEntity extends Equatable {
  const SkillCategoryEntity({
    required this.id,
    required this.name,
    required this.description,
  });

  final int id;
  final String name;
  final String description;

  @override
  List<Object?> get props => [id, name, description];
}
