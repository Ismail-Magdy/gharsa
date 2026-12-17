import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/core/networking/remote/failure.dart";
import "package:gharsa/features/cart/data/data_sources/cart_local_data_source.dart";
import "package:gharsa/features/cart/data/models/cart_item_model.dart";
import "package:gharsa/features/cart/domain/entities/cart_item_entity.dart";
import "package:gharsa/features/cart/domain/repositories/cart_repository.dart";

class CartRepositoryImpl implements CartRepository {
  const CartRepositoryImpl(this._localDataSource);

  final CartLocalDataSource _localDataSource;

  @override
  Future<ApiResult<List<CartItemEntity>>> getCartItems() async {
    try {
      final models = await _localDataSource.getCartItems();
      return ApiSuccess(models.map((m) => m.toEntity()).toList());
    } on Object catch (error) {
      return ApiFailure(UnknownFailure(error.toString()));
    }
  }

  @override
  Future<ApiResult<void>> saveCartItems(List<CartItemEntity> items) async {
    try {
      final models = items.map(CartItemModel.fromEntity).toList();
      await _localDataSource.saveCartItems(models);
      return const ApiSuccess(null);
    } on Object catch (error) {
      return ApiFailure(UnknownFailure(error.toString()));
    }
  }
}
