import 'package:equatable/equatable.dart';

final class SkillEntity extends Equatable {
  const SkillEntity({
    required this.id,
    required this.categoryId,
    required this.categoryName,
    required this.name,
  });

  final int id;
  final int categoryId;
  final String categoryName;
  final String name;

  @override
  List<Object?> get props => [id, categoryId, categoryName, name];
}
