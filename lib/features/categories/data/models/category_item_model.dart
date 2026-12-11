import "package:gharsa/features/categories/domain/entities/category_item_entity.dart";

class CategoryItemModel {
  const CategoryItemModel({required this.id, required this.name});

  factory CategoryItemModel.fromJson(Map<String, dynamic> json) {
    return CategoryItemModel(
      id: (json["id"] as num?)?.toInt() ?? 0,
      name: json["name"] as String? ?? "",
    );
  }

  final int id;
  final String name;

  Map<String, dynamic> toJson() => {"id": id, "name": name};

  CategoryItemEntity toEntity() => CategoryItemEntity(id: id, name: name);
}
