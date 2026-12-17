import "package:gharsa/features/home/domain/entities/product_entity.dart";

class ProductModel {
  const ProductModel({
    required this.id,
    required this.name,
    required this.discount,
    required this.description,
    required this.categoryName,
    required this.categoryId,
    required this.price,
    required this.quantity,
    required this.imageCover,
    required this.isActive,
    required this.orderedDate,
    required this.harvestDate,
    required this.traderName,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: (json["id"] as num?)?.toInt() ?? 0,
      name: json["name"] as String? ?? "",
      discount: (json["discount"] as num?)?.toDouble() ?? 0.0,
      description: json["description"] as String? ?? "",
      categoryName: json["categoryName"] as String? ?? "",
      categoryId: (json["categoryId"] as num?)?.toInt() ?? 0,
      price: (json["price"] as num?)?.toDouble() ?? 0.0,
      quantity: (json["quantity"] as num?)?.toInt() ?? 0,
      imageCover: json["imageCover"] as String? ?? "",
      isActive: json["isActive"] as bool? ?? false,
      orderedDate: json["orderedDate"] as String? ?? "",
      harvestDate: json["harvestDate"] as String? ?? "",
      traderName: json["traderName"] as String? ?? "",
    );
  }

  factory ProductModel.fromEntity(ProductEntity entity) {
    return ProductModel(
      id: entity.id,
      name: entity.name,
      discount: entity.discount,
      description: entity.description,
      categoryName: entity.categoryName,
      categoryId: entity.categoryId,
      price: entity.price,
      quantity: entity.quantity,
      imageCover: entity.imageCover,
      isActive: entity.isActive,
      orderedDate: entity.orderedDate,
      harvestDate: entity.harvestDate,
      traderName: entity.traderName,
    );
  }

  final int id;
  final String name;
  final double discount;
  final String description;
  final String categoryName;
  final int categoryId;
  final double price;
  final int quantity;
  final String imageCover;
  final bool isActive;
  final String orderedDate;
  final String harvestDate;
  final String traderName;

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "discount": discount,
      "description": description,
      "categoryName": categoryName,
      "categoryId": categoryId,
      "price": price,
      "quantity": quantity,
      "imageCover": imageCover,
      "isActive": isActive,
      "orderedDate": orderedDate,
      "harvestDate": harvestDate,
      "traderName": traderName,
    };
  }

  ProductEntity toEntity() {
    return ProductEntity(
      id: id,
      name: name,
      discount: discount,
      description: description,
      categoryName: categoryName,
      categoryId: categoryId,
      price: price,
      quantity: quantity,
      imageCover: imageCover,
      isActive: isActive,
      orderedDate: orderedDate,
      harvestDate: harvestDate,
      traderName: traderName,
    );
  }
}

class PaginatedProductsModel {
  const PaginatedProductsModel({
    required this.pageSize,
    required this.count,
    required this.pageIndex,
    required this.items,
  });

  factory PaginatedProductsModel.fromJson(Map<String, dynamic> json) {
    final data = json["data"] as Map<String, dynamic>? ?? json;
    final rawItems = data["items"] as List<dynamic>? ?? const [];
    return PaginatedProductsModel(
      pageSize: (data["pageSize"] as num?)?.toInt() ?? 10,
      count: (data["count"] as num?)?.toInt() ?? 0,
      pageIndex: (data["pageIndex"] as num?)?.toInt() ?? 1,
      items: rawItems
          .whereType<Map<String, dynamic>>()
          .map(ProductModel.fromJson)
          .toList(),
    );
  }

  final int pageSize;
  final int count;
  final int pageIndex;
  final List<ProductModel> items;

  PaginatedProductsEntity toEntity() {
    return PaginatedProductsEntity(
      pageSize: pageSize,
      count: count,
      pageIndex: pageIndex,
      items: items.map((item) => item.toEntity()).toList(),
    );
  }
}
