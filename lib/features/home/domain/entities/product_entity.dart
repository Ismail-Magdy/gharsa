import "package:equatable/equatable.dart";

class ProductEntity extends Equatable {
  const ProductEntity({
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

  String get formattedPrice => price.toStringAsFixed(1);

  @override
  List<Object?> get props => [
    id,
    name,
    discount,
    description,
    categoryName,
    categoryId,
    price,
    quantity,
    imageCover,
    isActive,
    orderedDate,
    harvestDate,
    traderName,
  ];
}

class PaginatedProductsEntity extends Equatable {
  const PaginatedProductsEntity({
    required this.pageSize,
    required this.count,
    required this.pageIndex,
    required this.items,
  });

  final int pageSize;
  final int count;
  final int pageIndex;
  final List<ProductEntity> items;

  bool get hasMore => pageIndex * pageSize < count;

  @override
  List<Object?> get props => [pageSize, count, pageIndex, items];
}
