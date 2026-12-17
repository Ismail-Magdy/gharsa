import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/cart/domain/entities/cart_item_entity.dart";
import "package:gharsa/features/cart/domain/repositories/cart_repository.dart";

class SaveCartItemsUseCase {
  const SaveCartItemsUseCase(this._repository);

  final CartRepository _repository;

  Future<ApiResult<void>> call(List<CartItemEntity> items) {
    return _repository.saveCartItems(items);
  }
}
