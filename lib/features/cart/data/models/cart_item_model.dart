import "package:gharsa/features/cart/domain/entities/cart_item_entity.dart";
import "package:gharsa/features/home/data/models/product_model.dart";

class CartItemModel {
  const CartItemModel({required this.product, required this.quantity});

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      product: ProductModel.fromJson(
        json["product"] as Map<String, dynamic>? ?? const {},
      ),
      quantity: (json["quantity"] as num?)?.toInt() ?? 1,
    );
  }

  factory CartItemModel.fromEntity(CartItemEntity entity) {
    return CartItemModel(
      product: ProductModel.fromEntity(entity.product),
      quantity: entity.quantity,
    );
  }

  final ProductModel product;
  final int quantity;

  Map<String, dynamic> toJson() {
    return {"product": product.toJson(), "quantity": quantity};
  }

  CartItemEntity toEntity() {
    return CartItemEntity(product: product.toEntity(), quantity: quantity);
  }
}
