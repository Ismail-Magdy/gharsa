import "package:flutter_bloc/flutter_bloc.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/cart/domain/entities/cart_item_entity.dart";
import "package:gharsa/features/cart/domain/use_cases/get_cart_items_use_case.dart";
import "package:gharsa/features/cart/domain/use_cases/save_cart_items_use_case.dart";
import "package:gharsa/features/cart/presentation/cubit/cart_state.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

class CartCubit extends Cubit<CartState> {
  CartCubit(this._getCartItemsUseCase, this._saveCartItemsUseCase)
    : super(const CartInitial());

  final GetCartItemsUseCase _getCartItemsUseCase;
  final SaveCartItemsUseCase _saveCartItemsUseCase;

  int get totalItemsCount {
    final current = state;
    return current is CartLoaded ? current.totalItemsCount : 0;
  }

  double get totalPrice {
    final current = state;
    return current is CartLoaded ? current.totalPrice : 0.0;
  }

  bool isInCart(int productId) {
    final current = state;
    return current is CartLoaded && current.itemIds.contains(productId);
  }

  Future<void> loadCart() async {
    emit(const CartLoading());

    final result = await _getCartItemsUseCase();
    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final data):
        emit(CartLoaded(items: data));
      case ApiFailure(:final failure):
        emit(CartError(failure.message));
    }
  }

  Future<void> addToCart(ProductEntity product, {int quantity = 1}) async {
    final currentItems = _currentItems();
    final updated = List<CartItemEntity>.from(currentItems);
    final index = updated.indexWhere((e) => e.product.id == product.id);
    if (index >= 0) {
      updated[index] = updated[index].copyWith(
        quantity: updated[index].quantity + quantity,
      );
    } else {
      updated.insert(0, CartItemEntity(product: product, quantity: quantity));
    }
    await _emitAndSave(updated);
  }

  Future<void> removeFromCart(int productId) async {
    final updated = _currentItems()
        .where((e) => e.product.id != productId)
        .toList();
    await _emitAndSave(updated);
  }

  Future<void> incrementQuantity(int productId) async {
    final updated = _currentItems().map((item) {
      if (item.product.id == productId) {
        return item.copyWith(quantity: item.quantity + 1);
      }
      return item;
    }).toList();
    await _emitAndSave(updated);
  }

  Future<void> decrementQuantity(int productId) async {
    final updated = _currentItems().map((item) {
      if (item.product.id == productId && item.quantity > 1) {
        return item.copyWith(quantity: item.quantity - 1);
      }
      return item;
    }).toList();
    await _emitAndSave(updated);
  }

  Future<void> toggleCartItem(ProductEntity product) async {
    if (isInCart(product.id)) {
      await removeFromCart(product.id);
    } else {
      await addToCart(product);
    }
  }

  Future<void> clearCart() async {
    await _emitAndSave(const []);
  }

  List<CartItemEntity> _currentItems() {
    final current = state;
    return current is CartLoaded ? current.items : const [];
  }

  Future<void> _emitAndSave(List<CartItemEntity> items) async {
    emit(CartLoaded(items: items));
    await _saveCartItemsUseCase(items);
  }
}
