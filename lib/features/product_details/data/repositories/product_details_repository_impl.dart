import "package:gharsa/core/networking/remote/api_error_handler.dart";
import "package:gharsa/core/networking/remote/api_result.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/features/product_details/data/data_sources/product_details_remote_data_source.dart";
import "package:gharsa/features/product_details/domain/repositories/product_details_repository.dart";

class ProductDetailsRepositoryImpl implements ProductDetailsRepository {
  const ProductDetailsRepositoryImpl(this._remoteDataSource);

  final ProductDetailsRemoteDataSource _remoteDataSource;

  @override
  Future<ApiResult<ProductEntity>> getProductDetails(int productId) async {
    try {
      final model = await _remoteDataSource.getProductDetails(productId);
      return ApiSuccess(model.toEntity());
    } on Object catch (error) {
      return ApiFailure(ApiErrorHandler.handle(error));
    }
  }
}
