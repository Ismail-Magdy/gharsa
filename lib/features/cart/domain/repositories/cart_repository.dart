import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/cart/domain/entities/cart_item_entity.dart";

abstract class CartRepository {
  Future<ApiResult<List<CartItemEntity>>> getCartItems();

  Future<ApiResult<void>> saveCartItems(List<CartItemEntity> items);
}
