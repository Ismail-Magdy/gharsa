import "package:equatable/equatable.dart";
import "package:gharsa/features/cart/domain/entities/cart_item_entity.dart";

sealed class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

final class CartInitial extends CartState {
  const CartInitial();
}

final class CartLoading extends CartState {
  const CartLoading();
}

final class CartLoaded extends CartState {
  CartLoaded({required this.items})
    : itemIds = items.map((e) => e.product.id).toSet();

  final List<CartItemEntity> items;
  final Set<int> itemIds;

  int get totalItemsCount => items.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => items.fold(0.0, (sum, item) => sum + item.totalPrice);

  @override
  List<Object?> get props => [items];
}

final class CartError extends CartState {
  const CartError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
