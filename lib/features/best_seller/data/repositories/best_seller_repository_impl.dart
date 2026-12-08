import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/core/networking/remote/api_error_handler.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/best_seller/data/data_sources/best_seller_remote_data_source.dart";
import "package:gharsa/features/best_seller/domain/repositories/best_seller_repository.dart";

class BestSellerRepositoryImpl implements BestSellerRepository {
  const BestSellerRepositoryImpl(this._remoteDataSource);

  final BestSellerRemoteDataSource _remoteDataSource;

  @override
  Future<ApiResult<PaginatedProductsEntity>> getBestSellerProducts({
    int pageIndex = 1,
    int pageSize = 10,
  }) async {
    try {
      final model = await _remoteDataSource.getBestSellerProducts(
        pageIndex: pageIndex,
        pageSize: pageSize,
      );
      return ApiSuccess(model.toEntity());
    } on Object catch (error) {
      return ApiFailure(ApiErrorHandler.handle(error));
    }
  }
}
