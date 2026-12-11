import "package:equatable/equatable.dart";

class CategoryItemEntity extends Equatable {
  const CategoryItemEntity({required this.id, required this.name});

  final int id;
  final String name;

  @override
  List<Object?> get props => [id, name];
}
