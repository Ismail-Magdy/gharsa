import "package:equatable/equatable.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

class CartItemEntity extends Equatable {
  const CartItemEntity({required this.product, this.quantity = 1});

  final ProductEntity product;
  final int quantity;

  double get totalPrice => product.price * quantity;

  CartItemEntity copyWith({ProductEntity? product, int? quantity}) {
    return CartItemEntity(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [product, quantity];
}
