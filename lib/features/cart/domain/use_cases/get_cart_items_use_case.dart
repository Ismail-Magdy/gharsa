import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/cart/domain/entities/cart_item_entity.dart";
import "package:gharsa/features/cart/domain/repositories/cart_repository.dart";

class GetCartItemsUseCase {
  const GetCartItemsUseCase(this._repository);

  final CartRepository _repository;

  Future<ApiResult<List<CartItemEntity>>> call() {
    return _repository.getCartItems();
  }
}
